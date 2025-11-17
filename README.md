# Air Quality Semantic Model for Snowflake Cortex Analyst

This semantic model enables natural language queries for air quality analytics in Snowflake, powered by Cortex Analyst.

## Overview

This production-ready semantic model provides access to air quality data including PM10, PM2.5, and Ozone (O3) measurements across multiple US states.

### Data Sources

- **DEMO.DEMO.AIRQUALITY2**: Historical air quality observations (335 records)
- **DEMO.DEMO.AIRQUALITYFORECAST2**: Air quality forecasts (1,597 records)

### Available States

- CA (California)
- CT (Connecticut)
- IL (Illinois)
- MA (Massachusetts)
- NJ (New Jersey)
- NY (New York)
- TX (Texas)

### Air Quality Parameters

- **O3**: Ozone levels
- **PM10**: Particulate matter 10 micrometers or less
- **PM2.5**: Fine particulate matter 2.5 micrometers or less

## Semantic Model File

**File**: `air_quality_semantic_model.yaml`

### Key Features

✅ **Two Logical Tables**
- `air_quality_observations`: Historical measurements
- `air_quality_forecasts`: Future predictions

✅ **Comprehensive Dimensions**
- Date/time fields (DATEOBSERVED, HOUROBSERVED, DATEFORECAST)
- Location fields (STATECODE, REPORTINGAREA)
- Parameter types (PARAMETERNAME)
- Quality categories (CATEGORYNAME)
- Geographic coordinates (LATITUDE, LONGITUDE)

✅ **Measures**
- AQI (Air Quality Index)
- Observation/forecast counts

✅ **6 Verified Queries** (All tested and working)
1. Average PM10 values
2. Ozone levels in NJ
3. Air quality by state and parameter
4. High AQI readings
5. Ozone forecast for NJ
6. Air quality category distribution in NJ

✅ **Natural Language Support**
- Extensive synonyms for all fields
- Custom instructions for text-to-SQL conversion
- Context-aware query generation

## Sample Natural Language Questions

The semantic model can answer questions like:

- "What are PM10 values on average?"
- "What are ozone levels in NJ?"
- "Show me the highest air quality index readings"
- "What is the forecasted ozone level in New Jersey?"
- "How many air quality readings in NJ fall into each category?"
- "What are the average, minimum, and maximum AQI values by state?"
- "Which locations have the worst air quality?"
- "What are the PM2.5 levels in California?"

## Verified Queries

All queries have been tested against the Snowflake database and return valid results.

### Query 1: Average PM10 Values
```sql
SELECT 
  AVG(AQI) as average_pm10_aqi,
  COUNT(*) as measurement_count
FROM DEMO.DEMO.AIRQUALITY2
WHERE PARAMETERNAME = 'PM10';
```

### Query 2: Ozone Levels in NJ
```sql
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
```

### Query 3: Air Quality by State and Parameter
```sql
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
```

### Query 4: High AQI Readings
```sql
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
```

### Query 5: Ozone Forecast in NJ
```sql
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
```

### Query 6: Air Quality Category Distribution in NJ
```sql
SELECT 
  CATEGORYNAME,
  COUNT(*) as count,
  ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) as percentage
FROM DEMO.DEMO.AIRQUALITY2
WHERE STATECODE = 'NJ'
GROUP BY CATEGORYNAME
ORDER BY count DESC;
```

## AQI (Air Quality Index) Scale

| AQI Range | Category | Health Implications |
|-----------|----------|---------------------|
| 0-50 | Good | Air quality is satisfactory |
| 51-100 | Moderate | Acceptable for most people |
| 101-150 | Unhealthy for Sensitive Groups | Sensitive individuals may experience health effects |
| 151-200 | Unhealthy | Everyone may begin to experience health effects |
| 201-300 | Very Unhealthy | Health alert: The risk of health effects is increased for everyone |
| 301-500 | Hazardous | Health warning of emergency conditions |

## Usage with Snowflake Cortex Analyst

1. Upload the `air_quality_semantic_model.yaml` to your Snowflake stage
2. Create a Cortex Analyst instance using this semantic model
3. Start asking natural language questions about air quality

### Example Usage

```sql
-- Create a stage for the semantic model (if not exists)
CREATE STAGE IF NOT EXISTS semantic_models;

-- Upload the YAML file to the stage
PUT file:///path/to/air_quality_semantic_model.yaml @semantic_models;

-- Use with Cortex Analyst
SELECT SNOWFLAKE.CORTEX.COMPLETE(
  'What are the average PM10 values in New Jersey?',
  semantic_model => '@semantic_models/air_quality_semantic_model.yaml'
);
```

## Data Quality Notes

- **AIRQUALITY2**: Contains 335 observations across 7 states
  - Categories: Good (88 records in NJ), Moderate (14 records in NJ)
  - Date range: Recent observations from 2025
  
- **AIRQUALITYFORECAST2**: Contains 1,597 forecast records
  - Includes detailed discussion notes about weather conditions affecting air quality
  - Forecasts available for multiple days ahead

## Custom Instructions

The semantic model includes custom instructions to help Cortex Analyst:

- Convert state names to state codes (e.g., "New Jersey" → "NJ")
- Map common pollutant names to parameter codes (e.g., "ozone" → "O3")
- Use appropriate aggregations (AVG for averages)
- Sort by most recent dates first
- Filter by location and parameter type when mentioned
- Always use fully qualified table names

## Relationship Rules

Following Snowflake semantic model best practices:
- Primary keys defined using UUID columns
- Empty relationships array (no joins needed as tables are independent)
- All table references use fully qualified names (database.schema.table)

## File Structure

```
SemanticViewOzone/
├── air_quality_semantic_model.yaml  # Main semantic model
├── README.md                         # This documentation
└── test_queries.sql                  # Test query script
```

## Testing

All verified queries have been tested against the live Snowflake database and return valid results. The queries cover:

- Aggregations (AVG, MIN, MAX, COUNT)
- Filtering (WHERE clauses with multiple conditions)
- Grouping (GROUP BY)
- Sorting (ORDER BY)
- Window functions (OVER clause)
- Both historical and forecast tables

## Support

For questions about the semantic model or data:
- Review the YAML file for complete field definitions
- Check the verified queries for example SQL patterns
- Consult Snowflake Cortex Analyst documentation: https://docs.snowflake.com/en/user-guide/snowflake-cortex/cortex-analyst

---

**Created**: November 13, 2025  
**Database**: DEMO  
**Schema**: DEMO  
**Tables**: AIRQUALITY2, AIRQUALITYFORECAST2