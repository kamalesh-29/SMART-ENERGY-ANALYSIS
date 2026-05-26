---------------------------------------------------------
-- SMART ENERGY ANALYTICS PLATFORM
-- FILE: 15.VALIDATION QUERY.sql
---------------------------------------------------------

-- USE ROLE
USE ROLE ACCOUNTADMIN;

-- USE WAREHOUSE
USE WAREHOUSE ENERGY_WH;

-- USE DATABASE
USE DATABASE ENERGY_DB;

-- USE SCHEMA
USE SCHEMA MART;

---------------------------------------------------------
-- VALIDATE CUSTOMER DIMENSION
---------------------------------------------------------

SELECT

    COUNT(*) AS TOTAL_CUSTOMERS

FROM DIM_CUSTOMER;

---------------------------------------------------------
-- VALIDATE POWER STATION DIMENSION
---------------------------------------------------------

SELECT

    COUNT(*) AS TOTAL_POWER_STATIONS

FROM DIM_POWER_STATION;

---------------------------------------------------------
-- VALIDATE ALERT DIMENSION
---------------------------------------------------------

SELECT

    COUNT(*) AS TOTAL_ALERTS

FROM DIM_ALERT;

---------------------------------------------------------
-- VALIDATE FACT TABLE
---------------------------------------------------------

SELECT

    COUNT(*) AS TOTAL_FACT_RECORDS

FROM FACT_ENERGY_CONSUMPTION;

---------------------------------------------------------
-- VALIDATE RAW VS CORE CUSTOMER COUNT
---------------------------------------------------------

SELECT
    (SELECT COUNT(*) FROM ENERGY_DB.RAW.CUSTOMER_RAW) AS RAW_COUNT,
    (SELECT COUNT(*) FROM ENERGY_DB.CORE.CUSTOMER_CLEAN) AS CORE_COUNT;

---------------------------------------------------------
-- VALIDATE RAW VS CORE METER READING COUNT
---------------------------------------------------------

SELECT
    (SELECT COUNT(*) FROM ENERGY_DB.RAW.METER_READING_RAW) AS RAW_COUNT,
    (SELECT COUNT(*) FROM ENERGY_DB.CORE.METER_READING_CLEAN) AS CORE_COUNT;

---------------------------------------------------------
-- VALIDATE RAW VS CORE BILLING COUNT
---------------------------------------------------------

SELECT
    (SELECT COUNT(*) FROM ENERGY_DB.RAW.BILLING_TRANSACTION_RAW) AS RAW_COUNT,
    (SELECT COUNT(*) FROM ENERGY_DB.CORE.BILLING_TRANSACTION_CLEAN) AS CORE_COUNT;

---------------------------------------------------------
-- VALIDATE RAW VS CORE POWER STATION COUNT
---------------------------------------------------------

SELECT
    (SELECT COUNT(*) FROM ENERGY_DB.RAW.POWER_STATION_RAW) AS RAW_COUNT,
    (SELECT COUNT(*) FROM ENERGY_DB.CORE.POWER_STATION_CLEAN) AS CORE_COUNT;

---------------------------------------------------------
-- VALIDATE RAW VS CORE ALERT COUNT
---------------------------------------------------------

SELECT
    (SELECT COUNT(*) FROM ENERGY_DB.RAW.CONSUMPTION_ALERT_RAW) AS RAW_COUNT,
    (SELECT COUNT(*) FROM ENERGY_DB.CORE.CONSUMPTION_ALERT_CLEAN) AS CORE_COUNT;

---------------------------------------------------------
-- VALIDATE NULL CHECKS - CUSTOMER
---------------------------------------------------------

SELECT
    COUNT(*) AS NULL_CUSTOMER_IDS
FROM ENERGY_DB.CORE.CUSTOMER_CLEAN
WHERE customerId IS NULL;

---------------------------------------------------------
-- VALIDATE NULL CHECKS - METER READING
---------------------------------------------------------

SELECT
    COUNT(*) AS NULL_READING_IDS
FROM ENERGY_DB.CORE.METER_READING_CLEAN
WHERE readingId IS NULL;

---------------------------------------------------------
-- VALIDATE NEGATIVE UNITS CONSUMED
---------------------------------------------------------

SELECT
    COUNT(*) AS NEGATIVE_UNITS
FROM ENERGY_DB.CORE.METER_READING_CLEAN
WHERE unitsConsumed < 0;

---------------------------------------------------------
-- VALIDATE NEGATIVE BILL AMOUNTS
---------------------------------------------------------

SELECT
    COUNT(*) AS NEGATIVE_BILLS
FROM ENERGY_DB.CORE.BILLING_TRANSACTION_CLEAN
WHERE billAmount < 0;

---------------------------------------------------------
-- VALIDATE DUPLICATE CUSTOMERS
---------------------------------------------------------

SELECT
    customerId,
    COUNT(*) AS DUPLICATE_COUNT
FROM ENERGY_DB.CORE.CUSTOMER_CLEAN
GROUP BY customerId
HAVING COUNT(*) > 1;

---------------------------------------------------------
-- VALIDATE DUPLICATE METER READINGS
---------------------------------------------------------

SELECT
    readingId,
    COUNT(*) AS DUPLICATE_COUNT
FROM ENERGY_DB.CORE.METER_READING_CLEAN
GROUP BY readingId
HAVING COUNT(*) > 1;

---------------------------------------------------------
-- VALIDATE DUPLICATE BILLING TRANSACTIONS
---------------------------------------------------------

SELECT
    transactionId,
    COUNT(*) AS DUPLICATE_COUNT
FROM ENERGY_DB.CORE.BILLING_TRANSACTION_CLEAN
GROUP BY transactionId
HAVING COUNT(*) > 1;

---------------------------------------------------------
-- VALIDATE CITY DISTRIBUTION
---------------------------------------------------------

SELECT
    city,
    COUNT(*) AS TOTAL
FROM ENERGY_DB.CORE.CUSTOMER_CLEAN
GROUP BY city
ORDER BY TOTAL DESC;

---------------------------------------------------------
-- VALIDATE CUSTOMER TYPE DISTRIBUTION
---------------------------------------------------------

SELECT
    customerType,
    COUNT(*) AS TOTAL
FROM ENERGY_DB.CORE.CUSTOMER_CLEAN
GROUP BY customerType
ORDER BY TOTAL DESC;

---------------------------------------------------------
-- VALIDATE PAYMENT STATUS DISTRIBUTION
---------------------------------------------------------

SELECT
    paymentStatus,
    COUNT(*) AS TOTAL
FROM ENERGY_DB.CORE.BILLING_TRANSACTION_CLEAN
GROUP BY paymentStatus
ORDER BY TOTAL DESC;

---------------------------------------------------------
-- VALIDATE ALERT STATUS DISTRIBUTION
---------------------------------------------------------

SELECT
    alertStatus,
    COUNT(*) AS TOTAL
FROM ENERGY_DB.CORE.CONSUMPTION_ALERT_CLEAN
GROUP BY alertStatus
ORDER BY TOTAL DESC;

---------------------------------------------------------
-- VALIDATE POWER STATION STATUS DISTRIBUTION
---------------------------------------------------------

SELECT
    operationalStatus,
    COUNT(*) AS TOTAL
FROM ENERGY_DB.CORE.POWER_STATION_CLEAN
GROUP BY operationalStatus
ORDER BY TOTAL DESC;

---------------------------------------------------------
-- VALIDATE STREAMS
---------------------------------------------------------

SHOW STREAMS;

---------------------------------------------------------
-- VALIDATE TASKS
---------------------------------------------------------

SHOW TASKS;

---------------------------------------------------------
-- VALIDATE PIPES
---------------------------------------------------------

SHOW PIPES;

---------------------------------------------------------
-- VALIDATE DYNAMIC TABLES
---------------------------------------------------------

SHOW DYNAMIC TABLES;

---------------------------------------------------------
-- VALIDATE VIEWS
---------------------------------------------------------

SHOW VIEWS;

---------------------------------------------------------
-- VALIDATE MATERIALIZED VIEWS
---------------------------------------------------------

SHOW MATERIALIZED VIEWS;

---------------------------------------------------------
-- VALIDATE MASKING POLICIES
---------------------------------------------------------

SHOW MASKING POLICIES;
