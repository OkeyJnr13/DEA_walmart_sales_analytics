-- Report 7: Average fuel price by year (one row per store-week, current records only)
with store_week as (
    select
        store_id,
        date_id,
        max(fuel_price) as fuel_price   -- identical across departments in a store-week
    from walmart_fact_table
    where vrsn_end_date is null
    group by store_id, date_id
)

select
    year(d.store_date)      as sale_year,
    count(*)                as store_week_count,
    avg(sw.fuel_price)      as avg_fuel_price
from store_week sw
join walmart_date_dim d
    on sw.date_id = d.date_id
group by year(d.store_date)
order by sale_year