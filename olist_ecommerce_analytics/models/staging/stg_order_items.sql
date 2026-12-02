-- Standardize order item records and monetary fields.

WITH source AS (

    SELECT *
    FROM {{ source('olist', 'order_items') }}

),

renamed AS (

    -- Normalize identifiers, timestamps, prices, and freight costs.
    SELECT
        order_id,
        order_item_id,
        product_id,
        seller_id,
        shipping_limit_date AS shipping_deadline_at,
        CAST(price AS NUMBER(18, 2)) AS item_price,
        CAST(freight_value AS NUMBER(18, 2)) AS freight_cost
    FROM source

)

-- Return standardized records at the order-item grain.
SELECT *
FROM renamed