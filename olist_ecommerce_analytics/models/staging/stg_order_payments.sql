-- Standardize payment records and monetary values.

WITH source AS (

    SELECT *
    FROM {{ source('olist', 'order_payments') }}

),

renamed AS (

    -- Normalize payment methods and standardize payment fields.
    SELECT
        order_id,
        payment_sequential AS payment_sequence,
        LOWER(TRIM(payment_type)) AS payment_type,
        payment_installments,
        CAST(payment_value AS NUMBER(18, 2)) AS payment_amount
    FROM source

)

-- Return standardized records at the payment transaction grain.
SELECT *
FROM renamed