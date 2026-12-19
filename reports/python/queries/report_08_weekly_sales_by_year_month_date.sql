-- Report 8: Total sales per week, with year and month (current records only)
select
    year(d.store_date)           as sale_year,
    month(d.store_date)          as month_of_year,
    monthname(d.store_date)      as month_name,
    d.store_date                 as week_date,
    sum(f.store_weekly_sales)    as total_sales
from walmart_fact_table f
join walmart_date_dim d
    on f.date_id = d.date_id
where f.vrsn_end_date is null
group by
    year(d.store_date),
    month(d.store_date),
    monthname(d.store_date),
    d.store_date
order by week_date