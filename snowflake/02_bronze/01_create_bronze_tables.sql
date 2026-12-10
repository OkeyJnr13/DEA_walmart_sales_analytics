-- Purpose: Create Bronze tables that mirror the source CSVs + audit columns
USE ROLE SYSADMIN;
USE WAREHOUSE WALMART_WH;
USE SCHEMA WALMART_DB.BRONZE;

CREATE OR REPLACE TABLE stores (
  store         INT,
  type          VARCHAR(1),
  size          INT,
  _source_file  VARCHAR,
  _loaded_at    TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);

CREATE OR REPLACE TABLE department (
  store         INT,
  dept          INT,
  date          DATE,
  weekly_sales  NUMBER(12,2),
  isholiday     BOOLEAN,
  _source_file  VARCHAR,
  _loaded_at    TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);

CREATE OR REPLACE TABLE fact (
  store         INT,
  date          DATE,
  temperature   NUMBER(6,2),
  fuel_price    NUMBER(6,3),
  markdown1     NUMBER(12,2),
  markdown2     NUMBER(12,2),
  markdown3     NUMBER(12,2),
  markdown4     NUMBER(12,2),
  markdown5     NUMBER(12,2),
  cpi           NUMBER(14,7),
  unemployment  NUMBER(6,3),
  isholiday     BOOLEAN,
  _source_file  VARCHAR,
  _loaded_at    TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);