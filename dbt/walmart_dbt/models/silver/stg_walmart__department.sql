with source as (
    select * from {{ source('bronze', 'department') }}
),

renamed as (
    select
        store::int                  as store_id,
        dept::int                   as dept_id,
        date::date                  as store_date,
        weekly_sales::number(12,2)  as store_weekly_sales,
        isholiday::boolean          as is_holiday,
        _loaded_at
    from source
)

select * from renamed