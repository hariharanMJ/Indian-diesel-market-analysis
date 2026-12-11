# Indian Diesel Market Analysis — Snowflake Data Engineering Project

An end-to-end Data Engineering portfolio project demonstrating data ingestion, data transformation, data quality validation and analytical data modelling using Snowflake SQL.

The project explores diesel vehicle registrations and changing fuel trends in India using a **Bronze–Silver–Gold Medallion Architecture**.

## Project Overview

The objective is to build a structured Snowflake data pipeline using vehicle registration datasets and create analytical views to examine:

- Diesel registration trends and market share.
- State-level diesel registration patterns.
- Fuel preferences across vehicle segments.
- Manufacturer-level diesel exposure.
- Growth of CNG, electric and hybrid vehicle registrations.

## Technology Stack

- **Cloud Data Platform:** Snowflake
- **SQL:** Snowflake SQL
- **Data Loading:** Snowsight Load Data interface
- **Data Visualisation:** Snowflake Snowsight Dashboards
- **Source Data:** Kaggle CSV datasets
- **Version Control:** GitHub

## Data Source

[Kaggle — Indian Vehicle Registration Data (2020–2025)](https://www.kaggle.com/datasets/aatifahmad123/indian-vehicle-registration-data-202025)

Two datasets from the source are used:

1. **Detailed Vehicle Registration Dataset** — vehicle-level registration attributes, including manufacturer, vehicle category, model, fuel type, state and registration period.
2. **State-Level Monthly Fuel Aggregates** — monthly vehicle registration counts by state and fuel type.

The datasets have different levels of detail and coverage. They are transformed and analysed separately and are not combined or added together.

## Data Engineering Architecture

The project follows the Medallion Architecture.

| Layer | Implementation | Purpose |
|---|---|---|
| Bronze | Raw tables | Store source CSV data with original string values |
| Silver | Clean views | Type conversion, standardisation and data quality checks |
| Gold | Analytical views | Fuel-family mapping, market metrics and reporting datasets |


flowchart TD
    A["Kaggle CSV Datasets"] --> B["Snowflake Snowsight<br/>Manual CSV Upload"]
    B --> C["BRONZE<br/>Raw Tables"]
    C --> D["SILVER<br/>Cleaned Views"]
    D --> E["Data Quality<br/>Validation Checks"]
    D --> F["GOLD<br/>Analytical Views"]
    F --> G["Snowsight Dashboard"]
    G --> H["Market Trends<br/>State Analysis<br/>Vehicle Segments<br/>Manufacturer Analysis"]


### Data Pipeline

1. Download the source CSV files from Kaggle.
2. Create the Bronze tables in Snowflake.
3. Load CSV files into Bronze using Snowsight's Load Data interface.
4. Create Silver views to clean and standardise the raw data.
5. Perform data quality and validation checks.
6. Create Gold analytical views for reporting.
7. Build visualisations using Snowflake Snowsight dashboards.

## SQL Project Assets

The SQL scripts are organised in the `indian_diesel_market_sql_scripts` directory.

| Folder | Contents |
|---|---|
| `bronze/` | Database, schema and raw table definitions |
| `silver/` | Data cleaning and standardisation views |
| `gold/` | Analytical view definitions |
| `data_quality/` | Silver-layer validation and data quality queries |
| `analysis/` | Gold-layer analytical queries |

The scripts document the SQL implementation and can be used as a reference for recreating the project in another Snowflake environment.

## Key Findings

The detailed registration dataset, using the defined diesel-relevant market scope, shows the following changes between 2021 and 2025:

- Diesel fuel-family share declined from **40.00% to 36.65%**.
- Diesel registrations increased from **41,420 to 56,002**.
- CNG share increased from **8.37% to 17.50%**.
- Electric share increased from **3.53% to 12.11%**.
- Agricultural tractors and goods carriers remained highly diesel-dependent.

The separate monthly aggregate dataset shows diesel market share declining from **10.45% in 2022 to 9.64% in 2025**.

These percentages come from different datasets and analytical scopes and should not be compared directly.

## Snowflake Dashboard

The project includes a Snowflake Snowsight dashboard covering:

- Annual fuel-mix trends.
- Diesel registrations and market share.
- State-level diesel performance.
- Vehicle-class fuel composition.
- Manufacturer-level diesel share.

See the exported dashboard documentation:

[View Snowsight Dashboard PDF](docs/Snowsight_Dashboard.pdf)

## Methodology and Data Limitations

- Vehicle counts represent weighted registration counts, not simply the number of source records.
- Two-wheelers are excluded from the primary diesel-relevant market analysis.
- Fuel types are grouped into analytical fuel families. These groupings are project-defined conventions, not official government classifications.
- Records with unavailable fuel classifications are excluded from fuel-choice share denominators.
- The monthly aggregate dataset has incomplete coverage for January–March 2020; 2020 is therefore a partial year.
- The source is a Kaggle-provided dataset and should not be interpreted as a verified census of all vehicle registrations in India.
- The detailed and monthly aggregate datasets have different scopes and should be analysed separately.

## Repository Structure

```text
Indian-diesel-market-analysis/
│
├── README.md
│
├── indian_diesel_market_sql_scripts/
│   ├── bronze/
│   ├── silver/
│   ├── gold/
│   ├── data_quality/
│   ├── analysis/
│   └── README.md
│
└── docs/
    └── Snowsight_Dashboard.pdf
```

## Author

**Hariharan M**

GitHub: [hariharanMJ](https://github.com/hariharanMJ)
