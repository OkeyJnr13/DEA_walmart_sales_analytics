-- Purpose: Let Snowflake assume an AWS IAM role to read S3
-- Requires ACCOUNTADMIN (integrations are account-level objects)
USE ROLE ACCOUNTADMIN;

CREATE OR REPLACE STORAGE INTEGRATION walmart_s3_int
  TYPE = EXTERNAL_STAGE
  STORAGE_PROVIDER = 'S3'
  ENABLED = TRUE
  STORAGE_AWS_ROLE_ARN = 'arn:aws:iam::155715554470:role/snowflake_walmart_s3_role'
  STORAGE_ALLOWED_LOCATIONS = ('s3://dea-walmart-analysis-project/src/');

-- Let SYSADMIN use it to create stages
GRANT USAGE ON INTEGRATION walmart_s3_int TO ROLE SYSADMIN;

-- Copy STORAGE_AWS_IAM_USER_ARN and STORAGE_AWS_EXTERNAL_ID from this output
DESC INTEGRATION walmart_s3_int; -- Describes the integration and shows the values for STORAGE_AWS_IAM_USER_ARN and STORAGE_AWS_EXTERNAL_ID