
-- Calculate monthly sales KPIs and month-over-month growth.
-- Compare each month against the immediately preceding month.

WITH orders AS (
    SELECT *
    FROM {{ ref('fct_orders') }}
    WHERE order_status NOT IN ('canceled', 'unavailable')
      AND purchased_at IS NOT NULL
),

monthly AS (
    SELECT
        DATE_TRUNC('month', purchased_at)::DATE AS order_month,
        COUNT(*) AS order_count,
        SUM(product_revenue) AS product_gmv,
        SUM(shipping_amount) AS shipping_revenue,
        SUM(total_order_value) AS total_order_value,
        SUM(total_payment_amount) AS total_payments
    FROM orders
    GROUP BY 1
),

with_previous AS (
    SELECT
        *,
        LAG(product_gmv) OVER (
            ORDER BY order_month
        ) AS previous_month_gmv,
        LAG(order_month) OVER (
            ORDER BY order_month
        ) AS previous_month_date
    FROM monthly
)

SELECT
    order_month,
    order_count,
    ROUND(product_gmv, 2) AS product_gmv,
    ROUND(shipping_revenue, 2) AS shipping_revenue,
    ROUND(total_order_value, 2) AS total_order_value,
    ROUND(total_payments, 2) AS total_payments,

    ROUND(
        product_gmv / NULLIF(order_count, 0),
        2
    ) AS avg_order_value,

    ROUND(previous_month_gmv, 2) AS previous_month_gmv,

    CASE
        WHEN DATEDIFF('month', previous_month_date, order_month) = 1
        THEN ROUND(
            (product_gmv - previous_month_gmv)
            / NULLIF(previous_month_gmv, 0) * 100,
            2
        )
        ELSE NULL
    END AS gmv_mom_growth_pct

FROM with_previous
ORDER BY order_month
