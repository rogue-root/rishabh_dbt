select
    date_sk,
    date as calendar_date,
    day,
    month,
    nullif(trim(month_name), '') as month_name,
    quarter,
    year,
    day_of_week,
    nullif(trim(day_name), '') as day_name,
    is_weekend,
    is_month_end,
    is_month_start,
    is_quarter_end,
    is_quarter_start
from {{ ref('bronze_date') }}
