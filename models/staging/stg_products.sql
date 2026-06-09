with source as (
    select * from {{ source('raw', 'raw_products') }}
),

renamed as (
    select
        product_id::varchar      as product_id,
        product_name::varchar    as product_name,
        category::varchar        as category,
        unit_cost::numeric(10,2) as unit_cost,
        unit_price::numeric(10,2) as unit_price,

        -- profit margin
        round(
            ((unit_price - unit_cost) / nullif(unit_price, 0) * 100)::numeric,
            2
        ) as margin_pct

    from source
    where product_id is not null
)

select * from renamed