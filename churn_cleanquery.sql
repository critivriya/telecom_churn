select * from dbo.[Customer-Churn_data];

--- Step 1 – Check duplicate customer IDs
SELECT
    customerID,
    COUNT(*) AS Duplicate_Count
FROM dbo.[Customer-Churn_data]
GROUP BY customerID
HAVING COUNT(*) > 1;
 ---------------------------------------------------------------------------------------
--- Step 2 – Check NULL values
SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN customerID IS NULL THEN 1 ELSE 0 END) AS Null_CustomerID,
    SUM(CASE WHEN gender IS NULL THEN 1 ELSE 0 END) AS Null_Gender,
    SUM(CASE WHEN tenure IS NULL THEN 1 ELSE 0 END) AS Null_Tenure,
    SUM(CASE WHEN MonthlyCharges IS NULL THEN 1 ELSE 0 END) AS Null_MonthlyCharges,
    SUM(CASE WHEN TotalCharges IS NULL THEN 1 ELSE 0 END) AS Null_TotalCharges,
    SUM(CASE WHEN Churn IS NULL THEN 1 ELSE 0 END) AS Null_Churn
FROM dbo.[Customer-Churn_data];
--------------------------------------------------------------------
--- Step 3 – Check blank values
SELECT *
FROM dbo.[Customer-Churn_data]
WHERE TotalCharges = '';
--------------------------------------------------------------------
--- Step 4 – Check data types
SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Customer-Churn_data';

--------------------------------------------------------------------
--- Step 5 – Check invalid values
SELECT DISTINCT gender
FROM dbo.[Customer-Churn_data];

SELECT DISTINCT Churn
FROM dbo.[Customer-Churn_data];

SELECT DISTINCT Contract
FROM dbo.[Customer-Churn_data];

SELECT DISTINCT InternetService
FROM dbo.[Customer-Churn_data];

----------------------------------------------------------------
--- Step 6 – Check numeric ranges
SELECT *
FROM dbo.[Customer-Churn_data]
WHERE tenure < 0
   OR tenure > 72
   OR MonthlyCharges < 0
   OR TotalCharges < 0;