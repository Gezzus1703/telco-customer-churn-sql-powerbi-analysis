-- Contract and services analysis

SELECT
    contract,
    COUNT(*) AS customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(SUM(churn_flag)::numeric / COUNT(*) * 100, 2) AS churn_rate_percent
FROM clean.telco_analysis
GROUP BY contract
ORDER BY churn_rate_percent DESC;

SELECT
    internet_service,
    COUNT(*) AS customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(SUM(churn_flag)::numeric / COUNT(*) * 100, 2) AS churn_rate_percent,
    ROUND(AVG(monthly_charges)::numeric, 2) AS avg_monthly_charges
FROM clean.telco_analysis
GROUP BY internet_service
ORDER BY churn_rate_percent DESC;

SELECT
    tech_support,
    COUNT(*) AS customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(SUM(churn_flag)::numeric / COUNT(*) * 100, 2) AS churn_rate_percent
FROM clean.telco_analysis
GROUP BY tech_support
ORDER BY churn_rate_percent DESC;
