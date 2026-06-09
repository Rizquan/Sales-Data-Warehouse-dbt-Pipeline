with source as (
    select * from {{ source('raw', 'raw_customers') }}
),

renamed as (
    select
        customer_id::varchar    as customer_id,
        first_name::varchar     as first_name,
        last_name::varchar      as last_name,
        email::varchar          as email,
        country::varchar        as country,
        signup_date::date       as signup_date,

        -- full name derived column
        first_name || ' ' || last_name as full_name

    from source
    where customer_id is not null
)

select * from renamed