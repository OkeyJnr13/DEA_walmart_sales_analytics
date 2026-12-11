{{
    config(
        materialized = 'incremental',
        unique_key = ['store_id', 'dept_id'],
        incremental_strategy = 'merge',
        merge_update_columns = ['store_type', 'store_size', 'update_date']
    )
}}

with store_dept as (
    -- one row per store and deptartment combination;
    select
        store_id,
        dept_id,
    from {{ ref('stg_walmart__department') }}
    group by store_id, dept_id
),

final as (
    select
        sd.store_id,
        sd.dept_id,
        stores.store_type::varchar(1)               as store_type,
        stores.store_size,
        current_timestamp()                         as insert_date,
        current_timestamp()                         as update_date
    from store_dept as sd
    join {{ ref('stg_walmart__stores') }} as stores
        on sd.store_id = stores.store_id
        -- and sd.dept_id = stores.dept_id
)

select s.*
from final s
{% if is_incremental() %}
left join {{ this }} t
    on s.store_id = t.store_id 
    and s.dept_id = t.dept_id
where t.store_id is null
    or t.store_type is distinct from s.store_type
    or t.store_size is distinct from s.store_size
    
-- where s.store_id is null 
--     or t.dept_id is null              -- new store or new depatment
--     or t.store_type <> s.store_type
    -- or t.is_holiday <> s.is_holiday   -- changed date
{% endif %}