# Financial Transactions Fraud Detection

## Project Overview

Financial fraud detection is a critical challenge for banks and financial institutions. In this project, I analyzed a large credit card transaction dataset and developed a SQL-based rule engine to identify transactions that may indicate fraudulent behavior.

The analysis focused on transaction amounts, transaction frequency, transaction timing, and rule-based risk classification. SQL was used to explore the data, identify transaction patterns, create fraud detection rules, and evaluate their performance.

The results were then presented in an interactive Power BI dashboard to communicate fraud trends, financial impact, and detection performance.

## Project Objectives

The main objectives of this project were to:

- Explore the distribution of fraudulent and legitimate transactions.
- Analyze fraud rates across different transaction amount ranges.
- Identify time periods associated with higher fraud rates.
- Examine transaction frequency patterns.
- Develop rule-based fraud detection logic using SQL.
- Classify transactions into High, Medium, and Low Risk categories.
- Evaluate the precision and recall of the rule-based detection approach.
- Build an interactive Power BI dashboard to present the findings.

## Tools & Technologies

- **SQL (SQLite)** – Data exploration, fraud analysis, rule creation, and performance evaluation.
- **SQLite / DB Browser for SQLite** – Database management and querying.
- **Microsoft Power BI** – Interactive dashboard and data visualization.
- **Microsoft Excel** – Initial data review and validation.
- **Git & GitHub** – Version control and project documentation.

## Dataset

This project uses the **Credit Card Fraud Detection** dataset containing anonymized credit card transactions.

The dataset contains:

- **284,807 transactions**
- **492 fraudulent transactions**
- **284,315 legitimate transactions**
- **30 input features**
- **Class** as the target variable

The dataset is highly imbalanced, with fraudulent transactions representing only **0.17%** of all transactions.

The raw dataset is not included in this repository because of its file size. It can be obtained from the original Kaggle Credit Card Fraud Detection dataset.

## Business Questions

The analysis explored questions including:

1. How many transactions are in the dataset?
2. How many transactions are fraudulent?
3. What is the overall fraud rate?
4. What is the average transaction amount?
5. How does fraud vary across transaction amount ranges?
6. Which time periods have the highest fraud rates?
7. Are higher-value transactions associated with increased fraud risk?
8. Which transactions can be flagged using rule-based detection?
9. How many transactions are classified as High, Medium, and Low Risk?
10. What percentage of actual fraud is detected by the rules?
11. What percentage of flagged transactions are actually fraudulent?
12. How effective are the individual fraud detection rules?

## Methodology

The project followed the following workflow:

1. Loaded the credit card transaction dataset into SQLite.
2. Performed initial data exploration and validation.
3. Analyzed transaction amounts and fraud distribution.
4. Grouped transactions into amount ranges and time periods.
5. Investigated transaction frequency patterns.
6. Developed SQL-based fraud detection rules.
7. Combined rules into a risk classification model.
8. Evaluated the rule-based model using precision and recall.
9. Built an interactive Power BI dashboard.
10. Summarized the results into business-focused findings.

## Fraud Detection Rules

The rule engine was designed to identify potentially suspicious transactions using several behavioral signals.

The analysis considered:

- High transaction amounts.
- Unusual transaction timing.
- High transaction frequency within a short period.
- Combinations of multiple risk indicators.

Transactions were subsequently classified into:

- **High Risk**
- **Medium Risk**
- **Low Risk**

The rules were designed as an interpretable baseline rather than a machine-learning fraud detection model.

## Key Findings

### 1. Fraud is Rare

Only **492 out of 284,807 transactions** were fraudulent, resulting in an overall fraud rate of approximately **0.17%**.

This highlights the highly imbalanced nature of the dataset and the difficulty of identifying fraud without generating large numbers of false positives.

### 2. Overnight Transactions Have the Highest Fraud Rate

Transactions occurring between **00:00 and 05:59** had the highest fraud rate at approximately **0.45%**.

Fraud rates decreased during later time periods.

### 3. Financial Impact Differs From Fraud Rate

Although the overnight period had the highest fraud rate, the **18:00–23:59** period accounted for the largest total fraudulent transaction amount, at approximately **$36K**.

This demonstrates the difference between measuring fraud frequency and measuring financial impact.

### 4. Higher-Value Transactions Show Greater Fraud Risk

Fraud rates increased among the higher transaction amount ranges. Transactions in the **$500+** range had a fraud rate of approximately **0.37%**.

This suggests that transaction value can be useful as one component of a fraud detection strategy.

### 5. Rule-Based Detection Had Low Recall

The rule-based detection approach achieved:

- **Precision:** 2.22%
- **Recall:** 0.41%

The low recall indicates that the rules captured only a small proportion of actual fraudulent transactions.

The low precision also indicates that many transactions flagged by the rules were legitimate.

This shows that simple rule-based detection can provide useful risk signals but would require further refinement before being suitable for production use.

### 6. Risk Classification

The rule-based classification produced:

- **High Risk:** 90 transactions
- **Medium Risk:** 16,236 transactions
- **Low Risk:** 268,481 transactions

The High Risk group had a fraud rate of approximately **2.22%**, compared with approximately **0.16%** for the Low Risk group.

This demonstrates that the rules were able to concentrate fraud into a smaller high-risk segment, even though overall recall remained low.

## Dashboard

The Power BI dashboard provides an interactive view of:

- Total transactions
- Fraudulent transactions
- Overall fraud rate
- Total fraudulent transaction amount
- Precision
- Recall
- Fraud vs. legitimate transactions
- Fraud rate by transaction amount
- Fraud rate by time period
- Fraud amount by time period
- Transaction distribution by amount range
- Key business findings

![Fraud Detection Dashboard](images/fraud_detection_dashboard.png)

## Limitations

This project uses a simple rule-based approach rather than a machine-learning fraud detection model.

The dataset also contains anonymized PCA-transformed variables, which limits the ability to interpret many individual transaction characteristics from a business perspective.

The detection rules were created for analytical and portfolio purposes and should not be considered a production-ready fraud detection system.

## Future Improvements

Potential improvements include:

- Developing a machine-learning fraud classification model.
- Performing feature engineering on transaction behavior.
- Optimizing thresholds to improve recall while controlling false positives.
- Testing additional time-based and behavioral patterns.
- Using cross-validation to evaluate model stability.
- Comparing rule-based detection with machine-learning approaches.
- Building automated fraud monitoring and alerting.

## Project Structure

```text
Financial-Fraud-Detection/
│
├── images/
│   └── fraud_detection_dashboard.png
│
├── sql/
│   ├── 01_data_exploration.sql
│   ├── 02_fraud_analysis.sql
│   ├── 03_transaction_patterns.sql
│   ├── 04_anomaly_detection.sql
│   ├── 05_fraud_rules.sql
│   └── 06_rule_performance.sql
│
├── .gitignore
└── README.md