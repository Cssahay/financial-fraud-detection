-- Q1. Transaction Amount Statistics
SELECT
    ROUND(AVG(Amount), 2) AS Avg_Amount,
    ROUND(
        SQRT(
            AVG(Amount * Amount) - AVG(Amount) * AVG(Amount)
        ),
        2
    ) AS Std_Dev
FROM transactions;

-- Q2. Transactions Above 3 Standard Deviations
WITH statistics AS (
    SELECT
        AVG(Amount) AS Avg_Amount,
        SQRT(
            AVG(Amount * Amount) - AVG(Amount) * AVG(Amount)
        ) AS Std_Dev
    FROM transactions
)
SELECT
    COUNT(*) AS Flagged_Transactions,
    SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END) AS Fraudulent,
    ROUND(
        SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        4
    ) AS Fraud_Rate
FROM transactions, statistics
WHERE Amount > Avg_Amount + (3 * Std_Dev);

-- Q3. Fraud Detection Performance of 3-Sigma Rule
WITH statistics AS (
    SELECT
        AVG(Amount) AS Avg_Amount,
        SQRT(
            AVG(Amount * Amount) - AVG(Amount) * AVG(Amount)
        ) AS Std_Dev
    FROM transactions
),
predictions AS (
    SELECT
        Class,
        CASE
            WHEN Amount > Avg_Amount + (3 * Std_Dev)
            THEN 1
            ELSE 0
        END AS Flagged
    FROM transactions, statistics
)
SELECT
    SUM(CASE WHEN Flagged = 1 AND Class = 1 THEN 1 ELSE 0 END) AS True_Positives,
    SUM(CASE WHEN Flagged = 1 AND Class = 0 THEN 1 ELSE 0 END) AS False_Positives,
    SUM(CASE WHEN Flagged = 0 AND Class = 1 THEN 1 ELSE 0 END) AS False_Negatives,
    SUM(CASE WHEN Flagged = 0 AND Class = 0 THEN 1 ELSE 0 END) AS True_Negatives
FROM predictions;