# Analysis-of-online-campaign-details
# Online Advertising Campaign Performance Analysis

## Project Overview

This project focuses on analyzing online advertising campaign performance using Google Ads and Facebook Ads data.

The main objective is to evaluate advertising spend, campaign revenue, ROMI (Return on Marketing Investment), audience reach, and ad set performance through SQL queries.

The analysis is performed using PostgreSQL in DBeaver.

## Tools & Technologies

- **Database:** PostgreSQL
- **SQL Environment:** DBeaver
- **Data Source:** Google Ads and Facebook Ads datasets
- **Database Name:** `ads_analysis_goit_course`
- **Schema:** `public`

## Dataset & Tables

The project uses the following existing tables:

**Main Tables**
- `facebook_ads_basic_daily`
- `google_ads_basic_daily`

**Supporting Tables**
- `facebook_adset`
- `facebook_campaign`

All tables are located in the `public` schema of the `ads_analysis_goit_course` database.

## Business Questions & Analysis

The project addresses the following business questions:

### 1. Daily Advertising Spend Analysis
- Calculate the average, maximum, and minimum daily advertising spend separately for Google Ads and Facebook Ads.

### 2. Top 5 Days by Total ROMI
- Calculate the combined ROMI for Google and Facebook advertising campaigns.
- Identify and rank the top 5 days with the highest total ROMI in descending order.
- Display the date and corresponding ROMI value.

### 3. Weekly Campaign Performance
- Identify the campaign with the highest total conversion value on a weekly basis.
- Determine the corresponding week and record value.

### 4. Monthly Audience Reach Growth
- Identify the campaign with the largest increase in audience reach on a monthly basis.

### 5. Longest Continuous Advertising Activity
- Identify the `adset_name` with the longest uninterrupted advertising activity across Google Ads and Facebook Ads.
- Calculate and display the duration of the continuous activity.

## Key SQL Concepts

The analysis involves the following SQL techniques:

- Aggregate Functions (`AVG`, `MAX`, `MIN`, `SUM`)
- Common Table Expressions (CTEs)
- `JOIN` operations
- `UNION ALL`
- Window Functions
- Date and Time Functions
- `GROUP BY` and `ORDER BY`
- Conditional Aggregation
- Marketing Performance Metrics (ROMI)

## Project Objectives

- Compare advertising expenditure across Google and Facebook platforms.
- Evaluate marketing campaign profitability using ROMI.
- Identify high-performing days and weeks.
- Measure monthly audience reach growth.
- Analyze advertising activity continuity at the ad set level.

## Expected Outcome

This project demonstrates the ability to use SQL to combine advertising datasets, calculate marketing performance indicators, identify trends, and extract actionable business insights from digital advertising data.
