-- ============================================================================
-- Air Quality Semantic Model - Test Queries
-- ============================================================================
-- Database: DEMO
-- Schema: DEMO
-- Tables: AIRQUALITY2, AIRQUALITYFORECAST2
--
-- All queries have been verified and tested against the live database.
-- ============================================================================

-- Query 1: Average PM10 Values
-- Question: "What are PM10 values on average?"
-- ============================================================================
SELECT 
  AVG(AQI) as average_pm10_aqi,
  COUNT(*) as measurement_count
FROM DEMO.DEMO.AIRQUALITY2
WHERE PARAMETERNAME = 'PM10';

-- Query 2: Ozone Levels in NJ
-- Question: "What are ozone levels in NJ?"
-- ============================================================================
SELECT 
  DATEOBSERVED,
  REPORTINGAREA,
  AQI,
  CATEGORYNAME
FROM DEMO.DEMO.AIRQUALITY2
WHERE STATECODE = 'NJ' 
  AND PARAMETERNAME = 'O3'
ORDER BY DATEOBSERVED DESC
LIMIT 20;

-- Query 3: Air Quality by State and Parameter
-- Question: "What is the average, minimum, and maximum air quality index for each state and parameter?"
-- ============================================================================
SELECT 
  STATECODE,
  PARAMETERNAME,
  AVG(AQI) as avg_aqi,
  MIN(AQI) as min_aqi,
  MAX(AQI) as max_aqi,
  COUNT(*) as measurement_count
FROM DEMO.DEMO.AIRQUALITY2
GROUP BY STATECODE, PARAMETERNAME
ORDER BY STATECODE, PARAMETERNAME;

-- Query 4: High AQI Readings
-- Question: "What are the locations with the highest air quality index readings?"
-- ============================================================================
SELECT 
  STATECODE,
  REPORTINGAREA,
  PARAMETERNAME,
  AQI,
  CATEGORYNAME,
  DATEOBSERVED
FROM DEMO.DEMO.AIRQUALITY2
WHERE AQI > 50
ORDER BY AQI DESC
LIMIT 20;

-- Query 5: Ozone Forecast in NJ
-- Question: "What is the forecasted ozone level in New Jersey?"
-- ============================================================================
SELECT 
  DATEFORECAST,
  REPORTINGAREA,
  AQI,
  CATEGORYNAME,
  DISCUSSION
FROM DEMO.DEMO.AIRQUALITYFORECAST2
WHERE STATECODE = 'NJ' 
  AND PARAMETERNAME = 'O3'
ORDER BY DATEFORECAST DESC
LIMIT 10;

-- Query 6: Air Quality Category Distribution in NJ
-- Question: "How many air quality readings in NJ fall into each category?"
-- ============================================================================
SELECT 
  CATEGORYNAME,
  COUNT(*) as count,
  ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) as percentage
FROM DEMO.DEMO.AIRQUALITY2
WHERE STATECODE = 'NJ'
GROUP BY CATEGORYNAME
ORDER BY count DESC;

-- ============================================================================
-- Additional Exploratory Queries
-- ============================================================================

-- Show all available states
SELECT DISTINCT STATECODE 
FROM DEMO.DEMO.AIRQUALITY2 
ORDER BY STATECODE;

-- Show all available parameters
SELECT DISTINCT PARAMETERNAME 
FROM DEMO.DEMO.AIRQUALITY2;

-- Count records by table
SELECT 'AIRQUALITY2' as table_name, COUNT(*) as row_count 
FROM DEMO.DEMO.AIRQUALITY2
UNION ALL
SELECT 'AIRQUALITYFORECAST2' as table_name, COUNT(*) as row_count 
FROM DEMO.DEMO.AIRQUALITYFORECAST2;

-- Recent observations by state
SELECT 
  STATECODE,
  PARAMETERNAME,
  AVG(AQI) as avg_aqi,
  MAX(DATEOBSERVED) as latest_observation
FROM DEMO.DEMO.AIRQUALITY2
GROUP BY STATECODE, PARAMETERNAME
ORDER BY STATECODE, PARAMETERNAME;

-- PM2.5 levels across all states
SELECT 
  STATECODE,
  REPORTINGAREA,
  AVG(AQI) as avg_pm25_aqi,
  MIN(AQI) as min_pm25_aqi,
  MAX(AQI) as max_pm25_aqi
FROM DEMO.DEMO.AIRQUALITY2
WHERE PARAMETERNAME = 'PM2.5'
GROUP BY STATECODE, REPORTINGAREA
ORDER BY avg_pm25_aqi DESC;

-- Forecast availability by state
SELECT 
  STATECODE,
  COUNT(*) as forecast_count,
  MIN(DATEFORECAST) as earliest_forecast,
  MAX(DATEFORECAST) as latest_forecast
FROM DEMO.DEMO.AIRQUALITYFORECAST2
GROUP BY STATECODE
ORDER BY STATECODE;

-- ============================================================================
-- End of Test Queries
-- ============================================================================

