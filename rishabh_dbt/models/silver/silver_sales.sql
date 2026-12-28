select
    sales_id,
    date_sk,
    store_sk,
    product_sk,
    customer_sk,
    promotion_sk,
    quantity,
    unit_price,
    gross_amount,
    discount_amount,
    net_amount,
    nullif(trim(payment_method), '') as payment_method
from {{ ref('bronze_sales') }}
