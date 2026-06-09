with orders as (
    select * from {{ ref('stg_orders') }}
),

customers as (
    select customer_id, customer_sk
    from {{ ref('dim_customers') }}
),

products as (
    select product_id, product_sk
    from {{ ref('dim_products') }}
),

dates as (
    select date_day, date_key
    from {{ ref('dim_date') }}
),

final as (
    select
        -- surrogate key for the fact table
        {{ dbt_utils.generate_surrogate_key(['o.order_id']) }} as order_sk,

        -- foreign keys to dimensions
        c.customer_sk,
        p.product_sk,
        d.date_key,

        -- degenerate dimensions (kept on fact)
        o.order_id,
        o.status,

        -- measures
        o.quantity,
        o.unit_price,
        o.gross_revenue,

        -- window functions for analytics
        sum(o.gross_revenue) over (
            partition by o.customer_id
            order by o.order_date
            rows between unbounded preceding and current row
        ) as customer_cumulative_revenue,

        row_number() over (
            partition by o.customer_id
            order by o.order_date
        ) as customer_order_number,

        lag(o.gross_revenue) over (
            partition by o.customer_id
            order by o.order_date
        ) as prev_order_revenue

    from orders o
    left join customers c using (customer_id)
    left join products  p using (product_id)
    left join dates     d on o.order_date = d.date_day
)

select * from final