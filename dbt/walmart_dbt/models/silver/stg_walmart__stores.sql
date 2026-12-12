with source as (
    select * from {{ source('bronze', 'stores') }}
),

renamed as (
    select
        store::int                      as store_id,
        upper(trim(type))::varchar(1)   as store_type,
        size::int                       as store_size,
        _loaded_at
    from source
)

select * from renamed