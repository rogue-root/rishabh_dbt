select
    store_sk,
    nullif(trim(store_code), '') as store_code,
    nullif(trim(store_name), '') as store_name,
    nullif(trim(city), '') as city,
    nullif(trim(state_province), '') as state_province,
    nullif(trim(region), '') as region,
    nullif(trim(country), '') as country,
    open_date,
    sq_ft
from {{ ref('bronze_store') }}
