SELECT * FROM telecom_churn

SELECT COUNT(*) FROM telecom_churn

---Data Validation
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM telecom_churn;

---Check churn values
SELECT
    churn,
    COUNT(*) AS customer_count
FROM telecom_churn
GROUP BY churn;

--Overall Customer
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,
    SUM(CASE WHEN churn = 'No' THEN 1 ELSE 0 END)
        AS retained_customers,
    ROUND(
        CAST(SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS FLOAT)
        / COUNT(*) * 100,
        2
    ) AS churn_rate_percent,
    ROUND(
        CAST(SUM(CASE WHEN churn = 'No' THEN 1 ELSE 0 END) AS FLOAT)
        / COUNT(*) * 100,
        2
    ) AS retention_rate_percent
FROM telecom_churn;
---Customer Demographic Analysis
SELECT
    gender,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,
    ROUND(
        CAST(SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS FLOAT)
        / COUNT(*) * 100,
        2
    ) AS churn_rate_percent
FROM telecom_churn
GROUP BY gender
ORDER BY churn_rate_percent DESC;
----Churn by Age Group
SELECT
    age_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,
    ROUND(
        CAST(SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS FLOAT)
        / COUNT(*) * 100,
        2
    ) AS churn_rate_percent
FROM telecom_churn
GROUP BY age_group
ORDER BY churn_rate_percent DESC;
---Churn by Senior Citizen
SELECT
    senior_citizen,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,
    ROUND(
        CAST(SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS FLOAT)
        / COUNT(*) * 100,
        2
    ) AS churn_rate_percent
FROM telecom_churn
GROUP BY senior_citizen
ORDER BY churn_rate_percent DESC;
---Account and Contract Analysis
SELECT
    contract_type,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,
    ROUND(
        CAST(SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS FLOAT)
        / COUNT(*) * 100,
        2
    ) AS churn_rate_percent
FROM telecom_churn
GROUP BY contract_type
ORDER BY churn_rate_percent DESC;
----Churn by Tenure Group
SELECT
    tenure_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,
    ROUND(
        CAST(SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS FLOAT)
        / COUNT(*) * 100,
        2
    ) AS churn_rate_percent
FROM telecom_churn
GROUP BY tenure_group
ORDER BY churn_rate_percent DESC;
-----Churn by Payment Method
SELECT
    payment_method,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,
    ROUND(
        CAST(SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS FLOAT)
        / COUNT(*) * 100,
        2
    ) AS churn_rate_percent
FROM telecom_churn
GROUP BY payment_method
ORDER BY churn_rate_percent DESC;

----Service Usage Analysis
---Churn by plan Type
SELECT
    plan_type,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,
    ROUND(
        CAST(SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS FLOAT)
        / COUNT(*) * 100,
        2
    ) AS churn_rate_percent
FROM telecom_churn
GROUP BY plan_type
ORDER BY churn_rate_percent DESC;

---Churn by Tech Support
SELECT
    tech_support,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,
    ROUND(
        CAST(SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS FLOAT)
        / COUNT(*) * 100,
        2
    ) AS churn_rate_percent
FROM telecom_churn
GROUP BY tech_support
ORDER BY churn_rate_percent DESC;
---Churn by Customer Service Calls
SELECT
    service_call_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,
    ROUND(
        CAST(SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS FLOAT)
        / COUNT(*) * 100,
        2
    ) AS churn_rate_percent
FROM telecom_churn
GROUP BY service_call_group
ORDER BY churn_rate_percent DESC;

----Financial Analysis
SELECT
    charge_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,
    ROUND(
        CAST(SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS FLOAT)
        / COUNT(*) * 100,
        2
    ) AS churn_rate_percent,
    ROUND(AVG(monthly_charges), 2)
        AS avg_monthly_charges
FROM telecom_churn
GROUP BY charge_group
ORDER BY churn_rate_percent DESC;
----Compare Churned vs Retained Customers
SELECT
    customer_status,
    COUNT(*) AS total_customers,
    ROUND(AVG(tenure_months), 2)
        AS avg_tenure,
    ROUND(AVG(monthly_charges), 2)
        AS avg_monthly_charges,
    ROUND(AVG(total_charges), 2)
        AS avg_total_charges,
    ROUND(AVG(customer_service_calls), 2)
        AS avg_service_calls,
    ROUND(AVG(data_usage_gb), 2)
        AS avg_data_usage
FROM telecom_churn
GROUP BY customer_status;
----- High-Risk Customer Segments
SELECT
    contract_type,
    tenure_group,
    charge_group,
    service_call_group,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,
    ROUND(
        CAST(SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS FLOAT)
        / COUNT(*) * 100,
        2
    ) AS churn_rate_percent
FROM telecom_churn
GROUP BY
    contract_type,
    tenure_group,
    charge_group,
    service_call_group
HAVING COUNT(*) >= 100
ORDER BY churn_rate_percent DESC;