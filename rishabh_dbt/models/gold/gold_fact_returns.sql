select
    r.sales_id,
    sales.customer_sk,
    r.date_sk,
    r.store_sk,
    r.product_sk,
    r.returned_qty,
    r.return_reason,
    r.refund_amount
from {{ ref('silver_returns') }} as r
left join {{ ref('silver_sales') }} as sales
    on r.sales_id = sales.sales_id
