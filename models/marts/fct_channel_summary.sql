select
    order_channel,
    count(*) as order_count,
    sum(order_total) as revenue
from {{ ref('stg_orders') }}
where order_ts >= '{{ var("start_date") }}'
group by order_channel
