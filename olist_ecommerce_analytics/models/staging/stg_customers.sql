-- Standardize customer identifiers and geographic information.

WITH source AS (

    SELECT *
    FROM {{ source('olist', 'customers') }}

),

renamed AS (

    -- Normalize customer location fields and preserve customer identifiers.
    SELECT
        customer_id,
        customer_unique_id,
        LPAD(TO_VARCHAR(customer_zip_code_prefix), 5, '0')
            AS zip_code_prefix,
        LOWER(TRIM(customer_city)) AS customer_city,
        UPPER(TRIM(customer_state)) AS customer_state
    FROM source

)

-- Return standardized customer records.
SELECT *
FROM renamed