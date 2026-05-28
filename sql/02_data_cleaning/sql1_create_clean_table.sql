-- Creating cleaned Telco table

CREATE SCHEMA IF NOT EXISTS clean;

DROP TABLE IF EXISTS clean.telco_clean;

CREATE TABLE clean.telco_clean AS
SELECT
    customer_id,
    gender,
    CASE
        WHEN senior_citizen = 1 THEN 'Yes'
        ELSE 'No'
    END AS senior_citizen,
    senior_citizen AS senior_citizen_flag,
    partner,
    dependents,
    tenure,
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
    payment_method,
    monthly_charges,
    total_charges::numeric(10,2) AS total_charges,
    churn,
    CASE
        WHEN churn = 'Yes' THEN 1
        ELSE 0
    END AS churn_flag
FROM raw.telco;

ALTER TABLE clean.telco_clean
ADD CONSTRAINT telco_clean_customer_id_pk PRIMARY KEY (customer_id);
