-- Report 10: Top 15 departments sold in at least 5,900 store-weeks (current records only)
select
    dept_id,
    count(*)                 as record_count,
    sum(store_weekly_sales)  as total_sales,
    avg(store_weekly_sales)  as avg_weekly_sales
from walmart_fact_table
where vrsn_end_date is null
group by dept_id
having count(*) >= 5900
order by avg_weekly_sales desc
limit 15