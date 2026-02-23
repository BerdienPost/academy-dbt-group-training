{{ config(
  materialized='table'
) 

}}
with source as (
        select * from {{ source('stripe', 'payments') }}
  ),
  renamed as (
      select
          id as payment_id,
          orderid as order_id,
          paymentmethod as payment_method,
          {{ amount_to_euros(column_name='amount') }} as payment_amount, 
          status
      from source
  )
  select * from renamed