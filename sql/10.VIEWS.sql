---------------------------------------------------------
-- SMART ENERGY ANALYTICS PLATFORM
-- FILE: 10.VIEWS.sql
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
-- HIGH ENERGY CONSUMPTION VIEW
---------------------------------------------------------

CREATE OR REPLACE VIEW HIGH_ENERGY_CONSUMPTION_VIEW AS

SELECT
    customerId,
    customerName,
    city,
    customerType,
    unitsConsumed,
    billAmount,
    CONSUMPTION_CATEGORY,
    BILLING_CATEGORY
FROM FACT_ENERGY_CONSUMPTION
WHERE unitsConsumed >= 600;

---------------------------------------------------------
-- CITY ENERGY ANALYTICS VIEW
---------------------------------------------------------

CREATE OR REPLACE VIEW CITY_ENERGY_ANALYTICS_VIEW AS

SELECT
    city,
    COUNT(customerId) AS TOTAL_CUSTOMERS,
    SUM(unitsConsumed) AS TOTAL_UNITS,
    AVG(unitsConsumed) AS AVG_UNITS,
    SUM(billAmount) AS TOTAL_BILL
FROM FACT_ENERGY_CONSUMPTION
GROUP BY city;

---------------------------------------------------------
-- CUSTOMER BILLING ANALYTICS VIEW
---------------------------------------------------------

CREATE OR REPLACE VIEW CUSTOMER_BILLING_ANALYTICS_VIEW AS

SELECT
    customerId,
    customerName,
    city,
    customerType,
    SUM(unitsConsumed) AS TOTAL_UNITS,
    SUM(billAmount) AS TOTAL_BILL
FROM FACT_ENERGY_CONSUMPTION
GROUP BY
    customerId,
    customerName,
    city,
    customerType;

---------------------------------------------------------
-- MONTHLY ENERGY TREND VIEW
---------------------------------------------------------

CREATE OR REPLACE VIEW MONTHLY_ENERGY_TREND_VIEW AS

SELECT
    YEAR(readingDate) AS YEAR,
    MONTH(readingDate) AS MONTH,
    SUM(unitsConsumed) AS TOTAL_UNITS,
    SUM(billAmount) AS TOTAL_REVENUE
FROM FACT_ENERGY_CONSUMPTION
GROUP BY
    YEAR(readingDate),
    MONTH(readingDate);

---------------------------------------------------------
-- PAYMENT STATUS ANALYTICS VIEW
---------------------------------------------------------

CREATE OR REPLACE VIEW PAYMENT_STATUS_ANALYTICS_VIEW AS

SELECT
    paymentStatus,
    COUNT(transactionId) AS TOTAL_TRANSACTIONS,
    SUM(billAmount) AS TOTAL_AMOUNT
FROM FACT_ENERGY_CONSUMPTION
GROUP BY paymentStatus;

---------------------------------------------------------
-- ALERT ANALYTICS VIEW
---------------------------------------------------------

CREATE OR REPLACE VIEW ALERT_ANALYTICS_VIEW AS

SELECT
    customerId,
    alertReason,
    alertStatus,
    consumptionScore
FROM DIM_ALERT;

---------------------------------------------------------
-- VERIFY FACT TABLE
---------------------------------------------------------

SELECT COUNT(*) AS FACT_COUNT
FROM FACT_ENERGY_CONSUMPTION;

---------------------------------------------------------
-- VERIFY DIM ALERT
---------------------------------------------------------

SELECT COUNT(*) AS ALERT_COUNT
FROM DIM_ALERT;

---------------------------------------------------------
-- VERIFY HIGH ENERGY VIEW
---------------------------------------------------------

SELECT *
FROM HIGH_ENERGY_CONSUMPTION_VIEW
LIMIT 10;

---------------------------------------------------------
-- VERIFY CITY ANALYTICS VIEW
---------------------------------------------------------

SELECT *
FROM CITY_ENERGY_ANALYTICS_VIEW
LIMIT 10;

---------------------------------------------------------
-- VERIFY CUSTOMER BILLING VIEW
---------------------------------------------------------

SELECT *
FROM CUSTOMER_BILLING_ANALYTICS_VIEW
LIMIT 10;

---------------------------------------------------------
-- VERIFY MONTHLY TREND VIEW
---------------------------------------------------------

SELECT *
FROM MONTHLY_ENERGY_TREND_VIEW
LIMIT 10;

---------------------------------------------------------
-- VERIFY PAYMENT STATUS VIEW
---------------------------------------------------------

SELECT *
FROM PAYMENT_STATUS_ANALYTICS_VIEW
LIMIT 10;

---------------------------------------------------------
-- VERIFY ALERT VIEW
---------------------------------------------------------

SELECT *
FROM ALERT_ANALYTICS_VIEW
LIMIT 10;
