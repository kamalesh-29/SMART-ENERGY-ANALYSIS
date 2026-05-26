---------------------------------------------------------
-- SMART ENERGY ANALYTICS PLATFORM
-- FILE: 08.TASKS.sql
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
-- CUSTOMER CLEAN TASK
---------------------------------------------------------

CREATE OR REPLACE TASK CUSTOMER_TASK

WAREHOUSE = ENERGY_WH

SCHEDULE = '1 MINUTE'

WHEN SYSTEM$STREAM_HAS_DATA('ENERGY_DB.RAW.CUSTOMER_STREAM')

AS

INSERT INTO ENERGY_DB.CORE.CUSTOMER_CLEAN

SELECT

    customerId,

    customerName,

    meterNumber,

    city,

    customerType

FROM (

    SELECT

        customerId,

        customerName,

        meterNumber,

        city,

        customerType,

        ROW_NUMBER() OVER(
            PARTITION BY meterNumber
            ORDER BY customerId
        ) AS rn

    FROM ENERGY_DB.RAW.CUSTOMER_STREAM

    WHERE customerId IS NOT NULL
      AND customerId <> ''
      AND meterNumber IS NOT NULL
      AND meterNumber <> ''

)

WHERE rn = 1;

---------------------------------------------------------
-- METER READING TASK
---------------------------------------------------------

CREATE OR REPLACE TASK METER_READING_TASK

WAREHOUSE = ENERGY_WH

SCHEDULE = '1 MINUTE'

WHEN SYSTEM$STREAM_HAS_DATA('ENERGY_DB.RAW.METER_READING_STREAM')

AS

INSERT INTO ENERGY_DB.CORE.METER_READING_CLEAN

SELECT

    readingId,

    customerId,

    unitsConsumed,

    readingDate,

    readingStatus

FROM (

    SELECT

        readingId,

        customerId,

        unitsConsumed,

        readingDate,

        readingStatus,

        ROW_NUMBER() OVER(
            PARTITION BY readingId
            ORDER BY readingDate DESC
        ) AS rn

    FROM ENERGY_DB.RAW.METER_READING_STREAM

    WHERE readingId IS NOT NULL
      AND customerId IS NOT NULL
      AND unitsConsumed >= 0
      AND readingDate IS NOT NULL

)

WHERE rn = 1;

---------------------------------------------------------
-- BILLING TRANSACTION TASK
---------------------------------------------------------

CREATE OR REPLACE TASK BILLING_TRANSACTION_TASK

WAREHOUSE = ENERGY_WH

SCHEDULE = '1 MINUTE'

WHEN SYSTEM$STREAM_HAS_DATA('ENERGY_DB.RAW.BILLING_TRANSACTION_STREAM')

AS

INSERT INTO ENERGY_DB.CORE.BILLING_TRANSACTION_CLEAN

SELECT

    transactionId,

    customerId,

    billAmount,

    dueDate,

    paymentStatus

FROM (

    SELECT

        transactionId,

        customerId,

        billAmount,

        dueDate,

        paymentStatus,

        ROW_NUMBER() OVER(
            PARTITION BY transactionId
            ORDER BY dueDate DESC
        ) AS rn

    FROM ENERGY_DB.RAW.BILLING_TRANSACTION_STREAM

    WHERE transactionId IS NOT NULL
      AND customerId IS NOT NULL
      AND billAmount > 0
      AND dueDate IS NOT NULL

)

WHERE rn = 1;

---------------------------------------------------------
-- POWER STATION TASK
---------------------------------------------------------

CREATE OR REPLACE TASK POWER_STATION_TASK

WAREHOUSE = ENERGY_WH

SCHEDULE = '1 MINUTE'

WHEN SYSTEM$STREAM_HAS_DATA('ENERGY_DB.RAW.POWER_STATION_STREAM')

AS

INSERT INTO ENERGY_DB.CORE.POWER_STATION_CLEAN

SELECT

    stationId,

    stationName,

    location,

    operationalStatus

FROM (

    SELECT

        stationId,

        stationName,

        location,

        operationalStatus,

        ROW_NUMBER() OVER(
            PARTITION BY stationId
            ORDER BY stationId
        ) AS rn

    FROM ENERGY_DB.RAW.POWER_STATION_STREAM

    WHERE stationId IS NOT NULL
      AND stationId <> ''

)

WHERE rn = 1;

---------------------------------------------------------
-- CONSUMPTION ALERT TASK
---------------------------------------------------------

CREATE OR REPLACE TASK CONSUMPTION_ALERT_TASK

WAREHOUSE = ENERGY_WH

SCHEDULE = '1 MINUTE'

WHEN SYSTEM$STREAM_HAS_DATA('ENERGY_DB.RAW.CONSUMPTION_ALERT_STREAM')

AS

INSERT INTO ENERGY_DB.CORE.CONSUMPTION_ALERT_CLEAN

SELECT

    raw_data:alertId::STRING AS alertId,

    raw_data:customerId::STRING AS customerId,

    raw_data:alertReason::STRING AS alertReason,

    raw_data:consumptionScore::FLOAT AS consumptionScore,

    raw_data:alertStatus::STRING AS alertStatus

FROM ENERGY_DB.RAW.CONSUMPTION_ALERT_STREAM

WHERE raw_data:alertId IS NOT NULL
  AND raw_data:customerId IS NOT NULL;

---------------------------------------------------------
-- RESUME TASKS
---------------------------------------------------------

ALTER TASK CUSTOMER_TASK RESUME;

ALTER TASK METER_READING_TASK RESUME;

ALTER TASK BILLING_TRANSACTION_TASK RESUME;

ALTER TASK POWER_STATION_TASK RESUME;

ALTER TASK CONSUMPTION_ALERT_TASK RESUME;

---------------------------------------------------------
-- VERIFY TASKS
---------------------------------------------------------

SHOW TASKS;

---------------------------------------------------------
-- VERIFY CORE TABLE COUNTS
---------------------------------------------------------

SELECT COUNT(*) AS CUSTOMER_COUNT
FROM ENERGY_DB.CORE.CUSTOMER_CLEAN;

SELECT COUNT(*) AS READING_COUNT
FROM ENERGY_DB.CORE.METER_READING_CLEAN;

SELECT COUNT(*) AS BILLING_COUNT
FROM ENERGY_DB.CORE.BILLING_TRANSACTION_CLEAN;

SELECT COUNT(*) AS STATION_COUNT
FROM ENERGY_DB.CORE.POWER_STATION_CLEAN;

SELECT * FROM ENERGY_DB.CORE.CONSUMPTION_ALERT_CLEAN;
