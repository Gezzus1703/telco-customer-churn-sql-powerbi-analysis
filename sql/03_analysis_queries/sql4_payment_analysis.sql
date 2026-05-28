-- Payment and revenue risk analysis

SELECT
    payment_method,
    COUNT(*) AS customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(SUM(churn_flag)::numeric / COUNT(*) * 100, 2) AS churn_rate_percent,
    ROUND(AVG(monthly_charges)::numeric, 2) AS avg_monthly_charges,
    ROUND(SUM(monthly_revenue_at_risk)::numeric, 2) AS monthly_revenue_at_risk
FROM clean.telco_analysis
GROUP BY payment_method
ORDER BY churn_rate_percent DESC;

SELECT
    monthly_charge_group,
    COUNT(*) AS customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(SUM(churn_flag)::numeric / COUNT(*) * 100, 2) AS churn_rate_percent,
    ROUND(SUM(monthly_revenue_at_risk)::numeric, 2) AS monthly_revenue_at_risk
FROM clean.telco_analysis
GROUP BY monthly_charge_group
ORDER BY churn_rate_percent DESC;
