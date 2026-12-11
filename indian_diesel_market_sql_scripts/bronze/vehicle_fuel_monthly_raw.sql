-- Object: DIESEL_MARKET_DB.BRONZE.VEHICLE_FUEL_MONTHLY_RAW
-- Source: exported Snowflake DDL
-- Execution context:
USE DATABASE DIESEL_MARKET_DB;
USE SCHEMA BRONZE;

create or replace TABLE VEHICLE_FUEL_MONTHLY_RAW (
	STATE_NAME VARCHAR(200),
	REGISTRATION_MONTH_MMYY VARCHAR(20),
	FUEL_NAME VARCHAR(100),
	VEHICLE_COUNT VARCHAR(50)
)COMMENT='The table contains monthly fuel usage counts for registered vehicles by fuel type and state. Each record summarizes the number of vehicles using a specific fuel within a given state for a specific registration month.'
;
