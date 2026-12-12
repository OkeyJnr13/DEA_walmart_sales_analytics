{{
    config(
        materialized = 'incremental',
        unique_key = 'date_id',
        incremental_strategy = 'merge',
        merge_update_columns = ['store_date', 'is_holiday', 'update_date']
    )
}}

with source_dates as (
    -- one row per date; boolor_agg guards against conflicting flags across stores
    select
        store_date,
        boolor_agg(is_holiday) as is_holiday
    from {{ ref('stg_walmart__fact') }}
    group by store_date
),

final as (
    select
        to_number(to_char(store_date, 'YYYYMMDD'))  as date_id,     -- 2010-02-05 -> 20100205
        store_date,
        iff(is_holiday, 'Y', 'N')::varchar(1)       as is_holiday,
        current_timestamp()                         as insert_date,
        current_timestamp()                         as update_date
    from source_dates
)

select s.*
from final s
{% if is_incremental() %}
left join {{ this }} t
    on s.date_id = t.date_id
where t.date_id is null              -- new date
   or t.is_holiday <> s.is_holiday   -- changed date
{% endif %}