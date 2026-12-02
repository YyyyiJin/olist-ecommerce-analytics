-- Standardize raw order records for downstream analytics.

WITH source AS (

    SELECT *
    FROM {{ source('olist', 'orders') }}

),

renamed AS (

    -- Normalize order statuses and standardize timestamp names.
    SELECT
        order_id,
        customer_id,
        LOWER(TRIM(order_status)) AS order_status,
        order_purchase_timestamp AS purchased_at,
        order_approved_at AS approved_at,
        order_delivered_carrier_date AS shipped_at,
        order_delivered_customer_date AS delivered_at,
        order_estimated_delivery_date AS estimated_delivery_at
    FROM source

)

-- Return standardized records while preserving the order-level grain.
SELECT *
FROM renamed