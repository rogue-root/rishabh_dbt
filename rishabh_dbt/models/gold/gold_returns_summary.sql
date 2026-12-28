select
    r.date_sk,
    dates.calendar_date as return_date,
    r.store_sk,
    stores.store_code,
    stores.store_name,
    r.product_sk,
    products.product_code,
    products.product_name,
    r.return_reason,
    count(distinct r.sales_id) as return_count,
    sum(r.returned_qty) as returned_quantity,
    sum(r.refund_amount) as refund_amount
from {{ ref('gold_fact_returns') }} as r
left join {{ ref('gold_dim_date') }} as dates
    on r.date_sk = dates.date_sk
left join {{ ref('gold_dim_store') }} as stores
    on r.store_sk = stores.store_sk
left join {{ ref('gold_dim_product') }} as products
    on r.product_sk = products.product_sk
group by
    r.date_sk,
    dates.calendar_date,
    r.store_sk,
    stores.store_code,
    stores.store_name,
    r.product_sk,
    products.product_code,
    products.product_name,
    r.return_reason
