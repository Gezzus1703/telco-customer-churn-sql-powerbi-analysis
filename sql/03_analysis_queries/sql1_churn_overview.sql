-- Churn overview

SELECT
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(SUM(churn_flag)::numeric / COUNT(*) * 100, 2) AS churn_rate_percent,
    ROUND(AVG(monthly_charges)::numeric, 2) AS avg_monthly_charges,
    ROUND(AVG(tenure), 2) AS avg_tenure_months,
    ROUND(SUM(monthly_revenue_at_risk)::numeric, 2) AS monthly_revenue_at_risk
FROM clean.telco_analysis;

SELECT
    churn,
    COUNT(*) AS customers,
    ROUND(COUNT(*)::numeric / SUM(COUNT(*)) OVER () * 100, 2) AS customer_share_percent,
    ROUND(AVG(monthly_charges)::numeric, 2) AS avg_monthly_charges,
    ROUND(AVG(tenure), 2) AS avg_tenure_months
FROM clean.telco_analysis
GROUP BY churn
ORDER BY customers DESC;
