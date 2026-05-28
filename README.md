# Telco Customer Churn Analysis

This is my SQL and Power BI project based on a Telco Customer Churn dataset.

I wanted to practice a full basic data analysis workflow: loading raw data into a database, cleaning it with SQL, preparing useful analysis tables, and then building a dashboard in Power BI.

The main question in this project was:

**Which customers are more likely to churn, and where is the biggest revenue risk?**

## Dashboard Preview

![Churn Overview](powerbi/churn_overview.png)

The Power BI report contains 4 pages:

- Churn Overview
- Customer Segments
- Services & Contracts
- Payment & Revenue Risk

## Tools

- PostgreSQL
- DBeaver
- SQL
- Power BI
- GitHub

## Dataset

Dataset source: [Telco Customer Churn on Kaggle](https://www.kaggle.com/datasets/blastchar/telco-customer-churn)

The dataset includes information about customers, their services, contract type, payment method, monthly charges, total charges and churn status.

## Project Structure

```text
telco-customer-churn-analysis/
+-- data/
|   +-- WA_Fn-UseC_-Telco-Customer-Churn.csv
+-- powerbi/
|   +-- telco_customer_churn_dashboard.pbix
|   +-- telco_customer_churn_dashboard.pdf
|   +-- churn_overview.png
|   +-- customer_segments.png
|   +-- services_contracts.png
|   +-- payment_revenue_risk.png
+-- sql/
|   +-- 01_create_tables/
|   +-- 02_data_cleaning/
|   +-- 03_analysis_queries/
|   +-- 04_views_for_powerbi/
+-- .gitignore
+-- README.md
```

## How I Worked On This Project

First, I imported the CSV file into PostgreSQL. I used DBeaver for this step because it was quicker and easier than writing the full import manually.

After that, I checked the raw table with simple SQL queries:

- row count
- column names and data types
- sample rows
- duplicate customer IDs
- missing values in `total_charges`

Then I created cleaned and analysis-ready tables. I added columns like `churn_flag`, `tenure_group`, `monthly_charge_group` and `monthly_revenue_at_risk`, because they made the analysis and Power BI report easier to build.

## SQL Files

The SQL part is split into smaller folders:

- `sql/01_create_tables` - raw table and optional CSV import script
- `sql/02_data_cleaning` - cleaned table and analysis table
- `sql/03_analysis_queries` - SQL queries used for exploration
- `sql/04_views_for_powerbi` - views prepared for Power BI

In my local workflow, I imported the data through DBeaver.  
I also kept `sql/01_create_tables/sql2_data_import.sql` as an optional import script, so the project can still be recreated from SQL if needed.

The main table used for analysis is:

```sql
clean.telco_analysis
```

## Power BI Report

### 1. Churn Overview

This page shows the most important KPIs:

- total customers
- churned customers
- churn rate
- monthly revenue at risk

It also shows churn by contract type, tenure group and customer churn status.

![Churn Overview](powerbi/churn_overview.png)

### 2. Customer Segments

On this page I checked how churn changes between customer groups, for example senior citizens, customers with dependents, customers with partners and different tenure groups.

![Customer Segments](powerbi/customer_segments.png)

### 3. Services & Contracts

This page focuses on services and contracts. I wanted to see if churn is different for internet service type, tech support, online security and contract type.

![Services & Contracts](powerbi/services_contracts.png)

### 4. Payment & Revenue Risk

This page looks more at the business side: payment methods, monthly revenue and revenue at risk from customers who churned.

![Payment & Revenue Risk](powerbi/payment_revenue_risk.png)

## Main Things I Noticed

- Month-to-month customers churn much more often than customers with longer contracts.
- Customers with shorter tenure are more likely to churn.
- Fiber optic customers have a higher churn rate than DSL customers.
- Customers without tech support or online security churn more often.
- Electronic check is connected with the highest monthly revenue at risk.

## Example Power BI Measures

```DAX
Total Customers = DISTINCTCOUNT(telco_analysis[customer_id])

Churned Customers =
CALCULATE(
    [Total Customers],
    telco_analysis[churn] = "Yes"
)

Churn Rate =
DIVIDE(
    [Churned Customers],
    [Total Customers]
)

Monthly Revenue =
SUM(telco_analysis[monthly_charges])

Monthly Revenue at Risk =
CALCULATE(
    [Monthly Revenue],
    telco_analysis[churn] = "Yes"
)
```

## How To Recreate The Project

1. Create a PostgreSQL database.
2. Run the table creation script from `sql/01_create_tables`.
3. Import the CSV file into `raw.telco`. I used DBeaver, but the optional `sql2_data_import.sql` script can also be used from `psql`.
4. Run the cleaning scripts from `sql/02_data_cleaning`.
5. Run the analysis queries from `sql/03_analysis_queries`.
6. Run the views from `sql/04_views_for_powerbi`.
7. Open `powerbi/telco_customer_churn_dashboard.pbix`.
8. Update the Power BI database connection if needed.

## What I Practiced

In this project I practiced:

- importing CSV data into PostgreSQL
- checking raw data quality
- cleaning and transforming data with SQL
- creating analysis-ready tables
- writing SQL queries for business questions
- building a multi-page Power BI dashboard

