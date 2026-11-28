-- ============================================================
-- Project: Bank Marketing Analysis
-- Business Question 3:
-- How do financial and credit-related characteristics
-- relate to subscriptions?
-- ============================================================

USE bank_marketing;


-- ------------------------------------------------------------
-- 3.1 Subscription Rate by Credit Default Status
-- ------------------------------------------------------------

SELECT
    default_status,
    COUNT(*) AS total_customers,
    SUM(y = 'yes') AS subscribed_customers,
    ROUND(
        SUM(y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS subscription_rate_pct
FROM marketing_campaign
GROUP BY default_status
ORDER BY subscription_rate_pct DESC;


-- ------------------------------------------------------------
-- 3.2 Subscription Rate by Housing Loan Status
-- ------------------------------------------------------------

SELECT
    housing,
    COUNT(*) AS total_customers,
    SUM(y = 'yes') AS subscribed_customers,
    ROUND(
        SUM(y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS subscription_rate_pct
FROM marketing_campaign
GROUP BY housing
ORDER BY subscription_rate_pct DESC;


-- ------------------------------------------------------------
-- 3.3 Subscription Rate by Personal Loan Status
-- ------------------------------------------------------------

SELECT
    loan AS personal_loan,
    COUNT(*) AS total_customers,
    SUM(y = 'yes') AS subscribed_customers,
    ROUND(
        SUM(y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS subscription_rate_pct
FROM marketing_campaign
GROUP BY loan
ORDER BY subscription_rate_pct DESC;


-- ------------------------------------------------------------
-- 3.4 Subscription Rate by Balance Group
-- ------------------------------------------------------------

SELECT
    CASE
        WHEN balance < 0 THEN 'Negative Balance'
        WHEN balance = 0 THEN 'Zero Balance'
        WHEN balance BETWEEN 1 AND 999 THEN '1-999'
        WHEN balance BETWEEN 1000 AND 4999 THEN '1000-4999'
        WHEN balance BETWEEN 5000 AND 9999 THEN '5000-9999'
        ELSE '10000 and above'
    END AS balance_group,

    COUNT(*) AS total_customers,
    SUM(y = 'yes') AS subscribed_customers,

    ROUND(
        SUM(y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS subscription_rate_pct

FROM marketing_campaign
GROUP BY balance_group
ORDER BY subscription_rate_pct DESC;


-- ------------------------------------------------------------
-- 3.5 Consolidated Comparison of Financial and Credit
--     Characteristics
-- ------------------------------------------------------------

WITH segment_data AS (

    -- Credit Default
    SELECT
        'Credit Default' AS characteristic,
        default_status AS segment,
        COUNT(*) AS total_customers,
        SUM(y = 'yes') AS subscribed_customers
    FROM marketing_campaign
    GROUP BY default_status

    UNION ALL

    -- Housing Loan
    SELECT
        'Housing Loan' AS characteristic,
        housing AS segment,
        COUNT(*) AS total_customers,
        SUM(y = 'yes') AS subscribed_customers
    FROM marketing_campaign
    GROUP BY housing

    UNION ALL

    -- Personal Loan
    SELECT
        'Personal Loan' AS characteristic,
        loan AS segment,
        COUNT(*) AS total_customers,
        SUM(y = 'yes') AS subscribed_customers
    FROM marketing_campaign
    GROUP BY loan

    UNION ALL

    -- Balance Group
    SELECT
        'Balance Group' AS characteristic,

        CASE
            WHEN balance < 0 THEN 'Negative Balance'
            WHEN balance = 0 THEN 'Zero Balance'
            WHEN balance BETWEEN 1 AND 999 THEN '1-999'
            WHEN balance BETWEEN 1000 AND 4999 THEN '1000-4999'
            WHEN balance BETWEEN 5000 AND 9999 THEN '5000-9999'
            ELSE '10000 and above'
        END AS segment,

        COUNT(*) AS total_customers,
        SUM(y = 'yes') AS subscribed_customers

    FROM marketing_campaign
    GROUP BY segment
),

overall_rate AS (
    SELECT
        SUM(y = 'yes') * 100.0 / COUNT(*) AS overall_subscription_rate
    FROM marketing_campaign
)

SELECT
    sd.characteristic,
    sd.segment,
    sd.total_customers,
    sd.subscribed_customers,

    ROUND(
        sd.subscribed_customers * 100.0
        / sd.total_customers,
        2
    ) AS subscription_rate_pct,

    ROUND(
        (
            sd.subscribed_customers * 100.0
            / sd.total_customers
        ) - orate.overall_subscription_rate,
        2
    ) AS difference_from_overall_pp

FROM segment_data AS sd
CROSS JOIN overall_rate AS orate

ORDER BY
    sd.characteristic,
    subscription_rate_pct DESC;
