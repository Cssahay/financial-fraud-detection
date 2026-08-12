-- Q1. Rule-Based Fraud Risk Classification
WITH statistics AS (
    SELECT
        AVG(Amount) AS Avg_Amount,
        SQRT(
            AVG(Amount * Amount) - AVG(Amount) * AVG(Amount)
        ) AS Std_Dev
    FROM transactions
),
rule_flags AS (
    SELECT
        Time,
        Amount,
        Class,

        CASE
            WHEN Amount > Avg_Amount + (3 * Std_Dev)
            THEN 1
            ELSE 0
        END AS Large_Amount_Flag,

        CASE
            WHEN Time < 21600
            THEN 1
            ELSE 0
        END AS Overnight_Flag

    FROM transactions, statistics
)
SELECT
    Time,
    Amount,
    Large_Amount_Flag,
    Overnight_Flag,
    CASE
        WHEN Large_Amount_Flag = 1
             AND Overnight_Flag = 1
        THEN 'High Risk'

        WHEN Large_Amount_Flag = 1
             OR Overnight_Flag = 1
        THEN 'Medium Risk'

        ELSE 'Low Risk'
    END AS Risk_Level,

    Class
FROM rule_flags;

-- Q2. Risk Level Distribution
WITH statistics AS (
    SELECT
        AVG(Amount) AS Avg_Amount,
        SQRT(
            AVG(Amount * Amount) - AVG(Amount) * AVG(Amount)
        ) AS Std_Dev
    FROM transactions
),
rule_flags AS (
    SELECT
        Class,

        CASE
            WHEN Amount > Avg_Amount + (3 * Std_Dev)
                 AND Time < 21600
            THEN 'High Risk'

            WHEN Amount > Avg_Amount + (3 * Std_Dev)
                 OR Time < 21600
            THEN 'Medium Risk'

            ELSE 'Low Risk'
        END AS Risk_Level

    FROM transactions, statistics
)
SELECT
    Risk_Level,
    COUNT(*) AS Transactions,
    SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END) AS Fraudulent,
    ROUND(
        SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        4
    ) AS Fraud_Rate
FROM rule_flags
GROUP BY Risk_Level
ORDER BY
    CASE Risk_Level
        WHEN 'High Risk' THEN 1
        WHEN 'Medium Risk' THEN 2
        WHEN 'Low Risk' THEN 3
    END;