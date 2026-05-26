# SMART ENERGY ANALYSIS

A comprehensive **Smart Energy Analysis** project built with **Snowflake** and **Power BI** — designed for end-to-end data engineering and analytics on energy consumption data.

## 📁 Project Structure

```
SMART ENERGY ANALYSIS/
├── datasets/                    # Raw data files
│   ├── billing_transactions.csv
│   ├── consumption_alerts.json
│   ├── customers.csv
│   ├── meter_readings.csv
│   └── power_stations.csv
├── sql/                         # Snowflake SQL scripts (ordered pipeline)
│   ├── 01.SETUP.sql
│   ├── 02.FILE FORMAT.sql
│   ├── 03.S3 STAGE.sql
│   ├── 04.RAW TABLE.sql
│   ├── 05.SNOWPIPE.sql
│   ├── 06.STREAMS.sql
│   ├── 07.CORE TABLE.sql
│   ├── 08.TASKS.sql
│   ├── 09.DYNAMIC TABLE.sql
│   ├── 10.VIEWS.sql
│   ├── 11.MATERIALIZED VIEWS.sql
│   ├── 12.RBAC.sql
│   ├── 13.MASKING POLICY.sql
│   ├── 14.ANALYTICS QUERY.sql
│   ├── 15.VALIDATION QUERY.sql
│   └── 16.TIME TRAVEL.sql
├── power bi/                    # Power BI dashboard
│   └── ENERGY.pbix
└── documentaion/                # Documentation (coming soon)
```

## 🛠️ Tech Stack

| Layer              | Technology        |
|--------------------|-------------------|
| Cloud Data Warehouse | Snowflake       |
| Cloud Storage      | AWS S3            |
| Data Ingestion     | Snowpipe          |
| Change Data Capture| Streams & Tasks   |
| Visualization      | Power BI          |
| Security           | RBAC & Masking Policies |

## 🚀 Pipeline Overview

1. **Setup** — Database, schema, and warehouse configuration
2. **File Format** — Define CSV/JSON file formats for ingestion
3. **S3 Stage** — External stage pointing to AWS S3 bucket
4. **Raw Tables** — Landing tables for raw data
5. **Snowpipe** — Automated continuous data ingestion from S3
6. **Streams** — Change Data Capture on raw tables
7. **Core Tables** — Transformed and cleaned data layer
8. **Tasks** — Scheduled task orchestration for ETL
9. **Dynamic Tables** — Auto-refreshing aggregated tables
10. **Views** — Analytical views for reporting
11. **Materialized Views** — Pre-computed views for performance
12. **RBAC** — Role-Based Access Control for data governance
13. **Masking Policies** — Column-level data masking for PII
14. **Analytics Queries** — Business intelligence queries
15. **Validation Queries** — Data quality checks
16. **Time Travel** — Historical data recovery and auditing

## 📊 Dashboard

The Power BI dashboard (`ENERGY.pbix`) provides interactive visualizations for energy consumption trends, billing analysis, and alert monitoring.

## 📄 License

This project is for educational and portfolio purposes.
