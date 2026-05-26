---------------------------------------------------------
-- SMART ENERGY ANALYTICS PLATFORM
-- FILE: 13.MASKING POLICY.sql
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
-- REMOVE EXISTING MASKING POLICY ASSOCIATIONS
-- NOTE: UNCOMMENT BELOW ONLY IF RE-RUNNING THIS SCRIPT
-- (First run will error because no policies are attached yet)
---------------------------------------------------------

-- ALTER TABLE ENERGY_DB.CORE.CUSTOMER_CLEAN
-- MODIFY COLUMN customerId
-- UNSET MASKING POLICY;

-- ALTER TABLE ENERGY_DB.CORE.CUSTOMER_CLEAN
-- MODIFY COLUMN customerName
-- UNSET MASKING POLICY;

-- ALTER TABLE ENERGY_DB.CORE.CUSTOMER_CLEAN
-- MODIFY COLUMN meterNumber
-- UNSET MASKING POLICY;

-- ALTER TABLE ENERGY_DB.CORE.BILLING_TRANSACTION_CLEAN
-- MODIFY COLUMN billAmount
-- UNSET MASKING POLICY;

-- ALTER TABLE ENERGY_DB.CORE.CONSUMPTION_ALERT_CLEAN
-- MODIFY COLUMN consumptionScore
-- UNSET MASKING POLICY;

---------------------------------------------------------
-- DROP OLD MASKING POLICIES
---------------------------------------------------------

DROP MASKING POLICY IF EXISTS CUSTOMER_ID_MASK;

DROP MASKING POLICY IF EXISTS CUSTOMER_NAME_MASK;

DROP MASKING POLICY IF EXISTS METER_NUMBER_MASK;

DROP MASKING POLICY IF EXISTS BILL_AMOUNT_MASK;

DROP MASKING POLICY IF EXISTS CONSUMPTION_SCORE_MASK;

---------------------------------------------------------
-- CREATE CUSTOMER ID MASKING POLICY
---------------------------------------------------------

CREATE OR REPLACE MASKING POLICY CUSTOMER_ID_MASK

AS (VAL STRING)

RETURNS STRING ->

CASE

    WHEN CURRENT_ROLE() IN ('ACCOUNTADMIN', 'ENGINEER_ROLE')
        THEN VAL

    WHEN CURRENT_ROLE() = 'ANALYST_ROLE'
        THEN CONCAT('CUST_', RIGHT(VAL, 3))

    ELSE 'MASKED_CUSTOMER_ID'

END;

---------------------------------------------------------
-- CREATE CUSTOMER NAME MASKING POLICY
---------------------------------------------------------

CREATE OR REPLACE MASKING POLICY CUSTOMER_NAME_MASK

AS (VAL STRING)

RETURNS STRING ->

CASE

    WHEN CURRENT_ROLE() IN ('ACCOUNTADMIN', 'ENGINEER_ROLE')
        THEN VAL

    WHEN CURRENT_ROLE() = 'ANALYST_ROLE'
        THEN CONCAT(LEFT(VAL, 2), '******')

    ELSE 'MASKED_NAME'

END;

---------------------------------------------------------
-- CREATE METER NUMBER MASKING POLICY
---------------------------------------------------------

CREATE OR REPLACE MASKING POLICY METER_NUMBER_MASK

AS (VAL STRING)

RETURNS STRING ->

CASE

    WHEN CURRENT_ROLE() IN ('ACCOUNTADMIN', 'ENGINEER_ROLE')
        THEN VAL

    WHEN CURRENT_ROLE() = 'ANALYST_ROLE'
        THEN CONCAT('METER_', RIGHT(VAL, 2))

    ELSE 'MASKED_METER'

END;

---------------------------------------------------------
-- CREATE BILL AMOUNT MASKING POLICY
---------------------------------------------------------

CREATE OR REPLACE MASKING POLICY BILL_AMOUNT_MASK

AS (VAL FLOAT)

RETURNS FLOAT ->

CASE

    WHEN CURRENT_ROLE() IN ('ACCOUNTADMIN', 'ENGINEER_ROLE')
        THEN VAL

    WHEN CURRENT_ROLE() = 'ANALYST_ROLE'
        THEN ROUND(VAL, 0)

    ELSE 0

END;

---------------------------------------------------------
-- CREATE CONSUMPTION SCORE MASKING POLICY
---------------------------------------------------------

CREATE OR REPLACE MASKING POLICY CONSUMPTION_SCORE_MASK

AS (VAL FLOAT)

RETURNS FLOAT ->

CASE

    WHEN CURRENT_ROLE() IN ('ACCOUNTADMIN', 'ENGINEER_ROLE')
        THEN VAL

    WHEN CURRENT_ROLE() = 'ANALYST_ROLE'
        THEN ROUND(VAL, 1)

    ELSE 0

END;

---------------------------------------------------------
-- APPLY CUSTOMER ID MASK
---------------------------------------------------------

ALTER TABLE ENERGY_DB.CORE.CUSTOMER_CLEAN

MODIFY COLUMN customerId

SET MASKING POLICY CUSTOMER_ID_MASK;

---------------------------------------------------------
-- APPLY CUSTOMER NAME MASK
---------------------------------------------------------

ALTER TABLE ENERGY_DB.CORE.CUSTOMER_CLEAN

MODIFY COLUMN customerName

SET MASKING POLICY CUSTOMER_NAME_MASK;

---------------------------------------------------------
-- APPLY METER NUMBER MASK
---------------------------------------------------------

ALTER TABLE ENERGY_DB.CORE.CUSTOMER_CLEAN

MODIFY COLUMN meterNumber

SET MASKING POLICY METER_NUMBER_MASK;

---------------------------------------------------------
-- APPLY BILL AMOUNT MASK
---------------------------------------------------------

ALTER TABLE ENERGY_DB.CORE.BILLING_TRANSACTION_CLEAN

MODIFY COLUMN billAmount

SET MASKING POLICY BILL_AMOUNT_MASK;

---------------------------------------------------------
-- APPLY CONSUMPTION SCORE MASK
---------------------------------------------------------

ALTER TABLE ENERGY_DB.CORE.CONSUMPTION_ALERT_CLEAN

MODIFY COLUMN consumptionScore

SET MASKING POLICY CONSUMPTION_SCORE_MASK;

---------------------------------------------------------
-- VERIFY MASKING POLICIES
---------------------------------------------------------

SHOW MASKING POLICIES;

---------------------------------------------------------
-- VERIFY CURRENT ROLE
---------------------------------------------------------

SELECT CURRENT_ROLE();

---------------------------------------------------------
-- VERIFY CUSTOMER MASKING
---------------------------------------------------------

SELECT *

FROM ENERGY_DB.CORE.CUSTOMER_CLEAN

LIMIT 10;

---------------------------------------------------------
-- VERIFY BILLING MASKING
---------------------------------------------------------

SELECT *

FROM ENERGY_DB.CORE.BILLING_TRANSACTION_CLEAN

LIMIT 10;

---------------------------------------------------------
-- VERIFY ALERT MASKING
---------------------------------------------------------

SELECT *

FROM ENERGY_DB.CORE.CONSUMPTION_ALERT_CLEAN

LIMIT 10;
