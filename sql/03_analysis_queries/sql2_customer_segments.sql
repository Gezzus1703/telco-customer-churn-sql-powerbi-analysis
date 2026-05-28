-- Customer segment analysis

SELECT
    tenure_group,
    COUNT(*) AS customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(SUM(churn_flag)::numeric / COUNT(*) * 100, 2) AS churn_rate_percent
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

SELECT
    senior_citizen,
    COUNT(*) AS customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(SUM(churn_flag)::numeric / COUNT(*) * 100, 2) AS churn_rate_percent
FROM clean.telco_analysis
GROUP BY senior_citizen
ORDER BY churn_rate_percent DESC;

SELECT
    dependents,
    COUNT(*) AS customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(SUM(churn_flag)::numeric / COUNT(*) * 100, 2) AS churn_rate_percent
FROM clean.telco_analysis
GROUP BY dependents
ORDER BY churn_rate_percent DESC;
