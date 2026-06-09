-- Date spine: generates one row per day
with date_spine as (
    select generate_series(
        '2024-01-01'::date,
        '2024-12-31'::date,
        '1 day'::interval
    )::date as date_day
)

select
    to_char(date_day, 'YYYYMMDD')::integer as date_key,
    date_day,
    extract(year  from date_day)::integer  as year,
    extract(month from date_day)::integer  as month,
    extract(day   from date_day)::integer  as day,
    to_char(date_day, 'Month')             as month_name,
    to_char(date_day, 'Day')               as day_name,
    extract(quarter from date_day)::integer as quarter,
    case when extract(dow from date_day) in (0,6)
         then true else false end           as is_weekend
from date_spine