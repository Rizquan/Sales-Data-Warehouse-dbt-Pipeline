with source as (
    select * from {{ source('raw', 'raw_orders') }}
),

renamed as (
    select
        order_id::varchar        as order_id,
        customer_id::varchar     as customer_id,
        product_id::varchar      as product_id,
        order_date::date         as order_date,
        quantity::integer        as quantity,
        unit_price::numeric(10,2) as unit_price,
        status::varchar          as status,

        -- derived column
        (quantity * unit_price)::numeric(10,2) as gross_revenue

    from source
    where order_id is not null
)

select * from renamed