
/*
Project: Bank Marketing Analysis
Section: Campaign Performance
Business Question 01:
What proportion of the contacted customers subscribed?

Objective:
Calculate the overall subscription rate among
customers included in the bank marketing dataset.
*/

-- 01. Overall Campaign Subscription Rate

SELECT
    COUNT(*) AS total_customers,

    SUM(
        CASE
            WHEN y = 'yes' THEN 1
            ELSE 0
        END
    ) AS subscribed_customers,

    SUM(
        CASE
            WHEN y = 'no' THEN 1
            ELSE 0
        END
    ) AS not_subscribed_customers,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN y = 'yes' THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS subscription_rate_pct

FROM bank_marketing;
