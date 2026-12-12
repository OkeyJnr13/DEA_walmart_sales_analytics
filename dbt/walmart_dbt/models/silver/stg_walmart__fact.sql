with source as (
    select * from {{ source('bronze', 'fact') }}
),

renamed as (
    select
        store::int                  as store_id,
        date::date                  as store_date,
        temperature::number(6,2)    as store_temperature,
        fuel_price::number(6,3)     as fuel_price,
        markdown1::number(12,2)     as markdown1,
        markdown2::number(12,2)     as markdown2,
        markdown3::number(12,2)     as markdown3,
        markdown4::number(12,2)     as markdown4,
        markdown5::number(12,2)     as markdown5,
        cpi::number(14,7)           as cpi,
        unemployment::number(6,3)   as unemployment,
        isholiday::boolean          as is_holiday,
        _loaded_at
    from source
)

select * from renamed