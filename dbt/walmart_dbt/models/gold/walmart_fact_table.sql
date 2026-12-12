select
    f.store_id,
    f.dept_id,
    to_number(to_char(f.store_date, 'YYYYMMDD'))  as date_id,
    s.store_size,
    f.store_weekly_sales,
    f.fuel_price,
    f.store_temperature,
    f.unemployment,
    f.cpi,
    f.markdown1, f.markdown2, f.markdown3, f.markdown4, f.markdown5,
    f.dbt_valid_from   as vrsn_start_date,
    f.dbt_valid_to     as vrsn_end_date,
    f.dbt_valid_from   as insert_date,
    coalesce(dbt_valid_to, dbt_valid_from) as update_date
from {{ ref('snap_walmart_fact') }} f
left join {{ ref('walmart_store_dim') }} as s
    on f.store_id = s.store_id
    and f.dept_id = s.dept_id