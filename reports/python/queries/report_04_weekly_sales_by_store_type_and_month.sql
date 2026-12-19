-- Report 4: Weekly sales by store type and month (current records only)
select
    s.store_type,
    month(d.store_date)      as month_of_year,
    monthname(d.store_date)  as month_name,
    count(*)                 as record_count,
    sum(f.store_weekly_sales) as total_sales,
    avg(f.store_weekly_sales) as avg_weekly_sales
from walmart_fact_table f
join walmart_store_dim s
    on  f.store_id = s.store_id
    and f.dept_id  = s.dept_id
join walmart_date_dim d
    on f.date_id = d.date_id
where f.vrsn_end_date is null
group by s.store_type, month(d.store_date), monthname(d.store_date)
order by month_of_year, s.store_type