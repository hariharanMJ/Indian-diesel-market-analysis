# SQL Scripts — Indian Diesel Market Analysis

These scripts preserve the 11 Snowflake object definitions exported from the project.

## Folder structure

- `bronze/` — 2 raw landing tables
- `silver/` — 2 cleaned views
- `gold/` — 7 analytical and dashboard views

## Execution order

Run the scripts in this order:

1. `bronze/vehicle_registrations_raw.sql`
2. `bronze/vehicle_fuel_monthly_raw.sql`
3. `silver/vehicle_registrations_clean.sql`
4. `silver/vehicle_fuel_monthly_clean.sql`
5. `gold/vw_vehicle_registrations_analytics.sql`
6. `gold/vw_vehicle_fuel_family.sql`
7. Remaining Gold views (annual fuel mix, diesel market share, state performance, and dashboard views).

Run each script in Snowsight with a role that has permission to create objects in the database and schemas.

**Important:** The Bronze table scripts create empty table structures. They do not include the source CSV files, stages, file formats, `COPY INTO` commands, or loaded data. Those ingestion assets must be preserved separately if you want to rebuild the data from scratch.

The exported DDL is retained as the source of truth. Each script adds only the database/schema execution context needed to run it from Snowsight.
