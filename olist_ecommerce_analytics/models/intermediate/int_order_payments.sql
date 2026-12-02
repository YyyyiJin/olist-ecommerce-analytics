
-- Aggregate payments to one row per order.
-- Prevent join fanout in downstream fact tables.

WITH payments AS (
    SELECT *
    FROM {{ ref('stg_order_payments') }}
)

SELECT
    order_id,
    COUNT(*) AS payment_count,
    SUM(payment_amount) AS total_payment_amount,
    MAX(payment_installments) AS max_installments
FROM payments
GROUP BY order_id
