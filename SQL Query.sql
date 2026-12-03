CREATE DATABASE customer_churn_db;
USE customer_churn_db;
SELECT DATABASE();
USE customer_churn_db;

SELECT COUNT(*) 
FROM customer_churn_db;
USE customer_churn_db;

SHOW TABLES;
SELECT COUNT(*)
FROM customer_churn_db;
USE customer_churn_db;

SHOW TABLES;
USE customer_churn_db;

SELECT COUNT(*)
FROM cleaned_customer_churn;
SELECT *
FROM cleaned_customer_churn
LIMIT 10;
SELECT *
FROM cleaned_customer_churn
LIMIT 10;
SELECT COUNT(*) AS total_customers
FROM cleaned_customer_churn;
SELECT COUNT(*) AS churned_customers
FROM cleaned_customer_churn
WHERE Churn = 'Yes';
SELECT COUNT(*) AS retained_customers
FROM cleaned_customer_churn
WHERE Churn = 'No';
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM cleaned_customer_churn;
SELECT
    Contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM cleaned_customer_churn
GROUP BY Contract
ORDER BY churn_rate_percentage DESC;
SELECT
    InternetService,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM cleaned_customer_churn
GROUP BY InternetService
ORDER BY churn_rate_percentage DESC;
SELECT
    PaymentMethod,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM cleaned_customer_churn
GROUP BY PaymentMethod
ORDER BY churn_rate_percentage DESC;
SELECT
    Churn,
    COUNT(*) AS total_customers,
    ROUND(AVG(MonthlyCharges), 2) AS average_monthly_charges
FROM cleaned_customer_churn
GROUP BY Churn;
SELECT
    Churn,
    COUNT(*) AS total_customers,
    ROUND(AVG(tenure), 2) AS average_tenure_months
FROM cleaned_customer_churn
GROUP BY Churn;
SELECT
    SeniorCitizen,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM cleaned_customer_churn
GROUP BY SeniorCitizen;
SELECT
    gender,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM cleaned_customer_churn
GROUP BY gender
ORDER BY churn_rate_percentage DESC;
SELECT
    Partner,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM cleaned_customer_churn
GROUP BY Partner
ORDER BY churn_rate_percentage DESC;
SELECT
    Dependents,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM cleaned_customer_churn
GROUP BY Dependents
ORDER BY churn_rate_percentage DESC;
SELECT
    customerID,
    gender,
    tenure,
    MonthlyCharges,
    Contract,
    Churn
FROM cleaned_customer_churn
ORDER BY MonthlyCharges DESC
LIMIT 10;
SELECT
    customerID,
    gender,
    tenure,
    MonthlyCharges,
    Contract,
    Churn
FROM cleaned_customer_churn
ORDER BY tenure DESC
LIMIT 10;
SELECT
    Contract,
    PaymentMethod,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM cleaned_customer_churn
GROUP BY Contract, PaymentMethod
ORDER BY churn_rate_percentage DESC;
SELECT
    customerID,
    tenure,
    MonthlyCharges,
    TotalCharges,
    Contract,
    PaymentMethod
FROM cleaned_customer_churn
WHERE Churn = 'Yes'
AND MonthlyCharges > (
    SELECT AVG(MonthlyCharges)
    FROM cleaned_customer_churn
)
ORDER BY MonthlyCharges DESC;
SELECT
    customerID,
    tenure,
    MonthlyCharges,
    Contract,
    PaymentMethod,
    Churn
FROM cleaned_customer_churn
WHERE tenure <= 6
AND Churn = 'Yes'
ORDER BY tenure ASC;
SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        ELSE 'Above 24 Months'
    END AS tenure_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM cleaned_customer_churn
GROUP BY tenure_group
ORDER BY churn_rate_percentage DESC;
SELECT
    customerID,
    tenure,
    MonthlyCharges,
    TotalCharges,
    Contract,
    Churn
FROM cleaned_customer_churn
ORDER BY TotalCharges DESC
LIMIT 10;
WITH churned_customers AS (
    SELECT
        customerID,
        tenure,
        MonthlyCharges,
        Contract
    FROM cleaned_customer_churn
    WHERE Churn = 'Yes'
)
SELECT *
FROM churned_customers
WHERE tenure > 24
ORDER BY tenure DESC;
SELECT
    Contract,
    InternetService,
    COUNT(*) AS total_customers,
    ROUND(AVG(MonthlyCharges), 2) AS average_monthly_charges
FROM cleaned_customer_churn
GROUP BY Contract, InternetService
ORDER BY average_monthly_charges DESC
LIMIT 5;
SELECT
    Contract,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END) AS retained_customers,
    COUNT(*) AS total_customers
FROM cleaned_customer_churn
GROUP BY Contract
ORDER BY total_customers DESC;
SELECT
    Contract,
    COUNT(*) AS total_customers,
    ROUND(AVG(TotalCharges), 2) AS average_total_charges,
    ROUND(AVG(tenure), 2) AS average_tenure
FROM cleaned_customer_churn
GROUP BY Contract
ORDER BY average_total_charges DESC;
SELECT
    OnlineSecurity,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM cleaned_customer_churn
GROUP BY OnlineSecurity
ORDER BY churn_rate_percentage DESC;
SELECT
    TechSupport,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM cleaned_customer_churn
GROUP BY TechSupport
ORDER BY churn_rate_percentage DESC;