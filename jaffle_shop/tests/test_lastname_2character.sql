select
    *
from {{ref('stg_jaffle_customers')}}
where LENGTH(last_name) > 2 