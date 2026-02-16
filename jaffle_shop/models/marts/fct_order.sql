{{
    config(materialized='view')
}}

with payments as (

select 
    *
from {{ ref("stg_stripe_payments") }}
),

orders as (
    select
        *
from {{ref("stg_jaffle_shop_orders") }}
)

select
order_id,
customer_id,
payment_amount,
total_amount
from payments
left join orders using (order_id)