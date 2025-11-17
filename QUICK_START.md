# Quick Start Guide - Air Quality Semantic Model

## 🚀 Ready to Use!

Your production-ready semantic model for Snowflake Cortex Analyst is complete and validated.

## 📁 Files Created

```
SemanticViewOzone/
├── air_quality_semantic_model.yaml   ⭐ Main semantic model file
├── README.md                          📚 Complete documentation
├── test_queries.sql                   🧪 All test queries
├── VALIDATION_REPORT.md               ✅ Validation results
└── QUICK_START.md                     👋 This file
```

## ⚡ 3-Step Deployment

### Step 1: Upload to Snowflake

```sql
-- Create a stage for semantic models
CREATE STAGE IF NOT EXISTS semantic_models;

-- Upload the YAML file
PUT file:///path/to/air_quality_semantic_model.yaml @semantic_models;

-- Verify upload
LIST @semantic_models;
```

### Step 2: Use with Cortex Analyst

```sql
-- Test with a natural language query
SELECT SNOWFLAKE.CORTEX.COMPLETE(
  'What are the average PM10 values?',
  semantic_model => '@semantic_models/air_quality_semantic_model.yaml'
);
```

### Step 3: Try More Questions!

## 💬 Example Questions to Ask

Copy these directly into Cortex Analyst:

**Basic Queries:**
- "What are PM10 values on average?"
- "What are ozone levels in NJ?"
- "Show me air quality in California"

**Advanced Queries:**
- "Which locations have the highest air quality index?"
- "What is the forecasted ozone level in New Jersey?"
- "How many readings in NJ are in the Good category?"
- "Compare PM2.5 levels across all states"
- "Show me the worst air quality readings"

**Trend Analysis:**
- "What are the average, minimum, and maximum AQI values by state?"
- "How does air quality in Texas compare to New York?"
- "What percentage of air quality readings in each state are Good?"

## 📊 Data Summary

| Metric | Value |
|--------|-------|
| **Tables** | 2 (Observations + Forecasts) |
| **States** | 7 (CA, CT, IL, MA, NJ, NY, TX) |
| **Parameters** | 3 (Ozone/O3, PM10, PM2.5) |
| **Observations** | 335 records |
| **Forecasts** | 1,597 records |
| **Verified Queries** | 6 (all tested) |

## ✅ What's Included

### In the Semantic Model:

✅ **2 Logical Tables**
- air_quality_observations (historical data)
- air_quality_forecasts (predictions)

✅ **11 Dimensions per table**
- Date/time, location, parameters, categories, coordinates

✅ **2 Measures per table**
- AQI values and record counts

✅ **Comprehensive Synonyms**
- Handles variations like "ozone" vs "O3", "New Jersey" vs "NJ"

✅ **Custom Instructions**
- Maps natural language to correct SQL patterns

✅ **6 Verified Queries**
- All tested against live data

## 🎯 Your Original Questions - ANSWERED!

### ✅ "What are pm10 values on average"
**Query in model**: average_pm10_values
```sql
SELECT AVG(AQI) as average_pm10_aqi, COUNT(*) as measurement_count
FROM DEMO.DEMO.AIRQUALITY2 WHERE PARAMETERNAME = 'PM10';
```

### ✅ "What are ozone levels in NJ"
**Query in model**: ozone_levels_in_nj
```sql
SELECT DATEOBSERVED, REPORTINGAREA, AQI, CATEGORYNAME
FROM DEMO.DEMO.AIRQUALITY2
WHERE STATECODE = 'NJ' AND PARAMETERNAME = 'O3'
ORDER BY DATEOBSERVED DESC LIMIT 20;
```

## 🔍 NJ Data Snapshot

Your state of interest (New Jersey) has excellent coverage:

- **Total Observations**: 102 records
- **Good Quality**: 88 records (86.3%)
- **Moderate Quality**: 14 records (13.7%)
- **Reporting Areas**: Northeast Urban, Central, Monmouth County
- **Latest Data**: March 31, 2025
- **Forecasts Available**: Yes, with detailed weather discussions

## 🎨 Natural Language Features

The model understands:

**Synonyms for Ozone:**
- "ozone", "O3", "ozone level"

**Synonyms for Location:**
- "NJ", "New Jersey", "state", "region", "where"

**Synonyms for Date:**
- "date", "when", "observation date", "measurement date"

**Synonyms for Air Quality:**
- "AQI", "air quality index", "air quality", "quality index"

## 📈 AQI Scale Reference

| Range | Category | Color Code |
|-------|----------|------------|
| 0-50 | Good | 🟢 Green |
| 51-100 | Moderate | 🟡 Yellow |
| 101-150 | Unhealthy for Sensitive Groups | 🟠 Orange |
| 151-200 | Unhealthy | 🔴 Red |
| 201-300 | Very Unhealthy | 🟣 Purple |
| 301-500 | Hazardous | 🟤 Maroon |

## 🧪 Test Your Queries

Run the test queries to verify everything works:

```bash
snow sql -f test_queries.sql
```

Or run individual queries from the file.

## 📚 Need More Details?

- **Full Documentation**: See `README.md`
- **Validation Report**: See `VALIDATION_REPORT.md`
- **Test Queries**: See `test_queries.sql`
- **YAML File**: See `air_quality_semantic_model.yaml`

## 🎉 You're All Set!

Your semantic model is:
- ✅ Tested and validated
- ✅ Production-ready
- ✅ Fully documented
- ✅ Answering your specific questions

Start asking questions in natural language and let Cortex Analyst handle the SQL!

---

**Questions?** Review the README.md for comprehensive documentation.  
**Issues?** Check VALIDATION_REPORT.md for detailed test results.

