-- Create schema (folder) to store all final tables
CREATE SCHEMA IF NOT EXISTS covid_gold;
-- Create dim_date table
-- This table stores all date-related information
-- We use timestamp because our data includes time as well

CREATE TABLE covid_gold.dim_date (
  date_id int PRIMARY KEY,      -- unique date in format YYYYMMDD
  full_date timestamp,          -- actual date (with time)
  year int,
  month int,
  day int,
  dow int,                      -- day of week
  is_weekend boolean            -- true if weekend, false if weekday
)
SORTKEY(date_id);

-- Create dim_state table
-- This table stores state codes and state names

CREATE TABLE covid_gold.dim_state (
  state_code varchar(2) PRIMARY KEY,   -- e.g., CA, NY
  state_name varchar(64)               -- full state name
)
DISTSTYLE ALL;

-- Create fact_cases_state_daily table
-- Stores daily COVID cases and deaths per state

CREATE TABLE covid_gold.fact_cases_state_daily (
  date_id int NOT NULL,          -- links to dim_date
  state_code varchar(2) NOT NULL, -- links to dim_state
  cases_cum bigint,              -- total cases till that date
  deaths_cum bigint,             -- total deaths till that date
  new_cases bigint,              -- new cases on that day
  new_deaths bigint              -- new deaths on that day
)
DISTKEY(state_code)
SORTKEY(date_id, state_code);

-- Create fact_testing_state_daily table
-- Stores testing data and positivity rate per state

CREATE TABLE covid_gold.fact_testing_state_daily (
  date_id int NOT NULL,          -- links to dim_date
  state_code varchar(2) NOT NULL,
  tests_total_cum bigint,        -- total tests done
  tests_pos_cum bigint,          -- total positive tests
  tests_neg_cum bigint,          -- total negative tests
  new_tests bigint,              -- new tests on that day
  positivity_rate double precision  -- ratio of positive tests
)
DISTKEY(state_code)
SORTKEY(date_id, state_code);