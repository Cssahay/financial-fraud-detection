-- Q1. Fraud by Transaction Amount Range
SELECT
    CASE
        WHEN Amount = 0 THEN '0'
        WHEN Amount < 25 THEN '1-24'
        WHEN Amount < 50 THEN '25-49'
        WHEN Amount < 100 THEN '50-99'
        WHEN Amount < 250 THEN '100-249'
        WHEN Amount < 500 THEN '250-499'
        ELSE '500+'
    END AS Amount_Range,
    COUNT(*) AS Transactions,
    SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END) AS Fraudulent,
    ROUND(
        SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        4
    ) AS Fraud_Rate
FROM transactions
GROUP BY Amount_Range
ORDER BY MIN(Amount);

-- Q2. Fraud by Time Period
SELECT
    CASE
        WHEN Time < 21600 THEN '00:00-05:59'
        WHEN Time < 43200 THEN '06:00-11:59'
        WHEN Time < 64800 THEN '12:00-17:59'
        ELSE '18:00-23:59'
    END AS Time_Period,
    COUNT(*) AS Transactions,
    SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END) AS Fraudulent,
    ROUND(
        SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        4
    ) AS Fraud_Rate
FROM transactions
GROUP BY Time_Period
ORDER BY MIN(Time);

-- Q3. Fraudulent Transaction Amount Statistics
SELECT
    ROUND(MIN(Amount), 2) AS Min_Fraud_Amount,
    ROUND(AVG(Amount), 2) AS Avg_Fraud_Amount,
    ROUND(MAX(Amount), 2) AS Max_Fraud_Amount
FROM transactions
WHERE Class = 1;

-- Q4. Largest Fraudulent Transactions
SELECT
    Time,
    Amount,
    Class
FROM transactions
WHERE Class = 1
ORDER BY Amount DESC
LIMIT 20;