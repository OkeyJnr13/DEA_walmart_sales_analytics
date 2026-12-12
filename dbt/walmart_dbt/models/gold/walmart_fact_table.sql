select
    store_id,
    dept_id,
    to_number(to_char(store_date, 'YYYYMMDD'))  as date_id,
    store_weekly_sales,
    fuel_price,
    store_temperature,
    unemployment,
    cpi,
    markdown1, markdown2, markdown3, markdown4, markdown5,
    dbt_valid_from   as vrsn_start_date,
    dbt_valid_to     as vrsn_end_date,
    dbt_valid_from   as insert_date,
    coalesce(dbt_valid_to, dbt_valid_from) as update_date
from {{ ref('snap_walmart_fact') }}