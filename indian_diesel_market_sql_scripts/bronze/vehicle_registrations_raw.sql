-- Object: DIESEL_MARKET_DB.BRONZE.VEHICLE_REGISTRATIONS_RAW
-- Source: exported Snowflake DDL
-- Execution context:
USE DATABASE DIESEL_MARKET_DB;
USE SCHEMA BRONZE;

create or replace TABLE VEHICLE_REGISTRATIONS_RAW (
	REGISTRATION_YEAR VARCHAR(16777216),
	FINANCIAL_YEAR VARCHAR(16777216),
	REGISTRATION_MONTH_MMYY VARCHAR(16777216),
	MAKER_NAME VARCHAR(16777216),
	STATE_NAME VARCHAR(16777216),
	RTO_CODE VARCHAR(16777216),
	RTO_NAME VARCHAR(16777216),
	VEHICLE_CATEGORY_NAME VARCHAR(16777216),
	VEHICLE_MODEL_NAME VARCHAR(16777216),
	FUEL_NAME VARCHAR(16777216),
	VEHICLE_CLASS_NAME VARCHAR(16777216),
	GROSS_VEHICLE_WEIGHT VARCHAR(16777216),
	POLLUTION_NORM VARCHAR(16777216),
	SALE_TYPE VARCHAR(16777216),
	VEHICLE_COUNT VARCHAR(16777216)
)COMMENT='The table contains records of vehicle registration activity by time period and vehicle characteristics. Each record spans a registration month within a financial year and includes attributes such as manufacturer, state and regional transport office, vehicle category and model, fuel type and class, regulatory and weight metrics, sale type, and the count of vehicles.'
;
