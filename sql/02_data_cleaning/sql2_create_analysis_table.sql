-- Creating main analysis table for Power BI

DROP TABLE IF EXISTS clean.telco_analysis;

CREATE TABLE clean.telco_analysis AS
SELECT
    customer_id,
    gender,
    senior_citizen,
    senior_citizen_flag,
    partner,
    CASE WHEN partner = 'Yes' THEN 1 ELSE 0 END AS partner_flag,
    dependents,
    CASE WHEN dependents = 'Yes' THEN 1 ELSE 0 END AS dependents_flag,
    tenure,
    CASE
        WHEN tenure = 0 THEN '0 months'
        WHEN tenure BETWEEN 1 AND 12 THEN '1-12 months'
        WHEN tenure BETWEEN 13 AND 24 THEN '13-24 months'
        WHEN tenure BETWEEN 25 AND 48 THEN '25-48 months'
        ELSE '49+ months'
    END AS tenure_group,
    phone_service,
    multiple_lines,
    internet_service,
    online_security,
    online_backup,
    device_protection,
    tech_support,
    streaming_tv,
    streaming_movies,
    contract,
    paperless_billing,
    CASE WHEN paperless_billing = 'Yes' THEN 1 ELSE 0 END AS paperless_billing_flag,
    payment_method,
    monthly_charges,
    CASE
        WHEN monthly_charges < 35 THEN 'Low'
        WHEN monthly_charges < 70 THEN 'Medium'
        ELSE 'High'
    END AS monthly_charge_group,
    total_charges,
    churn,
    churn_flag,
    CASE
        WHEN churn = 'Yes' THEN monthly_charges
        ELSE 0
    END AS monthly_revenue_at_risk
FROM clean.telco_clean;

ALTER TABLE clean.telco_analysis
ADD CONSTRAINT telco_analysis_customer_id_pk PRIMARY KEY (customer_id);

SELECT *
FROM clean.telco_analysis
LIMIT 10;
