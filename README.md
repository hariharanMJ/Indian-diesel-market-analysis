# Indian Diesel Market Analysis — Snowflake Data Engineering Project


# Indian Diesel Vehicle Market Analysis (2021–2025)

An end-to-end **Data Engineering portfolio project** demonstrating data ingestion, transformation, data quality validation, and analytical data modelling using Snowflake SQL. The project explores fuel trends in the Indian vehicle registration market through a Bronze–Silver–Gold architecture.

## Project Overview

The objective is to analyse diesel vehicle registrations, understand changes in diesel market share, and explore the growth of alternative fuel technologies across vehicle segments, states and manufacturers.

## Technology Stack

- Snowflake SQL
- Snowsight Dashboards
- Kaggle Dataset
- GitHub

## Data Source

[Kaggle – Indian Vehicle Registration Data (2020–2025)](https://www.kaggle.com/datasets/aatifahmad123/indian-vehicle-registration-data-202025)

The project uses two datasets:
- Detailed vehicle registration records.
- State-level monthly fuel registration aggregates.

These datasets are analysed separately because they have different levels of detail and coverage.

## Data Architecture

The project follows a Medallion Architecture:

| Layer | Purpose |
|---|---|
| Bronze | Raw data ingestion |
| Silver | Data cleaning and standardisation |
| Gold | Analytical views and business metrics |

## Key Analysis Areas

1. Annual fuel mix and diesel market share.
2. State-level diesel registration patterns.
3. Vehicle segment fuel preferences.
4. Manufacturer-level diesel exposure.
5. Growth of CNG, electric and hybrid registrations.

## Key Findings

Based on the detailed registration dataset and the defined diesel-relevant market:

- Diesel share declined from 40.00% in 2021 to 36.65% in 2025.
- Diesel registrations increased from 41,420 to 56,002.
- CNG share increased from 8.37% to 17.50%.
- Electric share increased from 3.53% to 12.11%.
- Agricultural tractors and goods carriers remained highly diesel-dependent.
- Passenger vehicle fuel composition showed increasing adoption of alternative fuel families.

## Dashboard

Interactive analysis was developed using Snowflake Snowsight.

*Dashboard screenshots will be added here.*

## Methodology and Limitations

- Vehicle counts represent weighted registration counts, not record counts.
- Two-wheelers are excluded from the primary diesel-relevant market analysis.
- Fuel categories are grouped into analytical fuel families.
- Records with unavailable fuel classifications are excluded from fuel-choice share denominators.
- The dataset is a Kaggle-provided sample and should not be interpreted as a complete representation of India's national vehicle registrations.
- Fuel-family classifications are analytical conventions, not official government classifications.

## Project Structure

SQL scripts, dashboard screenshots, methodology documentation and analytical findings will be added as the project develops.

## Author

**Hariharan M**

GitHub: [hariharanMJ](https://github.com/hariharanMJ)
