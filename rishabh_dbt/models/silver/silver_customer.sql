select
    customer_sk,
    nullif(trim(customer_code), '') as customer_code,
    nullif(trim(first_name), '') as first_name,
    nullif(trim(last_name), '') as last_name,
    nullif(trim(gender), '') as gender,
    lower(nullif(trim(email), '')) as email,
    nullif(trim(phone), '') as phone,
    nullif(trim(loyalty_tier), '') as loyalty_tier,
    signup_date
from {{ ref('bronze_customer') }}
