import sys
from awsglue.utils import getResolvedOptions
from pyspark.context import SparkContext
from awsglue.context import GlueContext
from awsglue.job import Job
from pyspark.sql import functions as F

args = getResolvedOptions(sys.argv, ['JOB_NAME'])
sc = SparkContext()
glueContext = GlueContext(sc)
spark = glueContext.spark_session
job = Job(glueContext)
job.init(args['JOB_NAME'], args)

BUCKET = "Bucket Name"
BRONZE = f"s3://{BUCKET}/Covid-19/Bronze"
SILVER = f"s3://{BUCKET}/Covid-19/Silver"

# Helpers
upper_trim = lambda c: F.upper(F.trim(F.col(c)))

# --- Lookups ---
states = (spark.read.option("header", True)
    .csv(f"{BRONZE}/static-states-abv/states_abv.csv")
    .select(upper_trim("Abbreviation").alias("state_code"),
            F.initcap("State").alias("state_name")))

# --- Cases ---
cases_raw = spark.read.option("header", True).csv(f"{BRONZE}/nytimes-us-states/us_states.csv")

cases_std = (cases_raw
    .withColumn("full_date", F.to_date("date"))
    .withColumn("state_name_raw", F.initcap(F.col("state")))
    .join(states, states.state_name == F.col("state_name_raw"), "left")
    .withColumn("cases_cum", F.col("cases").cast("long"))
    .withColumn("deaths_cum", F.col("deaths").cast("long"))
    .withColumn("year", F.year("full_date"))
    .withColumn("month", F.month("full_date"))
    .withColumn("day", F.dayofmonth("full_date"))
    .select("full_date", "state_code", "state_name",
            "cases_cum", "deaths_cum", "year", "month", "day")
    .dropna(subset=["full_date", "state_code"])
)

(cases_std.write.mode("overwrite")
    .partitionBy("state_code", "year", "month", "day")
    .parquet(f"{SILVER}/cases_standardized"))

job.commit()
print("Silver cases complete.")