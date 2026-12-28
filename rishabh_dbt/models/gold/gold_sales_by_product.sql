select
    sales.product_sk,
    products.product_code,
    products.product_name,
    products.department,
    products.category,
    count(distinct sales.sales_id) as sales_count,
    sum(sales.quantity) as units_sold,
    sum(sales.gross_amount) as gross_sales,
    sum(sales.discount_amount) as discount_amount,
    sum(sales.net_amount) as net_sales
from {{ ref('gold_fact_sales') }} as sales
left join {{ ref('gold_dim_product') }} as products
    on sales.product_sk = products.product_sk
group by
    sales.product_sk,
    products.product_code,
    products.product_name,
    products.department,
    products.category
