{% snapshot snap_walmart_fact %}

{{
    config(
        target_database = 'WALMART_DB',
        target_schema   = 'GOLD',
        unique_key      = "store_id || '-' || dept_id || '-' || to_char(store_date, 'YYYYMMDD')",
        strategy        = 'check',
        check_cols      = [
            'store_weekly_sales', 'store_temperature', 'fuel_price',
            'unemployment', 'cpi',
            'markdown1', 'markdown2', 'markdown3', 'markdown4', 'markdown5'
        ]
    )
}}

select * from {{ ref('int_walmart__sales_enriched') }}

{% endsnapshot %}