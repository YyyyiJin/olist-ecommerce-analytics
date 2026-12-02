
-- Allow Snowflake to access the GitHub repository.

USE ROLE ACCOUNTADMIN;

CREATE OR REPLACE API INTEGRATION github_api_integration
    API_PROVIDER = git_https_api
    API_ALLOWED_PREFIXES = (
        'https://github.com/YyyyiJin/olist-ecommerce-analytics'
    )
    ENABLED = TRUE;




-- Fix the allowed GitHub repository URL.
ALTER API INTEGRATION github_api_integration
SET API_ALLOWED_PREFIXES = (
    'https://github.com/YyyyiJin/olist-ecommerce-analytics.git'
);


-- Connect Snowflake to the existing GitHub repository.

CREATE OR REPLACE GIT REPOSITORY ECOMMERCE_DB.PUBLIC.OLIST_GITHUB_REPO
    API_INTEGRATION = github_api_integration
    ORIGIN = 'https://github.com/YyyyiJin/olist-ecommerce-analytics.git';



-- Verify that Snowflake can read the GitHub main branch.

SHOW GIT BRANCHES IN ECOMMERCE_DB.PUBLIC.OLIST_GITHUB_REPO;

