
-- Build an order-level fact table for business analytics.
-- Preserve all orders, including those without payment or item records.

WITH orders AS (
    SELECT *
    FROM {{ ref('stg_orders') }}
),

items AS (
    SELECT *
    FROM {{ ref('int_order_items') }}
),

payments AS (
    SELECT *
    FROM {{ ref('int_order_payments') }}
)

SELECT
    o.order_id,
    o.customer_id,
    o.order_status,
    o.purchased_at,
    o.approved_at,
    o.shipped_at,
    o.delivered_at,
    o.estimated_delivery_at,

    COALESCE(i.item_count, 0) AS item_count,
    COALESCE(i.distinct_product_count, 0) AS distinct_product_count,
    COALESCE(i.product_revenue, 0) AS product_revenue,
    COALESCE(i.shipping_amount, 0) AS shipping_amount,
    COALESCE(i.total_order_value, 0) AS total_order_value,

    COALESCE(p.payment_count, 0) AS payment_count,
    COALESCE(p.total_payment_amount, 0) AS total_payment_amount,

    DATEDIFF(
        'day',
        o.purchased_at,
        o.delivered_at
    ) AS delivery_days,

    CASE
        WHEN o.delivered_at IS NOT NULL
         AND o.estimated_delivery_at IS NOT NULL
         AND o.delivered_at > o.estimated_delivery_at
        THEN 1
        ELSE 0
    END AS is_late_delivery

FROM orders o
LEFT JOIN items i
    ON o.order_id = i.order_id
LEFT JOIN payments p
    ON o.order_id = p.order_id
