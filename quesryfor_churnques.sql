--- Q1. Overall Customer Churn Analysis
SELECT
    COUNT(customerID) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END) AS Retained_Customers,
    CAST(SUM(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0 END) * 100.0 / COUNT(customerID) AS DECIMAL(10,2) ) AS Churn_Rate
FROM dbo.[Customer-Churn_data];
------------------------------------------------------------------------------------------------------------------------------------
---Q2. Churn Rate by Contract Type
SELECT
    Contract,
    COUNT(customerID) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    CAST(SUM(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0 END) * 100.0 / COUNT(customerID) AS DECIMAL(10,2) ) AS Churn_Rate
FROM dbo.[Customer-Churn_data]
GROUP BY Contract
ORDER BY Churn_Rate DESC;
------------------------------------------------------------------------------------------------------------------------------------
--- Q3. Churn Rate by Customer Tenure
SELECT
    CASE
        WHEN tenure BETWEEN 0 AND 12 THEN 'New Customers'
        WHEN tenure BETWEEN 13 AND 24 THEN 'Medium-term'
        WHEN tenure BETWEEN 25 AND 48 THEN 'Long-term'
        ELSE 'Loyal Customers'
    END AS Tenure_Group,
    COUNT(customerID) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    CAST(SUM(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0 END) * 100.0 / COUNT(customerID) AS DECIMAL(10,2) ) AS Churn_Rate
FROM dbo.[Customer-Churn_data]
GROUP BY
    CASE
        WHEN tenure BETWEEN 0 AND 12 THEN 'New Customers'
        WHEN tenure BETWEEN 13 AND 24 THEN 'Medium-term'
        WHEN tenure BETWEEN 25 AND 48 THEN 'Long-term'
        ELSE 'Loyal Customers'
    END
ORDER BY Churn_Rate DESC;
------------------------------------------------------------------------------------------------------------------------------------------------
--- Q4. Churn Rate by Monthly Charges

SELECT
    CASE
        WHEN MonthlyCharges < 35 THEN 'low'
        WHEN MonthlyCharges BETWEEN 35 AND 70 THEN 'Medium'
        ELSE 'High'
    END AS Charged_Group,
COUNT(customerID) as Total_Customer,
sum(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customer,
CAST(SUM(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0 END)*100.0/COUNT(CustomerID) AS decimal(10,2)) as Churn_Rate
FROM dbo.[Customer-Churn_data]
GROUP BY 
    CASE
        WHEN MonthlyCharges < 35 THEN 'low'
        WHEN MonthlyCharges BETWEEN 35 AND 70 THEN 'Medium'
        ELSE 'High'
    END
ORDER BY Churn_Rate DESC;
--------------------------------------------------------------------------------------------------------------
--- Q5. Churn Rate by Internet Service
SELECT 
    InternetService,
    COUNT(customerID) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    CAST(SUM(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0 END)*100.0 /COUNT(customerID) as DECIMAL(10,2)) AS Churn_Rate

FROM dbo.[Customer-Churn_data]
GROUP BY 
       InternetService
-----------------------------------------------------------------------------------------------------------------------------
--- Q6. Churn Rate by Payment Method
SELECT 
    PaymentMethod,
    COUNT(customerID) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    CAST(SUM(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0 END)*100.0/COUNT(customerID) AS DECIMAL(10,2)) AS Churn_Rate
FROM dbo.[Customer-Churn_data]
GROUP BY 
    PaymentMethod
ORDER BY 
    Churn_Rate DESC;
------------------------------------------------------------------------------------------------------------------
--- Q7. Churn Rate by Additional Services
SELECT
    'Online Security' AS Service,
    OnlineSecurity AS Subscription_Status,
    COUNT(customerID) AS Total_Customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    CAST(SUM(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0 END) * 100.0 / COUNT(customerID) AS DECIMAL(10,2)) AS Churn_Rate
FROM dbo.[Customer-Churn_data]
WHERE OnlineSecurity IN ('Yes', 'No')
GROUP BY OnlineSecurity
UNION ALL

SELECT
    'Tech Support',
    TechSupport,
    COUNT(customerID),
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    CAST(SUM(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0 END) * 100.0 / COUNT(customerID) AS DECIMAL(10,2)) AS Churn_Rate
FROM dbo.[Customer-Churn_data]
WHERE TechSupport IN ('Yes', 'No')
GROUP BY TechSupport
UNION ALL

SELECT
    'Device Protection',
    DeviceProtection,
    COUNT(customerID),

     SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS Churned_Customers,
    CAST(SUM(CASE WHEN Churn = 'Yes' THEN 1.0 ELSE 0 END) * 100.0 / COUNT(customerID) AS DECIMAL(10,2)) AS Churn_Rate

FROM dbo.[Customer-Churn_data]
WHERE DeviceProtection IN ('Yes', 'No')
GROUP BY DeviceProtection

ORDER BY Service, Subscription_Status;