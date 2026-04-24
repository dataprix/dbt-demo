-- Análisis: Resumen de ventas por mes y categoría de producto
select
    order_month,
    product_category,
    customer_segment,
    count(order_id) as num_orders,
    sum(quantity) as units_sold,
    round(sum(net_revenue), 2) as total_revenue,
    round(sum(gross_profit), 2) as total_profit,
    round(avg(margin_pct), 2) as avg_margin_pct,
    round(avg(avg_order_value), 2) as avg_order_size
from {{ ref('fct_orders') }}
where is_completed = true
group by 1, 2, 3
order by 1, 4 desc
