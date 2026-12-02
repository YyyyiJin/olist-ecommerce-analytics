
-- Aggregate order items to one row per order.
-- Calculate product revenue, shipping costs, and item counts.

WITH items AS (
    SELECT *
    FROM {{ ref('stg_order_items') }}
)

SELECT
    order_id,
    COUNT(*) AS item_count,
    COUNT(DISTINCT product_id) AS distinct_product_count,
    SUM(item_price) AS product_revenue,
    SUM(freight_cost) AS shipping_amount,
    SUM(item_price + freight_cost) AS total_order_value
FROM items
GROUP BY order_id
