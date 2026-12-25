# Project Methodology

## 1. Objective

The project evaluates digital payment operations using a combination of real public aggregate data and synthetic transaction-level data.

The analysis focuses on payment performance, transaction failures, retry recovery, refunds, and trends in India's digital payment ecosystem.

The workflow follows five stages:

1. Data collection and understanding.
2. Data cleaning and preparation.
3. Data validation and database loading.
4. SQL and Python analysis.
5. KPI reporting and business interpretation through Power BI.

## 2. Data Preparation

### Real public data

**RBI domestic payment fraud statistics**
- Extracted monthly fraud volume and fraud value.
- Standardised reporting months and numeric fields.
- Prepared monthly fraud analysis data.
- Calculated fraud-to-payment-value ratio in basis points.

**NPCI UPI statistics**
- Extracted monthly UPI volume, value, and number of banks live on UPI.
- Standardised column names and reporting months.
- Restricted the analysis to April-November 2025.

### Synthetic operational data

Generated 100,000 simulated payment transactions.

The dataset includes transaction status, payment method, bank, payment gateway, failure reason, retry attempts, processing time, and refund information.

The synthetic data was developed to support transaction-level operational analysis that is not available in the public aggregate datasets.

## 3. KPI Calculation Methodology

### A. Payment performance

**Total Transactions**

Count of all transaction records.

**Successful Transactions**

Count of records where the final transaction status is Success.

**Failed Transactions**

Count of records where the final transaction status is Failed.

**Success Rate**

`Successful Transactions / Total Transactions × 100`

**Failure Rate**

`Failed Transactions / Total Transactions × 100`

These rates use final transaction status after the simulated retry process.

### B. Failure trend analysis

Monthly failure rate is calculated as:

`Monthly Failed Transactions / Monthly Total Transactions × 100`

To compare two periods:

`Percentage Change = ((New Value - Old Value) / Old Value) × 100`

For example, the change from June's 2.09% failure rate to September's 2.52% is approximately a 20.57% relative increase.

The absolute difference is 0.43 percentage points.

### C. Retry recovery analysis

The analysis distinguishes between initial transaction status and final transaction status.

**Initially Failed Transactions**

Count of records where `initial_status` is Failed.

**Recovered Transactions**

Count of records that were initially Failed but have a final `transaction_status` of Success.

**Unresolved Failures**

Count of records that were initially Failed and remain Failed after simulated retries.

**Retry Recovery Rate**

`Recovered Transactions / Initially Failed Transactions × 100`

Using the project results:

`3,702 / 6,002 × 100 = 61.68%`

This represents simulated recovery, not a measured improvement in a live payment system.

### D. Refund analysis

A refund record is identified using the refund fields in the synthetic transaction dataset.

**Refund Count**

Count of transactions with a refund record.

**Refund Rate**

`Refund Records / Total Transactions × 100`

**Refund Completion Rate**

`Completed Refunds / Total Refund Records × 100`

**Total Refund Amount**

Sum of the refund amounts.

**Average Refund Amount**

`Total Refund Amount / Number of Refund Records`

**Refund Reason Contribution**

`Refund Records for a Reason / Total Refund Records × 100`

Refund processing times are simulated and are not actual bank or merchant service-level measurements.

### E. NPCI UPI growth analysis

Monthly UPI volume and value are analysed using NPCI public aggregate statistics.

**Percentage Growth**

`((Current Month Value - Previous Month Value) / Previous Month Value) × 100`

This is used to calculate month-on-month changes and changes between April and November 2025.

For example, UPI transaction volume increased by approximately 14.38% between April and November 2025.

### F. RBI fraud analysis

The RBI dataset is used to examine monthly fraud volume and fraud value.

**Fraud-to-Payment-Value Ratio (FTS)**

`Fraud Value / Total Payment Value × 10,000`

The result is expressed in basis points.

One basis point equals 0.01%.

Correlation between monthly fraud volume and fraud value is used as an exploratory statistical measure. It does not establish causation.

## 4. SQL Analysis

PostgreSQL was used to:

- Create structured tables for all three datasets.
- Calculate transaction performance KPIs.
- Analyse failures by payment method, bank, gateway, and failure reason.
- Evaluate retry recovery.
- Analyse refund volume, value, status, and reason.
- Calculate monthly trends in RBI and NPCI statistics.
- Validate records and identify data-quality issues.

SQL scripts are organised in the `sql/` directory.

## 5. Python Analysis

Python was used for:

- Inspecting source datasets.
- Cleaning and transforming data.
- Generating synthetic transaction data.
- Validating transaction and refund records.
- Calculating operational and financial KPIs.
- Analysing trends and relationships.
- Creating analytical visualisations.

The scripts are organised in the `python/` directory.

## 6. Power BI Reporting

The final Power BI report contains five pages:

1. Executive Overview
2. Payment Operations
3. Failure & Recovery
4. Refund Analytics
5. India Payments Context

The report combines operational metrics from the synthetic dataset with public aggregate trends from RBI and NPCI.

The source of each metric is clearly distinguished in the report.

## 7. Data Quality Checks

Validation checks include:

- Duplicate transaction identifiers.
- Missing key transaction fields.
- Invalid transaction statuses.
- Invalid transaction amounts.
- Invalid retry attempts.
- Invalid refund records.
- Refund eligibility and amount checks.

The implemented validation checks passed, including zero invalid refund records.

## 8. Interpretation and Limitations

- Synthetic operational results represent simulated scenarios.
- Public RBI and NPCI statistics are aggregate data and cannot be used to infer transaction-level behaviour.
- RBI fraud statistics cover domestic payment systems and are not UPI-specific.
- Simulated retry recovery does not establish the effectiveness of a real retry strategy.
- Correlation does not establish causation.
- Percentage increases and decreases describe observed differences, not necessarily improvements or deterioration caused by a business intervention.

## 9. Business Application

The analysis demonstrates how payment operations teams can use data to:

- Monitor payment success and failure rates.
- Identify periods with elevated failure rates.
- Investigate failure categories and retry outcomes.
- Monitor refund volumes and completion.
- Track payment ecosystem growth.
- Monitor fraud trends using public aggregate statistics.

Recommendations are intended as areas for further investigation and operational monitoring, not claims of realised business impact.