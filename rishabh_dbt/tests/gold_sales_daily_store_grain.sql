select
    date_sk,
    store_sk
from {{ ref('gold_sales_daily_store') }}
group by
    date_sk,
    store_sk
having count(*) > 1
