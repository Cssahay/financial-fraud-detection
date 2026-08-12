-- Q1. Confusion Matrix for Rule-Based Fraud Detection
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
                 AND Time < 21600
            THEN 1
            ELSE 0
        END AS Predicted_Fraud
    FROM transactions, statistics
)
SELECT
    SUM(CASE WHEN Predicted_Fraud = 1 AND Class = 1 THEN 1 ELSE 0 END) AS True_Positives,
    SUM(CASE WHEN Predicted_Fraud = 1 AND Class = 0 THEN 1 ELSE 0 END) AS False_Positives,
    SUM(CASE WHEN Predicted_Fraud = 0 AND Class = 1 THEN 1 ELSE 0 END) AS False_Negatives,
    SUM(CASE WHEN Predicted_Fraud = 0 AND Class = 0 THEN 1 ELSE 0 END) AS True_Negatives
FROM predictions;

-- Q2. Precision and Recall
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
                 AND Time < 21600
            THEN 1
            ELSE 0
        END AS Predicted_Fraud
    FROM transactions, statistics
),
metrics AS (
    SELECT
        SUM(CASE WHEN Predicted_Fraud = 1 AND Class = 1 THEN 1 ELSE 0 END) AS TP,
        SUM(CASE WHEN Predicted_Fraud = 1 THEN 1 ELSE 0 END) AS Predicted_Positive,
        SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END) AS Actual_Positive
    FROM predictions
)
SELECT
    ROUND(TP * 100.0 / Predicted_Positive, 2) AS Precision_Percent,
    ROUND(TP * 100.0 / Actual_Positive, 2) AS Recall_Percent
FROM metrics;

-- Q3. Fraud Capture by Risk Level
WITH statistics AS (
    SELECT
        AVG(Amount) AS Avg_Amount,
        SQRT(
            AVG(Amount * Amount) - AVG(Amount) * AVG(Amount)
        ) AS Std_Dev
    FROM transactions
),
risk_levels AS (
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
        SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END) * 100.0
        / SUM(SUM(CASE WHEN Class = 1 THEN 1 ELSE 0 END))
          OVER (),
        2
    ) AS Percent_Of_All_Fraud
FROM risk_levels
GROUP BY Risk_Level
ORDER BY
    CASE Risk_Level
        WHEN 'High Risk' THEN 1
        WHEN 'Medium Risk' THEN 2
        WHEN 'Low Risk' THEN 3
    END;