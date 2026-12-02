# Power BI | E-Commerce Sales Performance Dashboard

## Overview

This Power BI dashboard is part of an end-to-end analytics engineering project built using **Snowflake, dbt, and Power BI**.

The dashboard analyzes the Olist Brazilian E-Commerce dataset and provides an interactive view of sales performance, order volume, and month-over-month growth.

The goal is to transform raw transactional data into actionable business insights through a structured data pipeline and intuitive visualizations.

## Dashboard Preview

![E-Commerce Sales Performance Dashboard](dashboard.png)

## Key Performance Indicators (KPIs)

| KPI | Description |
|---|---|
| Total GMV | Total gross merchandise value generated from product sales |
| Total Orders | Number of orders included in the sales analysis |
| Average Order Value (AOV) | Total GMV divided by total orders |
| MoM GMV Growth | Percentage change in GMV compared with the previous reporting month |

## Dashboard Features

**1. Sales Performance Overview**

KPI cards summarize overall GMV, total orders, and average order value.

**2. Monthly GMV Trend**

A line chart visualizes monthly sales performance and helps identify changes in revenue patterns over time.

**3. Monthly Orders Trend**

An area chart illustrates order volume trends and supports comparison with GMV performance.

**4. Month-over-Month Growth**

A column chart displays monthly GMV growth rates, with conditional formatting:

- Green: Positive or zero growth
- Red: Negative growth

**5. Interactive Date Filtering**

A date-range slicer enables users to explore sales performance across different reporting periods.

## Data Architecture

The dashboard consumes analytics-ready data prepared through the following pipeline:

```text
Olist E-Commerce Dataset (CSV)
            |
            v
Snowflake RAW Layer
            |
            v
dbt Staging Models
            |
            v
dbt Intermediate Models
            |
            v
dbt Analytics Marts
            |
            v
Power BI Dashboard
```

**Primary reporting model:** `ECOMMERCE_DB.ANALYTICS.MART_MONTHLY_SALES`

Data transformations, aggregation logic, and business metrics are maintained in dbt models.

## Data Quality and Validation

SQL-based validation was performed to compare dashboard KPIs against the Snowflake reporting mart.

The project also includes checks for incomplete reporting periods, which can distort month-over-month growth calculations.

## Files

| File | Description |
|---|---|
| `dashboard.png` | Dashboard preview |
| `E-Commerce Sales Performance Dashboard.pbix` | Editable Power BI report |

## Tools & Technologies

- **Power BI:** Interactive dashboards, DAX measures, KPI reporting, conditional formatting
- **Snowflake:** Cloud data warehouse and analytical queries
- **dbt:** SQL transformations, modular data modeling, and analytics marts
- **SQL:** KPI calculations and data validation

## Business Value

This dashboard demonstrates how an end-to-end analytics pipeline can support:

- Monitoring sales performance and order trends
- Identifying changes in monthly business growth
- Comparing revenue and order volume patterns
- Providing consistent, reusable metrics for business reporting

---

**Dataset:** Olist Brazilian E-Commerce Public Dataset (Kaggle)

**Project:** [Olist E-Commerce Analytics](https://github.com/YyyyiJin/olist-ecommerce-analytics)
