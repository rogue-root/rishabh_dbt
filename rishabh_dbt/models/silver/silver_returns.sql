select
    sales_id,
    date_sk,
    store_sk,
    product_sk,
    returned_qty,
    nullif(trim(return_reason), '') as return_reason,
    refund_amount
from {{ ref('bronze_returns') }}
