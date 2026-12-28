select
    date_sk,
    store_sk,
    product_sk,
    return_reason
from {{ ref('gold_returns_summary') }}
group by
    date_sk,
    store_sk,
    product_sk,
    return_reason
having count(*) > 1
