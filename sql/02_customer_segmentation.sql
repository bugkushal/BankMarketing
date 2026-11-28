-- ============================================================
-- Project: Bank Marketing Analysis
-- Business Question 2:
-- Which customer segments have higher subscription rates?
-- ============================================================

USE bank_marketing;


-- ------------------------------------------------------------
-- 2.1 Subscription Rate by Job
-- ------------------------------------------------------------

SELECT
    job,
    COUNT(*) AS total_customers,
    SUM(y = 'yes') AS subscribed_customers,
    ROUND(
        SUM(y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS subscription_rate_pct
FROM marketing_campaign
GROUP BY job
ORDER BY subscription_rate_pct DESC;


-- ------------------------------------------------------------
-- 2.2 Subscription Rate by Marital Status
-- ------------------------------------------------------------

SELECT
    marital,
    COUNT(*) AS total_customers,
    SUM(y = 'yes') AS subscribed_customers,
    ROUND(
        SUM(y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS subscription_rate_pct
FROM marketing_campaign
GROUP BY marital
ORDER BY subscription_rate_pct DESC;


-- ------------------------------------------------------------
-- 2.3 Subscription Rate by Education
-- ------------------------------------------------------------

SELECT
    education,
    COUNT(*) AS total_customers,
    SUM(y = 'yes') AS subscribed_customers,
    ROUND(
        SUM(y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS subscription_rate_pct
FROM marketing_campaign
GROUP BY education
ORDER BY subscription_rate_pct DESC;


-- ------------------------------------------------------------
-- 2.4 Subscription Rate by Housing Loan Status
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
-- 2.5 Subscription Rate by Personal Loan Status
-- ------------------------------------------------------------

SELECT
    loan,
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
-- 2.6 Subscription Rate by Age Group
-- ------------------------------------------------------------

SELECT
    CASE
        WHEN age < 30 THEN 'Below 30'
        WHEN age BETWEEN 30 AND 39 THEN '30-39'
        WHEN age BETWEEN 40 AND 49 THEN '40-49'
        WHEN age BETWEEN 50 AND 59 THEN '50-59'
        ELSE '60 and above'
    END AS age_group,

    COUNT(*) AS total_customers,
    SUM(y = 'yes') AS subscribed_customers,

    ROUND(
        SUM(y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS subscription_rate_pct

FROM marketing_campaign
GROUP BY age_group
ORDER BY subscription_rate_pct DESC;


-- ------------------------------------------------------------
-- 2.7 Overall Comparison of Customer Segments
-- ------------------------------------------------------------
-- Combines all segmentation dimensions into one result.
-- Allows comparison of subscription rates across segments.
-- ------------------------------------------------------------

SELECT
    'Job' AS segment_type,
    job AS segment,
    COUNT(*) AS total_customers,
    SUM(y = 'yes') AS subscribed_customers,
    ROUND(
        SUM(y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS subscription_rate_pct
FROM marketing_campaign
GROUP BY job

UNION ALL

SELECT
    'Marital Status' AS segment_type,
    marital AS segment,
    COUNT(*) AS total_customers,
    SUM(y = 'yes') AS subscribed_customers,
    ROUND(
        SUM(y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS subscription_rate_pct
FROM marketing_campaign
GROUP BY marital

UNION ALL

SELECT
    'Education' AS segment_type,
    education AS segment,
    COUNT(*) AS total_customers,
    SUM(y = 'yes') AS subscribed_customers,
    ROUND(
        SUM(y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS subscription_rate_pct
FROM marketing_campaign
GROUP BY education

UNION ALL

SELECT
    'Housing Loan' AS segment_type,
    housing AS segment,
    COUNT(*) AS total_customers,
    SUM(y = 'yes') AS subscribed_customers,
    ROUND(
        SUM(y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS subscription_rate_pct
FROM marketing_campaign
GROUP BY housing

UNION ALL

SELECT
    'Personal Loan' AS segment_type,
    loan AS segment,
    COUNT(*) AS total_customers,
    SUM(y = 'yes') AS subscribed_customers,
    ROUND(
        SUM(y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS subscription_rate_pct
FROM marketing_campaign
GROUP BY loan

UNION ALL

SELECT
    'Age Group' AS segment_type,

    CASE
        WHEN age < 30 THEN 'Below 30'
        WHEN age BETWEEN 30 AND 39 THEN '30-39'
        WHEN age BETWEEN 40 AND 49 THEN '40-49'
        WHEN age BETWEEN 50 AND 59 THEN '50-59'
        ELSE '60 and above'
    END AS segment,

    COUNT(*) AS total_customers,
    SUM(y = 'yes') AS subscribed_customers,

    ROUND(
        SUM(y = 'yes') * 100.0 / COUNT(*),
        2
    ) AS subscription_rate_pct

FROM marketing_campaign
GROUP BY segment

ORDER BY
    segment_type,
    subscription_rate_pct DESC;
