-- Standardize product attributes for downstream product analytics.

WITH source AS (

    SELECT *
    FROM {{ source('olist', 'products') }}

),

renamed AS (

    -- Correct column names and standardize product attributes.
    SELECT
        product_id,
        NULLIF(TRIM(product_category_name), '') AS product_category,
        product_name_lenght AS product_name_length,
        product_description_lenght AS product_description_length,
        product_photos_qty AS product_photo_count,
        product_weight_g AS weight_g,
        product_length_cm AS length_cm,
        product_height_cm AS height_cm,
        product_width_cm AS width_cm
    FROM source

)

-- Preserve the original product-level grain.
SELECT *
FROM renamed