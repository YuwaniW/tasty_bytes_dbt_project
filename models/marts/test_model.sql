{% set include_tax = true %}

select
    order_channel,
    count(*) as order_count,
    sum(order_total) as revenue
    {% if include_tax %}
        , sum(order_tax_amount) as tax
    {% endif %}
from {{ ref('stg_orders') }}
group by order_channel
