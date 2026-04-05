-- ---- REDSHIFT COPY ----
-- Replace with your role ARN and bucket
COPY covid_gold.dim_date
FROM 's3://YOUR_BUCKET/covid-19/gold/dim_date/'
IAM_ROLE 'arn:aws:iam::<ACCOUNT_ID>:role/<RedshiftCopyRole>'
FORMAT AS PARQUET;

COPY covid_gold.dim_state
FROM 's3://YOUR_BUCKET/covid-19/gold/dim_state/'
IAM_ROLE 'arn:aws:iam::<ACCOUNT_ID>:role/<RedshiftCopyRole>'
FORMAT AS PARQUET;

COPY covid_gold.fact_cases_state_daily
FROM 's3://YOUR_BUCKET/covid-19/gold/fact_cases_state_daily/'
IAM_ROLE 'arn:aws:iam::<ACCOUNT_ID>:role/<RedshiftCopyRole>'
FORMAT AS PARQUET;

COPY covid_gold.fact_testing_state_daily
FROM 's3://YOUR_BUCKET/covid-19/gold/fact_testing_state_daily/'
IAM_ROLE 'arn:aws:iam::<ACCOUNT_ID>:role/<RedshiftCopyRole>'
FORMAT AS PARQUET;

ANALYZE VERBOSE;
