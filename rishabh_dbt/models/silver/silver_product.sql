select
    product_sk,
    nullif(trim(product_code), '') as product_code,
    nullif(trim(product_name), '') as product_name,
    nullif(trim(department), '') as department,
    nullif(trim(category), '') as category,
    supplier_sk,
    list_price,
    nullif(trim(uom), '') as uom
from {{ ref('bronze_product') }}
