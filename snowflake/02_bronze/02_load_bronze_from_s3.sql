-- Purpose: Load S3 files into Bronze tables
USE ROLE SYSADMIN;
USE WAREHOUSE WALMART_WH;
USE SCHEMA WALMART_DB.BRONZE;

COPY INTO stores (store, type, size, _source_file)
FROM (SELECT $1, $2, $3, METADATA$FILENAME
      FROM @stg_s3_walmart_src/stores/);

COPY INTO department (store, dept, date, weekly_sales, isholiday, _source_file)
FROM (SELECT $1, $2, $3, $4, $5, METADATA$FILENAME
      FROM @stg_s3_walmart_src/departments/);

COPY INTO fact (store, date, temperature, fuel_price,
                markdown1, markdown2, markdown3, markdown4, markdown5,
                cpi, unemployment, isholiday, _source_file)
FROM (SELECT $1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, METADATA$FILENAME
      FROM @stg_s3_walmart_src/facts/);

-- Verify
SELECT 'stores' AS tbl, COUNT(*) AS row_count FROM stores
UNION ALL SELECT 'department', COUNT(*) FROM department
UNION ALL SELECT 'fact', COUNT(*) FROM fact;