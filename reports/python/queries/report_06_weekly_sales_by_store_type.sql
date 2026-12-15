-- Report 6: Weekly sales by store type (current records only)
select
    d.store_type,
    count(distinct f.store_id)     as store_count,
    sum(f.store_weekly_sales)      as total_sales,
    avg(f.store_weekly_sales)      as avg_weekly_sales
from walmart_fact_table f
join walmart_store_dim d
    on  f.store_id = d.store_id
    and f.dept_id  = d.dept_id
where f.vrsn_end_date is null
group by d.store_type
order by d.store_type