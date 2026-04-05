# Covid19_AWS_Analytics_Pipeline
This project builds a simple data pipeline using AWS services.  

# COVID-19 Data Pipeline using AWS

## Overview

This project builds a simple end-to-end data pipeline using AWS services.  
The goal is to take raw COVID-19 data, process it step by step, and finally analyze it using SQL queries.

The pipeline follows three main layers:
- Bronze (raw data)
- Silver (cleaned data)
- Gold (final structured data)

---

## Architecture

The flow of the project is:

S3 (Bronze) → Glue (PySpark) → S3 (Silver) → Glue → S3 (Gold) → Redshift → SQL Analysis

---

## Tools Used

- Amazon S3 – to store data
- AWS Glue (PySpark) – to process and transform data
- Amazon Redshift – to store final data and run queries
- Amazon Athena – to explore data
- SQL – for analysis

---

## Data Layers

### 1. Bronze Layer (Raw Data)
- Raw COVID-19 data is stored in S3
- No changes are made here
- Example:
  - cases data
  - testing data
  - state lookup file

---

### 2. Silver Layer (Cleaned Data)
- Data is cleaned and standardized using PySpark in AWS Glue
- Tasks performed:
  - converting dates
  - cleaning state names
  - casting columns to correct types
  - joining lookup tables

---

### 3. Gold Layer (Final Data Model)
- Data is transformed into a star schema

Tables created:
- dim_date → date information
- dim_state → state details
- fact_cases_state_daily → daily cases and deaths
- fact_testing_state_daily → testing and positivity rate

---

## Redshift Data Warehouse

The final data is loaded into Amazon Redshift using COPY commands from S3.

This allows fast querying and analysis.

---

## Sample Analysis Queries

### 1. Top states by new cases
Finds which states had the highest number of new cases.

### 2. Positivity rate trend
Shows how the infection rate changed over time.

### 3. Cases vs testing
Compares daily new cases with number of tests.

---

## Challenges Faced

Some issues occurred during the project:

- Spark could not connect to S3 initially  
- AWS credentials had to be configured properly  
- Redshift COPY failed due to schema mismatch  
- Partitioned data caused loading errors  
- Date vs timestamp mismatch in Redshift  

All of these were fixed step by step.

---

## Final Result

- Data pipeline successfully built  
- Data cleaned and transformed  
- Data loaded into Redshift  
- Queries executed successfully  

---

## What I Learned

- How to build an ETL pipeline using AWS  
- Working with PySpark for data transformation  
- Data modeling using fact and dimension tables  
- Loading data into Redshift  
- Debugging real-world data issues  

---

## Note

Sensitive information like AWS account ID, IAM roles, and credentials have been removed for security reasons.

---

## Conclusion

This project shows how raw data can be processed step by step and turned into meaningful insights using cloud tools.

