---------------------------------------------------------
-- SMART ENERGY ANALYTICS PLATFORM
-- FILE: 12.RBAC.sql
---------------------------------------------------------

-- USE ROLE
USE ROLE ACCOUNTADMIN;

-- USE WAREHOUSE
USE WAREHOUSE ENERGY_WH;

-- USE DATABASE
USE DATABASE ENERGY_DB;

---------------------------------------------------------
-- CREATE ROLES
---------------------------------------------------------

CREATE OR REPLACE ROLE ENGINEER_ROLE;

CREATE OR REPLACE ROLE ANALYST_ROLE;

CREATE OR REPLACE ROLE VIEWER_ROLE;

---------------------------------------------------------
-- CREATE USERS
---------------------------------------------------------

CREATE OR REPLACE USER ENGINEER_USER
PASSWORD = 'Engineer@123'
DEFAULT_ROLE = ENGINEER_ROLE
DEFAULT_WAREHOUSE = ENERGY_WH;

CREATE OR REPLACE USER ANALYST_USER
PASSWORD = 'Analyst@123'
DEFAULT_ROLE = ANALYST_ROLE
DEFAULT_WAREHOUSE = ENERGY_WH;

CREATE OR REPLACE USER VIEWER_USER
PASSWORD = 'Viewer@123'
DEFAULT_ROLE = VIEWER_ROLE
DEFAULT_WAREHOUSE = ENERGY_WH;

---------------------------------------------------------
-- GRANT ROLES TO USERS
---------------------------------------------------------

GRANT ROLE ENGINEER_ROLE TO USER ENGINEER_USER;

GRANT ROLE ANALYST_ROLE TO USER ANALYST_USER;

GRANT ROLE VIEWER_ROLE TO USER VIEWER_USER;

---------------------------------------------------------
-- ENGINEER ROLE ACCESS
---------------------------------------------------------

GRANT USAGE
ON WAREHOUSE ENERGY_WH
TO ROLE ENGINEER_ROLE;

GRANT USAGE
ON DATABASE ENERGY_DB
TO ROLE ENGINEER_ROLE;

GRANT USAGE
ON ALL SCHEMAS IN DATABASE ENERGY_DB
TO ROLE ENGINEER_ROLE;

GRANT ALL PRIVILEGES
ON ALL TABLES IN SCHEMA ENERGY_DB.RAW
TO ROLE ENGINEER_ROLE;

GRANT ALL PRIVILEGES
ON ALL TABLES IN SCHEMA ENERGY_DB.CORE
TO ROLE ENGINEER_ROLE;

GRANT ALL PRIVILEGES
ON ALL DYNAMIC TABLES IN SCHEMA ENERGY_DB.MART
TO ROLE ENGINEER_ROLE;

GRANT ALL PRIVILEGES
ON ALL VIEWS IN SCHEMA ENERGY_DB.MART
TO ROLE ENGINEER_ROLE;

GRANT ALL PRIVILEGES
ON ALL MATERIALIZED VIEWS IN SCHEMA ENERGY_DB.MART
TO ROLE ENGINEER_ROLE;

---------------------------------------------------------
-- ANALYST ROLE ACCESS
---------------------------------------------------------

GRANT USAGE
ON WAREHOUSE ENERGY_WH
TO ROLE ANALYST_ROLE;

GRANT USAGE
ON DATABASE ENERGY_DB
TO ROLE ANALYST_ROLE;

GRANT USAGE
ON SCHEMA ENERGY_DB.MART
TO ROLE ANALYST_ROLE;

GRANT SELECT
ON ALL DYNAMIC TABLES IN SCHEMA ENERGY_DB.MART
TO ROLE ANALYST_ROLE;

GRANT SELECT
ON ALL VIEWS IN SCHEMA ENERGY_DB.MART
TO ROLE ANALYST_ROLE;

GRANT SELECT
ON ALL MATERIALIZED VIEWS IN SCHEMA ENERGY_DB.MART
TO ROLE ANALYST_ROLE;

---------------------------------------------------------
-- VIEWER ROLE ACCESS
---------------------------------------------------------

GRANT USAGE
ON WAREHOUSE ENERGY_WH
TO ROLE VIEWER_ROLE;

GRANT USAGE
ON DATABASE ENERGY_DB
TO ROLE VIEWER_ROLE;

GRANT USAGE
ON SCHEMA ENERGY_DB.MART
TO ROLE VIEWER_ROLE;

---------------------------------------------------------
-- VIEWER DYNAMIC TABLE ACCESS
---------------------------------------------------------

GRANT SELECT
ON ALL DYNAMIC TABLES IN SCHEMA ENERGY_DB.MART
TO ROLE VIEWER_ROLE;

---------------------------------------------------------
-- VIEWER VIEW ACCESS
---------------------------------------------------------

GRANT SELECT
ON ALL VIEWS IN SCHEMA ENERGY_DB.MART
TO ROLE VIEWER_ROLE;

---------------------------------------------------------
-- VIEWER MATERIALIZED VIEW ACCESS
---------------------------------------------------------

GRANT SELECT
ON ALL MATERIALIZED VIEWS IN SCHEMA ENERGY_DB.MART
TO ROLE VIEWER_ROLE;

---------------------------------------------------------
-- FUTURE DYNAMIC TABLE ACCESS
---------------------------------------------------------

GRANT SELECT
ON FUTURE DYNAMIC TABLES IN SCHEMA ENERGY_DB.MART
TO ROLE VIEWER_ROLE;

---------------------------------------------------------
-- FUTURE VIEW ACCESS
---------------------------------------------------------

GRANT SELECT
ON FUTURE VIEWS IN SCHEMA ENERGY_DB.MART
TO ROLE VIEWER_ROLE;

---------------------------------------------------------
-- FUTURE MATERIALIZED VIEW ACCESS
---------------------------------------------------------

GRANT SELECT
ON FUTURE MATERIALIZED VIEWS IN SCHEMA ENERGY_DB.MART
TO ROLE VIEWER_ROLE;

---------------------------------------------------------
-- VERIFY ROLES
---------------------------------------------------------

SHOW ROLES;

---------------------------------------------------------
-- VERIFY USERS
---------------------------------------------------------

SHOW USERS;

---------------------------------------------------------
-- VERIFY ENGINEER ROLE
---------------------------------------------------------

SHOW GRANTS TO ROLE ENGINEER_ROLE;

---------------------------------------------------------
-- VERIFY ANALYST ROLE
---------------------------------------------------------

SHOW GRANTS TO ROLE ANALYST_ROLE;

---------------------------------------------------------
-- VERIFY VIEWER ROLE
---------------------------------------------------------

SHOW GRANTS TO ROLE VIEWER_ROLE;
