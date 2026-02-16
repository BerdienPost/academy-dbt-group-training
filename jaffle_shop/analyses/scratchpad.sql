/*
dbt run-operation generate_source --args '{"schema_name": "data_warehousing", "generate_columns": true}'

dbt run-operation generate_model_yaml --args '{"model_names": ["dim_customers"]}'
*/


select
        order_id,
        sum(amount) as total_payments
    from {{ref('stg_stripe_payments')}} p 
    WHERE status != 'fail'
    group by order_id
