---------------------------------------------------------
-- SMART ENERGY ANALYTICS PLATFORM
-- FILE: 14.ANALYTICS QUERY.sql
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
-- TOTAL CUSTOMERS
---------------------------------------------------------

SELECT

    COUNT(*) AS TOTAL_CUSTOMERS

FROM DIM_CUSTOMER;

---------------------------------------------------------
-- TOTAL POWER STATIONS
---------------------------------------------------------

SELECT

    COUNT(*) AS TOTAL_POWER_STATIONS

FROM DIM_POWER_STATION;

---------------------------------------------------------
-- TOTAL ENERGY CONSUMPTION
---------------------------------------------------------

SELECT

    SUM(unitsConsumed) AS TOTAL_ENERGY_CONSUMPTION

FROM FACT_ENERGY_CONSUMPTION;

---------------------------------------------------------
-- TOTAL REVENUE
---------------------------------------------------------

SELECT

    SUM(billAmount) AS TOTAL_REVENUE

FROM FACT_ENERGY_CONSUMPTION;

---------------------------------------------------------
-- AVERAGE ENERGY CONSUMPTION
---------------------------------------------------------

SELECT

    AVG(unitsConsumed) AS AVG_ENERGY_CONSUMPTION

FROM FACT_ENERGY_CONSUMPTION;

---------------------------------------------------------
-- CITY WISE ENERGY ANALYSIS
---------------------------------------------------------

SELECT

    city,

    SUM(unitsConsumed) AS TOTAL_UNITS,

    SUM(billAmount) AS TOTAL_REVENUE

FROM FACT_ENERGY_CONSUMPTION

GROUP BY city

ORDER BY TOTAL_UNITS DESC;

---------------------------------------------------------
-- TOP 10 HIGH ENERGY CONSUMERS
---------------------------------------------------------

SELECT

    customerId,

    customerName,

    city,

    unitsConsumed,

    billAmount

FROM FACT_ENERGY_CONSUMPTION

ORDER BY unitsConsumed DESC

LIMIT 10;

---------------------------------------------------------
-- HIGH BILLING CUSTOMERS
---------------------------------------------------------

SELECT

    customerId,

    customerName,

    billAmount,

    BILLING_CATEGORY

FROM FACT_ENERGY_CONSUMPTION

WHERE BILLING_CATEGORY IN ('HIGH BILL', 'VERY HIGH BILL')

ORDER BY billAmount DESC;

---------------------------------------------------------
-- ALERT SEVERITY ANALYSIS
---------------------------------------------------------

SELECT

    ALERT_SEVERITY,

    COUNT(*) AS TOTAL_ALERTS

FROM DIM_ALERT

GROUP BY ALERT_SEVERITY

ORDER BY TOTAL_ALERTS DESC;

---------------------------------------------------------
-- MONTHLY ENERGY TREND
---------------------------------------------------------

SELECT

    YEAR(readingDate) AS YEAR,

    MONTHNAME(readingDate) AS MONTH,

    SUM(unitsConsumed) AS TOTAL_UNITS

FROM FACT_ENERGY_CONSUMPTION

GROUP BY

    YEAR(readingDate),

    MONTHNAME(readingDate)

ORDER BY YEAR;

---------------------------------------------------------
-- PAYMENT STATUS ANALYSIS
---------------------------------------------------------

SELECT

    paymentStatus,

    COUNT(*) AS TOTAL_TRANSACTIONS,

    SUM(billAmount) AS TOTAL_AMOUNT

FROM FACT_ENERGY_CONSUMPTION

GROUP BY paymentStatus;

---------------------------------------------------------
-- CUSTOMER TYPE ANALYSIS
---------------------------------------------------------

SELECT

    customerType,

    COUNT(*) AS TOTAL_CUSTOMERS,

    AVG(unitsConsumed) AS AVG_CONSUMPTION,

    AVG(billAmount) AS AVG_BILL

FROM FACT_ENERGY_CONSUMPTION

GROUP BY customerType;

---------------------------------------------------------
-- CRITICAL ALERT CUSTOMERS
---------------------------------------------------------

SELECT

    customerId,

    alertReason,

    consumptionScore,

    ALERT_SEVERITY

FROM DIM_ALERT

WHERE ALERT_SEVERITY = 'CRITICAL';

---------------------------------------------------------
-- POWER STATION STATUS ANALYSIS
---------------------------------------------------------

SELECT

    operationalStatus,

    COUNT(*) AS TOTAL_STATIONS

FROM DIM_POWER_STATION

GROUP BY operationalStatus;

---------------------------------------------------------
-- ENERGY CONSUMPTION CATEGORY ANALYSIS
---------------------------------------------------------

SELECT

    CONSUMPTION_CATEGORY,

    COUNT(*) AS TOTAL_CUSTOMERS,

    AVG(unitsConsumed) AS AVG_UNITS

FROM FACT_ENERGY_CONSUMPTION

GROUP BY CONSUMPTION_CATEGORY;

---------------------------------------------------------
-- BILLING CATEGORY ANALYSIS
---------------------------------------------------------

SELECT

    BILLING_CATEGORY,

    COUNT(*) AS TOTAL_CUSTOMERS,

    AVG(billAmount) AS AVG_BILL

FROM FACT_ENERGY_CONSUMPTION

GROUP BY BILLING_CATEGORY;

---------------------------------------------------------
-- TOP REVENUE GENERATING CITIES
---------------------------------------------------------

SELECT

    city,

    SUM(billAmount) AS TOTAL_REVENUE

FROM FACT_ENERGY_CONSUMPTION

GROUP BY city

ORDER BY TOTAL_REVENUE DESC

LIMIT 10;

---------------------------------------------------------
-- VERIFY ANALYTICS QUERIES
---------------------------------------------------------

SHOW VIEWS;

SHOW MATERIALIZED VIEWS;
