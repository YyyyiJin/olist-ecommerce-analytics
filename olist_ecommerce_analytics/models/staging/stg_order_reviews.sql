-- Standardize customer review records for satisfaction analysis.

WITH source AS (

    SELECT *
    FROM {{ source('olist', 'order_reviews') }}

),

renamed AS (

    -- Standardize review scores, comments, and timestamps.
    SELECT
        review_id,
        order_id,
        CAST(review_score AS INTEGER) AS review_score,
        NULLIF(TRIM(review_comment_title), '') AS review_title,
        NULLIF(TRIM(review_comment_message), '') AS review_comment,
        review_creation_date AS review_created_at,
        review_answer_timestamp AS review_answered_at
    FROM source

)

-- Preserve all review records for downstream analytics.
SELECT *
FROM renamed