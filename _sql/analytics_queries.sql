-- =====================================================
-- BASIC QUERIES (easy)
-- =====================================================
-- 1. Check how many rows are in each table
-- This just confirms data is loaded correctly
SELECT COUNT(*) FROM covid_gold.dim_date;
SELECT COUNT(*) FROM covid_gold.dim_state;
SELECT COUNT(*) FROM covid_gold.fact_cases_state_daily;
SELECT COUNT(*) FROM covid_gold.fact_testing_state_daily;

-- 2. Look at some sample data from each table
-- Helps to understand what kind of data is stored

SELECT * FROM covid_gold.dim_date LIMIT 10;
SELECT * FROM covid_gold.dim_state LIMIT 10;
SELECT * FROM covid_gold.fact_cases_state_daily LIMIT 10;
SELECT * FROM covid_gold.fact_testing_state_daily LIMIT 10;

-- 3. Find the range of dates available
-- Shows the earliest and latest date in dataset

SELECT MIN(full_date), MAX(full_date)
FROM covid_gold.dim_date;
-- =====================================================
-- INTERMEDIATE QUERIES
-- =====================================================

-- 4. Find top 5 states with highest new cases (overall)
-- Gives quick idea which states had highest spikes

SELECT s.state_name, f.new_cases
FROM covid_gold.fact_cases_state_daily f
JOIN covid_gold.dim_state s
  ON s.state_code = f.state_code
ORDER BY f.new_cases DESC
LIMIT 5;
-- 5. Find top 10 states by total cases
-- Uses maximum cumulative cases to rank states

SELECT s.state_name,
       MAX(f.cases_cum) AS total_cases
FROM covid_gold.fact_cases_state_daily f
JOIN covid_gold.dim_state s
  ON s.state_code = f.state_code
GROUP BY s.state_name
ORDER BY total_cases DESC
LIMIT 10;
-- 6. Find top 10 states by total tests
-- Shows which states did the most testing

SELECT s.state_name,
       MAX(t.tests_total_cum) AS total_tests
FROM covid_gold.fact_testing_state_daily t
JOIN covid_gold.dim_state s
  ON s.state_code = t.state_code
GROUP BY s.state_name
ORDER BY total_tests DESC
LIMIT 10;
-- =====================================================
-- ADVANCED QUERIES (more analytical)
-- =====================================================

-- 7. Positivity rate trend for New York
-- Positivity rate = positive tests / total tests
-- Shows how infection rate changed over time

SELECT d.full_date,
       (t.tests_pos_cum::double precision / NULLIF(t.tests_total_cum, 0)) AS positivity_rate
FROM covid_gold.fact_testing_state_daily t
JOIN covid_gold.dim_date d
  ON d.date_id = t.date_id
WHERE t.state_code = 'NY'
ORDER BY d.full_date;

-- 8. Compare daily cases and testing for California
-- Helps understand relationship between testing and cases

SELECT d.full_date,
       c.new_cases,
       t.new_tests
FROM covid_gold.fact_cases_state_daily c
JOIN covid_gold.fact_testing_state_daily t
  ON t.date_id = c.date_id
 AND t.state_code = c.state_code
JOIN covid_gold.dim_date d
  ON d.date_id = c.date_id
WHERE c.state_code = 'CA'
ORDER BY d.full_date;

-- 9. Add positivity rate to comparison (slightly advanced)
-- Combines cases, tests, and positivity rate in one view

SELECT d.full_date,
       c.new_cases,
       t.new_tests,
       (t.tests_pos_cum::double precision / NULLIF(t.tests_total_cum, 0)) AS positivity_rate
FROM covid_gold.fact_cases_state_daily c
JOIN covid_gold.fact_testing_state_daily t
  ON t.date_id = c.date_id
 AND t.state_code = c.state_code
JOIN covid_gold.dim_date d
  ON d.date_id = c.date_id
WHERE c.state_code = 'CA'
ORDER BY d.full_date;



-- =====================================================
-- (slightly more thinking)
-- =====================================================

-- 10. Average daily new cases per state
-- Shows which states had higher average spread

SELECT s.state_name,
       AVG(f.new_cases) AS avg_new_cases
FROM covid_gold.fact_cases_state_daily f
JOIN covid_gold.dim_state s
  ON s.state_code = f.state_code
GROUP BY s.state_name
ORDER BY avg_new_cases DESC
LIMIT 10;