-- Q1. Previous Transaction Time
SELECT
    Time,
    Amount,
    Class,
    LAG(Time) OVER (ORDER BY Time) AS Previous_Time,
    Time - LAG(Time) OVER (ORDER BY Time) AS Time_Since_Previous
FROM transactions
ORDER BY Time
LIMIT 100;

-- Q2. Transactions Within 1 Hour
WITH transaction_windows AS (
    SELECT
        Time,
        Amount,
        Class,
        COUNT(*) OVER (
            ORDER BY Time
            RANGE BETWEEN 3600 PRECEDING AND CURRENT ROW
        ) AS Transactions_Last_Hour
    FROM transactions
)
SELECT
    Transactions_Last_Hour,
    COUNT(*) AS Transactions,
    SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END) AS Fraudulent
FROM transaction_windows
GROUP BY Transactions_Last_Hour
ORDER BY Transactions_Last_Hour DESC;

-- Q3. High-Frequency Transactions
WITH transaction_windows AS (
    SELECT
        Time,
        Amount,
        Class,
        COUNT(*) OVER (
            ORDER BY Time
            RANGE BETWEEN 3600 PRECEDING AND CURRENT ROW
        ) AS Transactions_Last_Hour
    FROM transactions
)
SELECT
    Time,
    Amount,
    Class,
    Transactions_Last_Hour
FROM transaction_windows
WHERE Transactions_Last_Hour > 5
ORDER BY Transactions_Last_Hour DESC
LIMIT 100;

-- Q4. Fraud Rate by Transaction Frequency
WITH transaction_windows AS (
    SELECT
        Time,
        Amount,
        Class,
        COUNT(*) OVER (
            ORDER BY Time
            RANGE BETWEEN 3600 PRECEDING AND CURRENT ROW
        ) AS Transactions_Last_Hour
    FROM transactions
)
SELECT
    CASE
        WHEN Transactions_Last_Hour <= 5 THEN '1-5'
        WHEN Transactions_Last_Hour <= 10 THEN '6-10'
        WHEN Transactions_Last_Hour <= 20 THEN '11-20'
        ELSE '21+'
    END AS Frequency_Group,
    COUNT(*) AS Transactions,
    SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END) AS Fraudulent,
    ROUND(
        SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        4
    ) AS Fraud_Rate
FROM transaction_windows
GROUP BY Frequency_Group
ORDER BY MIN(Transactions_Last_Hour);