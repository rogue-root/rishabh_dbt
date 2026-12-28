select
    sales.date_sk,
    dates.calendar_date as sales_date,
    sales.store_sk,
    stores.store_code,
    stores.store_name,
    stores.region,
    count(distinct sales.sales_id) as sales_count,
    sum(sales.quantity) as units_sold,
    sum(sales.gross_amount) as gross_sales,
    sum(sales.discount_amount) as discount_amount,
    sum(sales.net_amount) as net_sales
from {{ ref('gold_fact_sales') }} as sales
left join {{ ref('gold_dim_date') }} as dates
    on sales.date_sk = dates.date_sk
left join {{ ref('gold_dim_store') }} as stores
    on sales.store_sk = stores.store_sk
group by
    sales.date_sk,
    dates.calendar_date,
    sales.store_sk,
    stores.store_code,
    stores.store_name,
    stores.region
