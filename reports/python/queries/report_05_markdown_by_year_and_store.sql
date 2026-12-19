-- Report 5: Markdown totals by year and store (one row per store-week first)
with store_week as (
    select
        store_id,
        date_id,
        max(markdown1) as markdown1,   -- store-week values repeated on every dept row
        max(markdown2) as markdown2,
        max(markdown3) as markdown3,
        max(markdown4) as markdown4,
        max(markdown5) as markdown5
    from walmart_fact_table
    where vrsn_end_date is null
    group by store_id, date_id
)

select
    sw.store_id,
    year(d.store_date)          as sale_year,
    count(sw.markdown1)         as weeks_with_markdown,   -- weeks that have markdown data
    sum(sw.markdown1)           as markdown1_total,
    sum(sw.markdown2)           as markdown2_total,
    sum(sw.markdown3)           as markdown3_total,
    sum(sw.markdown4)           as markdown4_total,
    sum(sw.markdown5)           as markdown5_total,
    sum(
        coalesce(sw.markdown1, 0) + coalesce(sw.markdown2, 0) +
        coalesce(sw.markdown3, 0) + coalesce(sw.markdown4, 0) +
        coalesce(sw.markdown5, 0)
    )                           as total_markdown,
    sum(
        coalesce(sw.markdown1, 0) + coalesce(sw.markdown2, 0) +
        coalesce(sw.markdown3, 0) + coalesce(sw.markdown4, 0) +
        coalesce(sw.markdown5, 0)
    ) / nullif(count(sw.markdown1), 0)   as avg_weekly_markdown
from store_week sw
join walmart_date_dim d
    on sw.date_id = d.date_id
group by sw.store_id, year(d.store_date)
order by sale_year, sw.store_id