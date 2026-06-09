# Sales Data Warehouse — dbt + PostgreSQL

## Project Overview

End-to-end Sales Data Warehouse built with dbt Core and PostgreSQL,
implementing a Star Schema for analytics-ready reporting.

## Stack

- **Database**: PostgreSQL 18
- **Transformation**: dbt Core 1.8
- **Schema Pattern**: Star Schema (Kimball methodology)

## Architecture

Raw (seeds) → Staging (views) → Marts (tables)

## Models

### Staging

| Model         | Description                              |
| ------------- | ---------------------------------------- |
| stg_orders    | Cleaned, typed orders with gross revenue |
| stg_customers | Cleaned customers with full_name derived |
| stg_products  | Products with margin_pct calculated      |

### Marts

| Model         | Description                                       |
| ------------- | ------------------------------------------------- |
| fact_orders   | Central fact table with window function analytics |
| dim_customers | Customer dimension with surrogate keys            |
| dim_products  | Product dimension with surrogate keys             |
| dim_date      | Date spine for time-based analysis                |

## dbt Features Used

- Sources & staging pattern
- Surrogate keys via dbt_utils
- Relationships, not_null, unique tests
- Window functions (LAG, running totals, ROW_NUMBER)
- dbt docs with full lineage graph

## How to Run

dbt deps && dbt seed && dbt run && dbt test

See the dbt Lineage Graph

- bashdbt docs generate
- dbt docs serve
  This opens a browser at http://localhost:8080 showing:

Lineage graph — visual DAG of how raw → staging → marts connect
Model documentation — every table, column, test described
Test results — which tests passed
