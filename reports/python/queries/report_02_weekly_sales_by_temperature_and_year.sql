-- Report 2: Weekly sales by temperature band and year (current records only)
with banded as (
    select
        case
            when f.store_temperature >= -5 and f.store_temperature < 20  then 1
            when f.store_temperature >= 20 and f.store_temperature < 40  then 2
            when f.store_temperature >= 40 and f.store_temperature < 60  then 3
            when f.store_temperature >= 60 and f.store_temperature < 80  then 4
            when f.store_temperature >= 80 and f.store_temperature < 105 then 5
            else 99
        end                      as band_no,
        year(d.store_date)       as sale_year,
        f.store_weekly_sales
    from walmart_fact_table f
    join walmart_date_dim d
        on f.date_id = d.date_id
    where f.vrsn_end_date is null
)

select
    case band_no
        when 1 then '-5F to 20F'
        when 2 then '20F to 40F'
        when 3 then '40F to 60F'
        when 4 then '60F to 80F'
        when 5 then '80F and above'
        else 'Unknown'
    end                           as temp_band,
    band_no,
    sale_year,
    count(*)                      as record_count,
    sum(store_weekly_sales)       as total_sales,
    avg(store_weekly_sales)       as avg_weekly_sales
from banded
group by band_no, sale_year
order by band_no, sale_year