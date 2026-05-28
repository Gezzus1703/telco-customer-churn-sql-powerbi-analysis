-- Checks for the main analysis table

SELECT *
FROM clean.telco_analysis
LIMIT 10;

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM clean.telco_analysis;

SELECT
    COUNT(*) AS missing_total_charges
FROM clean.telco_analysis
WHERE total_charges IS NULL;

SELECT
    churn,
    COUNT(*) AS customers,
    ROUND(COUNT(*)::numeric / SUM(COUNT(*)) OVER () * 100, 2) AS customer_share_percent
FROM clean.telco_analysis
GROUP BY churn
ORDER BY customers DESC;

SELECT
    tenure_group,
    COUNT(*) AS customers
FROM clean.telco_analysis
GROUP BY tenure_group
ORDER BY
    CASE tenure_group
        WHEN '0 months' THEN 0
        WHEN '1-12 months' THEN 1
        WHEN '13-24 months' THEN 2
        WHEN '25-48 months' THEN 3
        ELSE 4
    END;
