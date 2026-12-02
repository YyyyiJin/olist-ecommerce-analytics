
-- Build a customer dimension table.
-- Preserve customer attributes for geographic analysis.

WITH customers AS (
    SELECT *
    FROM {{ ref('stg_customers') }}
)

SELECT *
FROM customers
