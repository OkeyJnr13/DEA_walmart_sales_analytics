select
    store_id,
    dept_id,
    date_id,
    count_if(vrsn_end_date is null) as current_rows
from {{ ref('walmart_fact_table') }}
group by store_id, dept_id, date_id
having count_if(vrsn_end_date is null) <> 1