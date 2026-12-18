-- Report 3: Weekly sales by store size band (current records only)
select
    case
        when d.store_size >= 30000  and d.store_size < 70000  then '30k - 70k'
        when d.store_size >= 70000  and d.store_size < 110000 then '70k - 110k'
        when d.store_size >= 110000 and d.store_size < 150000 then '110k - 150k'
        when d.store_size >= 150000 and d.store_size < 190000 then '150k - 190k'
        when d.store_size >= 190000 and d.store_size < 230000 then '190k - 230k'
        else 'Unknown'
    end                                as size_band,
    min(d.store_size)                  as sort_key,
    count(distinct f.store_id)         as store_count,
    sum(f.store_weekly_sales)          as total_sales,
    avg(f.store_weekly_sales)          as avg_weekly_sales
from walmart_fact_table f
join walmart_store_dim d
    on  f.store_id = d.store_id
    and f.dept_id  = d.dept_id
where f.vrsn_end_date is null
group by size_band
order by sort_key