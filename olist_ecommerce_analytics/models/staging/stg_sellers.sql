-- Standardize seller identifiers and geographic information.

WITH source AS (

    SELECT *
    FROM {{ source('olist', 'sellers') }}

),

renamed AS (

    -- Normalize seller location fields and preserve leading zeros in postal codes.
    SELECT
        seller_id,
        LPAD(TO_VARCHAR(seller_zip_code_prefix), 5, '0')
            AS zip_code_prefix,
        LOWER(TRIM(seller_city)) AS seller_city,
        UPPER(TRIM(seller_state)) AS seller_state
    FROM source

)

-- Preserve the original seller-level grain.
SELECT *
FROM renamed