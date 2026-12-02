
-- Analyze delivery performance by customer state.
-- Calculate delivery time and late delivery rate for completed deliveries.

WITH orders AS (
    SELECT *
    FROM {{ ref('fct_orders') }}
),

customers AS (
    SELECT *
    FROM {{ ref('dim_customers') }}
),

delivered_orders AS (
    SELECT
        o.order_id,
        o.delivery_days,
        o.is_late_delivery,
        c.customer_state
    FROM orders o
    LEFT JOIN customers c
        ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
      AND o.delivered_at IS NOT NULL
      AND o.estimated_delivery_at IS NOT NULL
      AND o.purchased_at IS NOT NULL
)

SELECT
    customer_state,
    COUNT(*) AS delivered_orders,
    ROUND(AVG(delivery_days), 2) AS avg_delivery_days,
    SUM(is_late_delivery) AS late_orders,
    ROUND(
        100.0 * SUM(is_late_delivery) / NULLIF(COUNT(*), 0),
        2
    ) AS late_delivery_rate_pct
FROM delivered_orders
GROUP BY customer_state
