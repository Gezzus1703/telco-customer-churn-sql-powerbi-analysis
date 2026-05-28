-- Optional views for simpler BI reporting

DROP SCHEMA IF EXISTS bi CASCADE;
CREATE SCHEMA bi;

CREATE VIEW bi.churn_overview AS
SELECT
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(SUM(churn_flag)::numeric / COUNT(*) * 100, 2) AS churn_rate_percent,
    ROUND(AVG(monthly_charges)::numeric, 2) AS avg_monthly_charges,
    ROUND(AVG(tenure), 2) AS avg_tenure_months,
    ROUND(SUM(monthly_revenue_at_risk)::numeric, 2) AS monthly_revenue_at_risk
FROM clean.telco_analysis;

CREATE VIEW bi.churn_by_contract AS
SELECT
    contract,
    COUNT(*) AS customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(SUM(churn_flag)::numeric / COUNT(*) * 100, 2) AS churn_rate_percent
FROM clean.telco_analysis
GROUP BY contract
ORDER BY churn_rate_percent DESC;

CREATE VIEW bi.churn_by_tenure_group AS
SELECT
    tenure_group,
    COUNT(*) AS customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(SUM(churn_flag)::numeric / COUNT(*) * 100, 2) AS churn_rate_percent
FROM clean.telco_analysis
GROUP BY tenure_group;

CREATE VIEW bi.churn_by_payment_method AS
SELECT
    payment_method,
    COUNT(*) AS customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(SUM(churn_flag)::numeric / COUNT(*) * 100, 2) AS churn_rate_percent,
    ROUND(SUM(monthly_revenue_at_risk)::numeric, 2) AS monthly_revenue_at_risk
FROM clean.telco_analysis
GROUP BY payment_method
ORDER BY churn_rate_percent DESC;
