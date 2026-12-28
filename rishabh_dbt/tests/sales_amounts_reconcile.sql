select sales_id
from {{ ref('silver_sales') }}
where abs(gross_amount - (quantity * unit_price)) > 0.01
   or abs(net_amount - (gross_amount - discount_amount)) > 0.01
