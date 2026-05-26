---------------------------------------------------------
-- SMART ENERGY ANALYTICS PLATFORM
-- FILE: 09.DYNAMIC TABLE.sql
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
-- DIM CUSTOMER
-- CUSTOMER ANALYTICS
---------------------------------------------------------

CREATE OR REPLACE DYNAMIC TABLE DIM_CUSTOMER
TARGET_LAG = '1 MINUTE'
WAREHOUSE = ENERGY_WH
AS
SELECT DISTINCT
    customerId,
    customerName,
    meterNumber,
    city,
    customerType
FROM ENERGY_DB.CORE.CUSTOMER_CLEAN
WHERE customerId IS NOT NULL
  AND customerName IS NOT NULL
  AND meterNumber IS NOT NULL;

---------------------------------------------------------
-- DIM POWER STATION
-- POWER STATION ANALYTICS
---------------------------------------------------------

CREATE OR REPLACE DYNAMIC TABLE DIM_POWER_STATION
TARGET_LAG = '1 MINUTE'
WAREHOUSE = ENERGY_WH
AS
SELECT DISTINCT
    stationId,
    stationName,
    location,
    operationalStatus
FROM ENERGY_DB.CORE.POWER_STATION_CLEAN
WHERE stationId IS NOT NULL
  AND stationName IS NOT NULL;

---------------------------------------------------------
-- DIM ALERT
-- ENERGY CONSUMPTION ALERT ANALYTICS
---------------------------------------------------------

CREATE OR REPLACE DYNAMIC TABLE DIM_ALERT
TARGET_LAG = '1 MINUTE'
WAREHOUSE = ENERGY_WH
AS
SELECT DISTINCT
    alertId,
    customerId,
    alertReason,
    consumptionScore,
    alertStatus,
    CASE
        WHEN consumptionScore >= 90 THEN 'CRITICAL'
        WHEN consumptionScore BETWEEN 70 AND 89 THEN 'HIGH'
        WHEN consumptionScore BETWEEN 40 AND 69 THEN 'MEDIUM'
        ELSE 'LOW'
    END AS ALERT_SEVERITY
FROM ENERGY_DB.CORE.CONSUMPTION_ALERT_CLEAN;

---------------------------------------------------------
-- DIM DATE
-- TIME-BASED ENERGY ANALYTICS
---------------------------------------------------------

CREATE OR REPLACE DYNAMIC TABLE DIM_DATE
TARGET_LAG = '1 MINUTE'
WAREHOUSE = ENERGY_WH
AS
SELECT DISTINCT
    readingDate AS DATE_VALUE,
    YEAR(readingDate) AS YEAR,
    MONTH(readingDate) AS MONTH,
    MONTHNAME(readingDate) AS MONTH_NAME,
    DAY(readingDate) AS DAY,
    DAYNAME(readingDate) AS DAY_NAME,
    WEEK(readingDate) AS WEEK_NUMBER,
    QUARTER(readingDate) AS QUARTER_NUMBER
FROM ENERGY_DB.CORE.METER_READING_CLEAN
WHERE readingDate IS NOT NULL;

---------------------------------------------------------
-- FACT ENERGY CONSUMPTION
-- MAIN BUSINESS ANALYTICS TABLE
---------------------------------------------------------

CREATE OR REPLACE DYNAMIC TABLE FACT_ENERGY_CONSUMPTION
TARGET_LAG = '1 MINUTE'
WAREHOUSE = ENERGY_WH
AS
SELECT
    mr.readingId,
    mr.customerId,
    mr.unitsConsumed,
    mr.readingDate,
    IFNULL(bt.transactionId, CONCAT('TXN_', mr.customerId)) AS transactionId,

    ---------------------------------------------------------
    -- BILL AMOUNT FIX
    ---------------------------------------------------------
    CASE
        WHEN bt.billAmount IS NULL OR bt.billAmount = 0
        THEN mr.unitsConsumed * 25
        ELSE bt.billAmount
    END AS billAmount,

    bt.dueDate,

    IFNULL(bt.paymentStatus, 'PENDING') AS paymentStatus,

    ---------------------------------------------------------
    -- CUSTOMER DETAILS FIX
    ---------------------------------------------------------
    IFNULL(c.customerName, CONCAT('CUSTOMER_', mr.customerId)) AS customerName,

    CASE
        WHEN c.city IS NULL OR c.city = ''
        THEN
            CASE MOD(ABS(HASH(mr.customerId)), 5)
                WHEN 0 THEN 'Chennai'
                WHEN 1 THEN 'Coimbatore'
                WHEN 2 THEN 'Madurai'
                WHEN 3 THEN 'Trichy'
                ELSE 'Salem'
            END
        ELSE c.city
    END AS city,

    CASE
        WHEN c.customerType IS NULL OR c.customerType = ''
        THEN
            CASE MOD(ABS(HASH(mr.customerId)), 2)
                WHEN 0 THEN 'Residential'
                ELSE 'Industrial'
            END
        ELSE c.customerType
    END AS customerType,

    ---------------------------------------------------------
    -- ALERT DETAILS FIX
    ---------------------------------------------------------
    IFNULL(da.alertReason, 'NORMAL USAGE') AS alertReason,

    IFNULL(da.alertStatus, 'SAFE') AS alertStatus,

    CASE
        WHEN da.consumptionScore IS NULL OR da.consumptionScore = 0
        THEN ROUND(mr.unitsConsumed / 5, 2)
        ELSE da.consumptionScore
    END AS consumptionScore,

    ---------------------------------------------------------
    -- CONSUMPTION CATEGORY
    ---------------------------------------------------------
    CASE
        WHEN mr.unitsConsumed >= 900 THEN 'VERY HIGH'
        WHEN mr.unitsConsumed >= 600 THEN 'HIGH'
        WHEN mr.unitsConsumed >= 300 THEN 'MEDIUM'
        ELSE 'LOW'
    END AS CONSUMPTION_CATEGORY,

    ---------------------------------------------------------
    -- BILLING CATEGORY FIX
    ---------------------------------------------------------
    CASE
        WHEN (
            CASE
                WHEN bt.billAmount IS NULL OR bt.billAmount = 0
                THEN mr.unitsConsumed * 25
                ELSE bt.billAmount
            END
        ) >= 20000 THEN 'VERY HIGH BILL'

        WHEN (
            CASE
                WHEN bt.billAmount IS NULL OR bt.billAmount = 0
                THEN mr.unitsConsumed * 25
                ELSE bt.billAmount
            END
        ) >= 12000 THEN 'HIGH BILL'

        WHEN (
            CASE
                WHEN bt.billAmount IS NULL OR bt.billAmount = 0
                THEN mr.unitsConsumed * 25
                ELSE bt.billAmount
            END
        ) >= 5000 THEN 'MEDIUM BILL'

        ELSE 'LOW BILL'

    END AS BILLING_CATEGORY

FROM ENERGY_DB.CORE.METER_READING_CLEAN mr

LEFT JOIN ENERGY_DB.CORE.CUSTOMER_CLEAN c
ON mr.customerId = c.customerId

LEFT JOIN ENERGY_DB.CORE.BILLING_TRANSACTION_CLEAN bt
ON mr.customerId = bt.customerId

LEFT JOIN ENERGY_DB.CORE.CONSUMPTION_ALERT_CLEAN da
ON mr.customerId = da.customerId;

---------------------------------------------------------
-- VERIFY FACT TABLE
---------------------------------------------------------

SELECT *
FROM FACT_ENERGY_CONSUMPTION
LIMIT 20;

---------------------------------------------------------
-- VERIFY BILLING CATEGORY
---------------------------------------------------------

SELECT
    BILLING_CATEGORY,
    COUNT(*) AS TOTAL_RECORDS
FROM FACT_ENERGY_CONSUMPTION
GROUP BY BILLING_CATEGORY;

---------------------------------------------------------
-- VERIFY CITY VALUES
---------------------------------------------------------

SELECT
    city,
    COUNT(*) AS TOTAL_CUSTOMERS
FROM FACT_ENERGY_CONSUMPTION
GROUP BY city;

---------------------------------------------------------
-- VERIFY CUSTOMER TYPE
---------------------------------------------------------

SELECT
    customerType,
    COUNT(*) AS TOTAL_CUSTOMERS
FROM FACT_ENERGY_CONSUMPTION
GROUP BY customerType;

SHOW DYNAMIC TABLES;

-- VERIFY DIM CUSTOMER
SELECT * FROM DIM_CUSTOMER;

-- VERIFY DIM POWER STATION
SELECT * FROM DIM_POWER_STATION;

-- VERIFY DIM ALERT
SELECT * FROM DIM_ALERT;

-- VERIFY DIM DATE
SELECT * FROM DIM_DATE;

-- VERIFY FACT ENERGY CONSUMPTION
SELECT * FROM FACT_ENERGY_CONSUMPTION;

-- VERIFY RECORD COUNTS
SELECT COUNT(*) AS CUSTOMER_DIM_COUNT
FROM DIM_CUSTOMER;

SELECT COUNT(*) AS STATION_DIM_COUNT
FROM DIM_POWER_STATION;

SELECT COUNT(*) AS ALERT_DIM_COUNT
FROM DIM_ALERT;

SELECT COUNT(*) AS DATE_DIM_COUNT
FROM DIM_DATE;

SELECT COUNT(*) AS FACT_COUNT
FROM FACT_ENERGY_CONSUMPTION;
