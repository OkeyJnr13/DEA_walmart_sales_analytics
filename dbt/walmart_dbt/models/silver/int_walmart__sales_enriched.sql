select
    d.store_id,
    d.dept_id,
    d.store_date,
    d.store_weekly_sales,
    f.store_temperature,
    f.fuel_price,
    f.unemployment,
    f.cpi,
    f.markdown1, f.markdown2, f.markdown3, f.markdown4, f.markdown5
from {{ ref('stg_walmart__department') }} d
left join {{ ref('stg_walmart__fact') }} f
    on  d.store_id   = f.store_id
    and d.store_date = f.store_date