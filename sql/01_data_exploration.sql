-- Q1. Total Transactions
SELECT COUNT(*) AS Total_Transactions
FROM transactions;

-- Q2. Fraud Distribution
SELECT
    Class,
    COUNT(*) AS Transactions
FROM transactions
GROUP BY Class;

-- Q3. Overall Fraud Rate
SELECT
    ROUND(
        SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        4
    ) AS Fraud_Rate
FROM transactions;

-- Q4. Average Transaction Amount
SELECT
    ROUND(AVG(Amount), 2) AS Avg_Transaction_Amount
FROM transactions;

-- Q5. Average Transaction Amount by Class
SELECT
    Class,
    COUNT(*) AS Transactions,
    ROUND(AVG(Amount), 2) AS Avg_Amount,
    ROUND(MAX(Amount), 2) AS Max_Amount
FROM transactions
GROUP BY Class;

-- Q6. Total Transaction Amount by Class
SELECT
    Class,
    ROUND(SUM(Amount), 2) AS Total_Amount
FROM transactions
GROUP BY Class;