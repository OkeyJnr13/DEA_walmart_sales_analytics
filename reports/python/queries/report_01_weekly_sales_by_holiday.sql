-- Report 1: Weekly sales by holiday vs non-holiday (current records only)
select
    d.is_holiday,
    count(distinct d.date_id)      as week_count,
    sum(f.store_weekly_sales)      as total_sales,
    avg(f.store_weekly_sales)      as avg_weekly_sales
from walmart_fact_table f
join walmart_date_dim d
    on f.date_id = d.date_id
where f.vrsn_end_date is null
group by d.is_holiday
order by d.is_holiday
