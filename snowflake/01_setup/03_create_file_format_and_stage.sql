-- Purpose: Define how to read the CSVs and point a stage at S3
USE ROLE SYSADMIN;
USE WAREHOUSE WALMART_WH;
USE SCHEMA WALMART_DB.BRONZE;

CREATE OR REPLACE FILE FORMAT ff_csv_walmart
  TYPE = CSV
  SKIP_HEADER = 1
  FIELD_OPTIONALLY_ENCLOSED_BY = '"'
  NULL_IF = ('NA', '')
  DATE_FORMAT = 'YYYY-MM-DD';

CREATE OR REPLACE STAGE stg_s3_walmart_bronze
  URL = 's3://dea-walmart-analysis-project/src/'
  STORAGE_INTEGRATION = walmart_s3_int
  FILE_FORMAT = ff_csv_walmart;

-- Test the connection
LIST @stg_s3_walmart_src;