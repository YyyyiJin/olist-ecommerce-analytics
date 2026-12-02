# Olist E-Commerce Analytics

**End-to-End Analytics Engineering Project | Snowflake · dbt · Power BI**

## Overview

This portfolio project transforms the public Olist Brazilian e-commerce dataset into business-ready analytics using Snowflake, dbt, and Power BI. It demonstrates data warehousing, modular SQL transformations, metric definition, dashboard development, and data validation.

## Architecture

```mermaid
flowchart TD
    A[Olist CSV dataset] --> B[Snowflake RAW schema]
    B --> C[dbt staging views]
    C --> D[dbt intermediate views]
    D --> E[dbt analytics marts]
    E --> F[Power BI semantic model]
    F --> G[Sales Overview dashboard]
```

## Tech Stack

- **Warehouse:** Snowflake
- **Transformation:** dbt (Snowflake Workspaces)
- **BI:** Power BI Service (web)
- **Languages:** SQL, YAML, DAX

## Data Modeling

The implemented dbt project uses three transformation layers:

| Layer | Purpose | Examples |
| --- | --- | --- |
| Staging | Clean and standardize raw data | `stg_orders`, `stg_order_items`, `stg_order_payments`, `stg_customers` |
| Intermediate | Aggregate to a consistent grain before joining | `int_order_items`, `int_order_payments` |
| Marts | Publish analysis-ready tables | `fct_orders`, `dim_customers`, `mart_monthly_sales`, `mart_delivery_performance` |

The order-level aggregation pattern helps prevent **join fanout**, which otherwise inflates financial metrics when multiple payment and item records exist for one order.

## Sales Overview Dashboard

The Power BI dashboard includes:

- Total GMV
- Total Orders
- Average Order Value (AOV)
- Monthly GMV trend
- Monthly orders trend
- Month-over-month GMV growth (positive/negative conditional coloring)
- Date-range slicer

### Verified all-period KPI totals

| Metric | Snowflake result | Power BI display |
| --- | ---: | ---: |
| Total product GMV | 13,494,400.74 | 13.49M |
| Total orders | 98,207 | 98K |
| Average order value | 137.41 | 137.41 |

> **Scope:** These totals were validated for the full available dataset. The final report has a default date filter beginning February 2017, so its displayed KPI values can differ from the all-period totals.

## Data Quality Findings

The early history is sparse: September 2016 has 2 orders, October 2016 has 293, and December 2016 has 1. November 2016 is absent from the monthly mart. Consequently, month-over-month growth in the early periods can be extremely volatile.

**Important modeling caveat:** `LAG()` over existing monthly rows returns the previous *available* row, not necessarily the previous calendar month. A production-ready improvement is to join to a continuous calendar/month spine and return `NULL` when a valid prior calendar month is unavailable.

For the sales dashboard, the default analysis window was set to February 2017 through August 2018 to reduce distortion from sparse early periods. This is a reporting choice, not a deletion or correction of source records.

## Repository Layout

```text
olist-ecommerce-analytics/
├── README.md
├── .gitignore
├── dbt_project/              # Export actual Snowflake dbt project files here
│   └── EXPORT_INSTRUCTIONS.md
├── validation/
│   └── validate_sales.sql
├── docs/
│   ├── project_notes.md
│   └── data_pipeline.mmd
└── powerbi/
    └── DASHBOARD_INSTRUCTIONS.md
```

## How to Reproduce

1. Download the Olist e-commerce dataset from its original public dataset page.
2. Load the raw CSV tables into a Snowflake database (`ECOMMERCE_DB.RAW` in this implementation).
3. Export the **actual** dbt project from Snowflake Workspaces into `dbt_project/`.
4. Configure the dbt profile for your own Snowflake account and run the project. Do not commit credentials or private keys.
5. Validate the mart metrics using `validation/validate_sales.sql`.
6. Connect Power BI Service to the Snowflake analytics mart and rebuild or import the report.

> **Reproducibility status:** The SQL models, YAML definitions, and dashboard file have **not yet been exported** from their respective applications. This repository is a documentation starter until those actual project artifacts are added. No sample SQL models are represented as completed source files.

## Potential Improvements

- Build a continuous calendar/month spine for strict month-over-month calculations.
- Add comprehensive dbt uniqueness, not-null, and relationship tests.
- Extend customer and delivery performance reporting.
- Add an automated build/test pipeline and document refresh strategy.

## Data Attribution

Dataset: **Brazilian E-Commerce Public Dataset by Olist**, distributed on Kaggle. See the original dataset page for licensing and usage terms before republishing source data.
