select
    *
from {{ref('stg_jaffle_shop_orders')}}
where order_date >= CURRENT_DATE