-- Basic raw data checks

SELECT *
FROM raw.telco
LIMIT 10;

SELECT
    COUNT(*) AS total_rows
FROM raw.telco;

SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_schema = 'raw'
  AND table_name = 'telco'
ORDER BY ordinal_position;

-- Customer ID should be unique
SELECT
    customer_id,
    COUNT(*) AS records_count
FROM raw.telco
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- Total charges contains blank values in the source CSV
SELECT
    COUNT(*) AS blank_total_charges
FROM raw.telco
WHERE NULLIF(TRIM(total_charges::text), '') IS NULL;

-- Churn value distribution
SELECT
    churn,
    COUNT(*) AS customers
FROM raw.telco
GROUP BY churn
ORDER BY customers DESC;
