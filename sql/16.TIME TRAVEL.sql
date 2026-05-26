---------------------------------------------------------
-- SMART ENERGY ANALYTICS PLATFORM
-- FILE: 16.TIME TRAVEL.sql
---------------------------------------------------------

-- USE ROLE
USE ROLE ACCOUNTADMIN;

-- USE WAREHOUSE
USE WAREHOUSE ENERGY_WH;

-- USE DATABASE
USE DATABASE ENERGY_DB;

-- USE SCHEMA
USE SCHEMA CORE;

---------------------------------------------------------
-- SET DATA RETENTION TIME FOR CORE TABLES
---------------------------------------------------------

ALTER TABLE ENERGY_DB.CORE.CUSTOMER_CLEAN
SET DATA_RETENTION_TIME_IN_DAYS = 1;

ALTER TABLE ENERGY_DB.CORE.METER_READING_CLEAN
SET DATA_RETENTION_TIME_IN_DAYS = 1;

ALTER TABLE ENERGY_DB.CORE.BILLING_TRANSACTION_CLEAN
SET DATA_RETENTION_TIME_IN_DAYS = 1;

ALTER TABLE ENERGY_DB.CORE.POWER_STATION_CLEAN
SET DATA_RETENTION_TIME_IN_DAYS = 1;

ALTER TABLE ENERGY_DB.CORE.CONSUMPTION_ALERT_CLEAN
SET DATA_RETENTION_TIME_IN_DAYS = 1;

---------------------------------------------------------
-- VERIFY RETENTION SETTINGS
---------------------------------------------------------

SHOW TABLES LIKE '%CLEAN%' IN SCHEMA ENERGY_DB.CORE;

---------------------------------------------------------
-- TIME TRAVEL QUERY - CUSTOMER TABLE (5 MINUTES AGO)
---------------------------------------------------------

SELECT *
FROM ENERGY_DB.CORE.CUSTOMER_CLEAN
AT (OFFSET => -60 * 5)
LIMIT 10;

---------------------------------------------------------
-- TIME TRAVEL QUERY - METER READING TABLE (5 MINUTES AGO)
---------------------------------------------------------

SELECT *
FROM ENERGY_DB.CORE.METER_READING_CLEAN
AT (OFFSET => -60 * 5)
LIMIT 10;

---------------------------------------------------------
-- TIME TRAVEL QUERY - BILLING TABLE (5 MINUTES AGO)
---------------------------------------------------------

SELECT *
FROM ENERGY_DB.CORE.BILLING_TRANSACTION_CLEAN
AT (OFFSET => -60 * 5)
LIMIT 10;

---------------------------------------------------------
-- TIME TRAVEL QUERY - POWER STATION TABLE (5 MINUTES AGO)
---------------------------------------------------------

SELECT *
FROM ENERGY_DB.CORE.POWER_STATION_CLEAN
AT (OFFSET => -60 * 5)
LIMIT 10;

---------------------------------------------------------
-- TIME TRAVEL QUERY - ALERT TABLE (5 MINUTES AGO)
---------------------------------------------------------

SELECT *
FROM ENERGY_DB.CORE.CONSUMPTION_ALERT_CLEAN
AT (OFFSET => -60 * 5)
LIMIT 10;

---------------------------------------------------------
-- COUNT COMPARISON: CURRENT VS 5 MINUTES AGO
---------------------------------------------------------

SELECT
    'CUSTOMER' AS TABLE_NAME,
    (SELECT COUNT(*) FROM ENERGY_DB.CORE.CUSTOMER_CLEAN) AS CURRENT_COUNT,
    (SELECT COUNT(*) FROM ENERGY_DB.CORE.CUSTOMER_CLEAN AT (OFFSET => -60 * 5)) AS PAST_COUNT;

SELECT
    'METER_READING' AS TABLE_NAME,
    (SELECT COUNT(*) FROM ENERGY_DB.CORE.METER_READING_CLEAN) AS CURRENT_COUNT,
    (SELECT COUNT(*) FROM ENERGY_DB.CORE.METER_READING_CLEAN AT (OFFSET => -60 * 5)) AS PAST_COUNT;

SELECT
    'BILLING' AS TABLE_NAME,
    (SELECT COUNT(*) FROM ENERGY_DB.CORE.BILLING_TRANSACTION_CLEAN) AS CURRENT_COUNT,
    (SELECT COUNT(*) FROM ENERGY_DB.CORE.BILLING_TRANSACTION_CLEAN AT (OFFSET => -60 * 5)) AS PAST_COUNT;

SELECT
    'POWER_STATION' AS TABLE_NAME,
    (SELECT COUNT(*) FROM ENERGY_DB.CORE.POWER_STATION_CLEAN) AS CURRENT_COUNT,
    (SELECT COUNT(*) FROM ENERGY_DB.CORE.POWER_STATION_CLEAN AT (OFFSET => -60 * 5)) AS PAST_COUNT;

SELECT
    'ALERT' AS TABLE_NAME,
    (SELECT COUNT(*) FROM ENERGY_DB.CORE.CONSUMPTION_ALERT_CLEAN) AS CURRENT_COUNT,
    (SELECT COUNT(*) FROM ENERGY_DB.CORE.CONSUMPTION_ALERT_CLEAN AT (OFFSET => -60 * 5)) AS PAST_COUNT;

---------------------------------------------------------
-- UNDROP TABLE EXAMPLE
---------------------------------------------------------

-- DROP TABLE ENERGY_DB.CORE.CUSTOMER_CLEAN;

-- UNDROP TABLE ENERGY_DB.CORE.CUSTOMER_CLEAN;

---------------------------------------------------------
-- CLONE TABLE FROM TIME TRAVEL
---------------------------------------------------------

-- CREATE TABLE ENERGY_DB.CORE.CUSTOMER_CLEAN_BACKUP
-- CLONE ENERGY_DB.CORE.CUSTOMER_CLEAN
-- AT (OFFSET => -60 * 5);

---------------------------------------------------------
-- VERIFY TIME TRAVEL
---------------------------------------------------------

SELECT CURRENT_TIMESTAMP();

SHOW TABLES LIKE '%CLEAN%' IN SCHEMA ENERGY_DB.CORE;
