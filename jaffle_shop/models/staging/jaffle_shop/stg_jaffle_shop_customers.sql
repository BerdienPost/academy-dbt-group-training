{{ config(
  materialized='ephemeral'
) 

}}

with source as (
        select * from {{ source('jaffle_shop', 'customers') }}
  ),
  renamed as (
      select
        id as customer_id,
        first_name,
        last_name,
        {{ generate_hash_key(column_name1='first_name', column_name2='last_name') }} as name_sk
      from source
  )
  select * from renamed
    