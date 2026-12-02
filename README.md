# Olist E-Commerce Analytics

### End-to-End Analytics Engineering Project | Snowflake · dbt · Power BI

## 1. Project Overview

This project demonstrates an end-to-end analytics engineering workflow using the Olist Brazilian E-Commerce dataset.

The objective is to transform raw transactional data into reliable, analytics-ready datasets and build an interactive business intelligence dashboard for monitoring sales performance.

**Tech Stack:** Snowflake, dbt, SQL, Power BI, GitHub

## 2. Data Architecture

```text
Kaggle Olist Dataset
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

The pipeline follows a layered transformation architecture to separate raw data ingestion, data cleaning, business logic, and reporting.

## 3. Data Modeling

### Staging Layer

Standardizes raw source tables, cleans fields, and prepares consistent datasets for downstream transformations.

Includes customers, orders, order items, payments, products, sellers, reviews, and product category translations.

### Intermediate Layer

Aggregates order items and payments to the order level before joining them with other datasets.

This approach helps prevent join fanout and metric inflation caused by one-to-many relationships.

### Analytics Marts

| Model | Purpose |
|---|---|
| `dim_customers` | Customer dimension |
| `fct_orders` | Order-level fact table |
| `mart_monthly_sales` | Monthly GMV, order volume, and AOV reporting |
| `mart_delivery_performance` | Delivery performance analysis |

## 4. Power BI Dashboard

![E-Commerce Sales Performance Dashboard](powerbi/dashboard.png)

The Power BI dashboard provides an interactive overview of e-commerce performance.

**Key metrics:**

- Total Gross Merchandise Value (GMV)
- Total Orders
- Average Order Value (AOV)
- Monthly GMV Trend
- Monthly Orders Trend
- Month-over-Month GMV Growth

Positive and negative growth rates are highlighted using conditional formatting.

[View Power BI Files](powerbi/)

## 5. Data Quality and Validation

Data validation includes:

- Comparing aggregated Snowflake metrics with Power BI KPI values
- Checking monthly order counts and GMV
- Identifying incomplete reporting periods
- Reviewing month-over-month growth calculations
- Avoiding double counting through order-level aggregation

For the full dataset, SQL validation returned approximately:

| Metric | Result |
|---|---:|
| Total GMV | 13,494,400.74 |
| Total Orders | 98,207 |
| Average Order Value | 137.41 |

These values were reconciled against the Power BI dashboard.

## 6. Repository Structure

```text
olist-ecommerce-analytics/
├── README.md
├── olist_ecommerce_analytics/
│   ├── models/
│   │   ├── staging/
│   │   ├── intermediate/
│   │   └── marts/
│   ├── dbt_project.yml
│   └── packages.yml
└── powerbi/
    ├── README.md
    ├── dashboard.png
    └── E-Commerce Sales Performance Dashboard.pbix
```

## 7. Key Engineering Concepts

This project demonstrates:

- Cloud data warehousing with Snowflake
- Modular SQL transformation using dbt
- Layered analytics data modeling
- Fact and dimension table design
- Prevention of join fanout and double counting
- KPI calculation and reconciliation
- Interactive business intelligence reporting
- Version control and project documentation

## 8. Future Improvements

Potential enhancements include:

- Automated data ingestion and orchestration
- Additional dbt data quality tests
- Customer segmentation and cohort analysis
- Delivery performance and seller analytics
- Incremental data processing
- CI/CD for dbt model validation

## 9. Data Source

**Dataset:** Brazilian E-Commerce Public Dataset by Olist

Source: [Kaggle — Olist Brazilian E-Commerce](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

---

*This project was developed as a hands-on analytics engineering portfolio project.*
