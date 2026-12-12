

select cast(updated_at as date) as order_date,status,sum(amount) as total_amt,count(distinct order_id) as number_of_orders, 
current_timestamp as load_time
from {{ ref('sorders_amazon') }} 
group by cast(updated_at as date),status
