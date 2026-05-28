-- Importing Telco Customer Churn CSV into raw.telco.
-- Run this script from the project root with psql, because it uses a relative path.

\copy raw.telco
FROM 'data/WA_Fn-UseC_-Telco-Customer-Churn.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',');
