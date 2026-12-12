{{
    config(
        materialized = 'incremental',
        incremental_strategy = 'merge',
        unique_key = 'order_id'
    )
}}

{% if is_incremental() %}
 select order_id,customer_id,amount,status,updated_at, current_timestamp as  load_time from {{ ref('sraw_orders_day1') }}
 where updated_at > (select max(updated_at) from {{ this }})

{% else %}
 select order_id,customer_id,amount,status,updated_at, current_timestamp as  load_time from {{ ref('sraw_orders_day1') }}
{% endif %}