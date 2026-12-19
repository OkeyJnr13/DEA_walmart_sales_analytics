-- Report 9: Weekly sales by CPI (one row per store-week first)
with banded as (
    select
        store_id,
        case
            when cpi >= 120 and cpi < 140 then 1
            when cpi >= 140 and cpi < 160 then 2
            when cpi >= 160 and cpi < 180 then 3
            when cpi >= 180 and cpi < 200 then 4
            when cpi >= 200 and cpi < 220 then 5
            when cpi >= 220 then 6
        end                      as cpi_band_no,
        cpi,
        store_weekly_sales
    from walmart_fact_table
    where vrsn_end_date is null
)

select
    case cpi_band_no
        when 1 then '120 to 140'
        when 2 then '140 to 160'
        when 3 then '160 to 180'
        when 4 then '180 to 200'
        when 5 then '200 to 220'
        when 6 then '220 and above'
        else 'Unknown'
    end                             as cpi_band_range,
    count(distinct store_id)        as store_count,
    count(*)                        as record_count,
    sum(store_weekly_sales)         as total_sales,
    avg(store_weekly_sales)         as avg_weekly_sales
from banded
group by cpi_band_no, cpi_band_range
order by cpi_band_no