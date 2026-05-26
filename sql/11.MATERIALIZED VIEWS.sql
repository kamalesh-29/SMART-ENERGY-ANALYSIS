---------------------------------------------------------
-- SMART ENERGY ANALYTICS PLATFORM
-- FILE: 11.MATERIALIZED VIEWS.sql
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
-- CREATE PHYSICAL FACT TABLE
---------------------------------------------------------

CREATE OR REPLACE TABLE FACT_ENERGY_CONSUMPTION_TABLE AS

SELECT *
FROM FACT_ENERGY_CONSUMPTION;

---------------------------------------------------------
-- CREATE PHYSICAL ALERT TABLE
---------------------------------------------------------

CREATE OR REPLACE TABLE DIM_ALERT_TABLE AS

SELECT *
FROM DIM_ALERT;

---------------------------------------------------------
-- CITY ENERGY SUMMARY MV
---------------------------------------------------------

CREATE OR REPLACE MATERIALIZED VIEW MV_CITY_ENERGY_SUMMARY AS

SELECT
    city,
    COUNT(customerId) AS TOTAL_CUSTOMERS,
    SUM(unitsConsumed) AS TOTAL_UNITS,
    SUM(billAmount) AS TOTAL_BILL
FROM FACT_ENERGY_CONSUMPTION_TABLE
GROUP BY city;

---------------------------------------------------------
-- MONTHLY ENERGY ANALYTICS MV
---------------------------------------------------------

CREATE OR REPLACE MATERIALIZED VIEW MV_MONTHLY_ENERGY_ANALYTICS AS

SELECT
    YEAR(readingDate) AS YEAR,
    MONTH(readingDate) AS MONTH,
    SUM(unitsConsumed) AS TOTAL_UNITS,
    SUM(billAmount) AS TOTAL_REVENUE
FROM FACT_ENERGY_CONSUMPTION_TABLE
GROUP BY
    YEAR(readingDate),
    MONTH(readingDate);

---------------------------------------------------------
-- PAYMENT STATUS SUMMARY MV
---------------------------------------------------------

CREATE OR REPLACE MATERIALIZED VIEW MV_PAYMENT_STATUS_SUMMARY AS

SELECT
    paymentStatus,
    COUNT(transactionId) AS TOTAL_TRANSACTIONS,
    SUM(billAmount) AS TOTAL_AMOUNT
FROM FACT_ENERGY_CONSUMPTION_TABLE
GROUP BY paymentStatus;

---------------------------------------------------------
-- HIGH CONSUMPTION CUSTOMERS MV
---------------------------------------------------------

CREATE OR REPLACE MATERIALIZED VIEW MV_HIGH_CONSUMPTION_CUSTOMERS AS

SELECT
    customerId,
    customerName,
    city,
    unitsConsumed,
    billAmount
FROM FACT_ENERGY_CONSUMPTION_TABLE
WHERE unitsConsumed >= 600;

---------------------------------------------------------
-- ALERT ANALYTICS MV
---------------------------------------------------------

CREATE OR REPLACE MATERIALIZED VIEW MV_ALERT_ANALYTICS AS

SELECT
    alertStatus,
    COUNT(alertId) AS TOTAL_ALERTS,
    AVG(consumptionScore) AS AVG_SCORE
FROM DIM_ALERT_TABLE
GROUP BY alertStatus;

---------------------------------------------------------
-- VERIFY MATERIALIZED VIEWS
---------------------------------------------------------

SELECT *
FROM MV_CITY_ENERGY_SUMMARY
LIMIT 10;

SELECT *
FROM MV_MONTHLY_ENERGY_ANALYTICS
LIMIT 10;

SELECT *
FROM MV_PAYMENT_STATUS_SUMMARY
LIMIT 10;

SELECT *
FROM MV_HIGH_CONSUMPTION_CUSTOMERS
LIMIT 10;

SELECT *
FROM MV_ALERT_ANALYTICS
LIMIT 10;
