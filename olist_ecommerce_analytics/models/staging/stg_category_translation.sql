-- Clean and standardize product category translations.

WITH source AS (

    SELECT *
    FROM {{ source('olist', 'category_translation') }}

),

renamed AS (

    -- Rename generic columns and remove the imported CSV header.
    SELECT
        LOWER(TRIM(C1)) AS product_category,
        LOWER(TRIM(C2)) AS product_category_english
    FROM source
    WHERE LOWER(TRIM(C1)) <> 'product_category_name'

)

-- Return cleaned product category mappings.
SELECT *
FROM renamed