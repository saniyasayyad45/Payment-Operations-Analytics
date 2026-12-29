# End-to-End Digital Payment Operations Analytics | India

An end-to-end data analytics project analysing digital payment operations, transaction failures, retry recovery, refunds, and India's digital payment ecosystem using Python, PostgreSQL, and Power BI.

## 1. Project Overview

Digital payments operate at a massive scale, making transaction reliability, payment failures, recovery performance, and refund efficiency important areas for operational monitoring.

This project analyses payment operations through two complementary data layers:

- **Real public data:** RBI domestic payment fraud statistics and NPCI UPI monthly statistics.
- **Synthetic operational data:** 100,000 simulated payment transactions used to analyse transaction-level performance, bank and gateway behaviour, failure reasons, retries, processing times, and refunds.

The objective is to demonstrate how data analytics can help payment operations teams monitor KPIs, identify performance gaps, investigate trends, and make evidence-based recommendations.

**Historical analysis cutoff:** 30 November 2025.

## 2. Business Questions

The analysis addresses the following questions:

1. What percentage of payment transactions are successful, failed, or pending?
2. Which payment methods, banks, and gateways show higher simulated failure rates?
3. What are the most common reasons for payment failures?
4. How effective are retry mechanisms in recovering initially failed transactions?
5. What proportion of transactions generate refund records?
6. Which refund reasons contribute most to refund volume and value?
7. How do refund amounts and statuses change over time?
8. How has India's UPI ecosystem grown during the analysis period?
9. What trends can be observed in domestic payment fraud statistics reported by the RBI?

## 3. Technology Stack

| Technology | Purpose |
|---|---|
| Python | Data extraction, cleaning, transformation, validation, analysis and visualisation |
| PostgreSQL | Data modelling, SQL analysis, KPI calculations and validation |
| Power BI | Interactive dashboards and business performance reporting |
| Excel | Initial inspection of source workbooks |
| Git and GitHub | Version control and project documentation |

## 4. Data Sources and Scope

### A. Real public datasets

**RBI Domestic Payment Fraud Statistics**

- Source file: `PSINOVEMBER2025F3C36563A3A9490C8A780F848C96E32E.XLSX`
- Covers domestic payment fraud statistics from September 2022 to November 2025.
- Used to analyse fraud volume, fraud value, and fraud-to-payment-value ratio.
- The fraud statistics cover domestic payment systems and are not specific to UPI.

**NPCI UPI Product Statistics**

- Source file: `Product-Statistics-UPI-Product-statistics-upi-2025-26-Monthly.xlsx`
- Used to analyse monthly UPI transaction volume, transaction value, and participating banks.
- Analysis is restricted to April-November 2025.

### B. Synthetic operational dataset

- Primary dataset: `Data/Synthetic/synthetic_payment_transactions_v4.csv`
- Records: 100,000 simulated transactions.
- Used for payment performance, bank and gateway analysis, failure reasons, retry recovery, processing time and refunds.

The operational dataset is synthetic. Its bank, gateway, transaction, failure, retry and refund results must not be interpreted as actual performance reported by financial institutions.

## 5. Project Structure

```text
Payment-Operations-Analytics/
│
├── Data/
│   ├── Raw/
│   ├── Processed/
│   ├── Synthetic/
│   └── SQL_Ready/
│
├── python/
│   └── Data processing and analysis scripts
│
├── sql/
│   ├── 01_postgresql_schema.sql
│   ├── 02_payment_operations_analysis.sql
│   ├── 03_rbi_npci_analysis.sql
│   ├── 04_data_validation.sql
│   └── 05_business_insights.sql
│
├── docs/
│   └── Project documentation
│
├── powerbi/
│   └── Payment_Operations_Analytics.pbix
│
├── .gitignore
└── README.md
```

## 6. Methodology

### Step 1: Data understanding and preparation

- Inspected RBI and NPCI source workbooks.
- Extracted relevant monthly statistics.
- Cleaned and standardised dates, numeric fields and column names.
- Prepared analysis-ready CSV files.
- Generated a separate synthetic transaction-level dataset.

### Step 2: Synthetic transaction generation

Created 100,000 simulated payment records with fields supporting analysis of:

- Transaction status and amount.
- Payment method, bank and payment gateway.
- Initial failure reasons and final transaction status.
- Retry attempts and recovery outcomes.
- Processing time.
- Refund status, amount, reason and elapsed time.

### Step 3: PostgreSQL analysis

Created three analytical tables:

- `payment_transactions`
- `rbi_payment_frauds`
- `npci_upi_monthly`

Used SQL for KPI calculations, aggregations, trend analysis, failure analysis, refund analysis and data validation.

### Step 4: Python analysis

Used Python for data preparation, validation, statistical analysis and visualisation.

### Step 5: Power BI dashboard

Developed a five-page interactive dashboard to present operational performance and public payment ecosystem trends.

## 7. Key Metrics and Quantified Findings

### A. Payment Operations

*Source: Synthetic dataset, 100,000 transactions.*

| Metric | Result |
|---|---:|
| Total transactions | 100,000 |
| Successful transactions | 95,697 |
| Failed transactions | 2,300 |
| Pending transactions | 2,003 |
| Success rate | 95.70% |
| Failure rate | 2.30% |
| Total transaction value | ₹50,206,322.89 |

### B. Failure Trend Analysis

*Source: Synthetic dataset.*

- September 2025 recorded the highest monthly failure rate at 2.52%.
- June 2025 recorded the lowest monthly failure rate at 2.09%.
- The September failure rate was approximately 20.57% higher relative to June.
- This represents an increase of 0.43 percentage points.

The comparison identifies a period for further investigation. It does not establish the cause of the change.

### C. Retry and Recovery Analysis

*Source: Simulated retry outcomes.*

| Metric | Result |
|---|---:|
| Initially failed transactions | 6,002 |
| Transactions recovered | 3,702 |
| Unresolved failures | 2,300 |
| Retry recovery rate | 61.68% |

The simulated retry logic recovered 3,702 initially failed transactions, representing 61.68% of the initial failures.

Failure categories such as bank server timeouts, network issues and technical errors showed simulated recovery, while incorrect UPI PIN and insufficient balance failures were not recovered through the retry logic.

### D. Refund Analysis

*Source: Synthetic refund records.*

| Metric | Result |
|---|---:|
| Refund records | 4,784 |
| Refund rate | 4.78% |
| Completed refunds | 2,403 |
| Initiated refunds | 1,433 |
| Pending refunds | 948 |
| Refund completion rate | 50.23% |
| Total refund amount | ₹1,529,375.12 |

Additional findings:

- Customer requests accounted for 44.19% of refund records.
- Merchant cancellations accounted for 26.40%.
- Together, these two categories accounted for 70.59% of refund records.
- The average simulated refund elapsed time was 59.77 hours.

These findings can help identify refund categories for further investigation. The simulated elapsed times do not represent actual merchant or bank refund SLAs.

### E. UPI Ecosystem Growth

*Source: Real NPCI UPI monthly statistics, April-November 2025.*

- UPI transaction volume increased by approximately 14.38% between April and November 2025.
- October recorded the highest monthly transaction volume at 20,700.92 million.
- October also recorded the highest monthly transaction value at ₹2,727,790.68 crore.
- November transaction volume decreased by approximately 1.13% compared with October.
- November transaction value decreased by approximately 3.53% compared with October.

### F. Domestic Payment Fraud Analysis

*Source: Real RBI domestic payment fraud statistics, January-November 2025.*

- September recorded the highest fraud volume at approximately 3.03 lakh.
- July recorded the highest fraud value at ₹440.18 crore.
- August recorded the highest fraud-to-payment-value ratio at approximately 0.17 basis points.
- Fraud volume and fraud value showed a positive correlation of approximately 0.9467 across the 11 monthly observations.

The correlation is exploratory and does not establish causation. RBI fraud statistics cover domestic payment systems and must not be interpreted as UPI-specific fraud statistics.

## 8. Power BI Dashboard

The Power BI report contains five analytical pages. The screenshots below provide a static preview, while the PBIX file is available for interactive exploration in Power BI Desktop.

### Dashboard Preview

**1. Executive Overview**

![Executive Overview](powerbi/screenshots/01_executive_overview.png)

**2. Payment Operations**

![Payment Operations](powerbi/screenshots/02_payment_operations.png)

**3. Failure & Recovery**

![Failure & Recovery](powerbi/screenshots/03_failure_recovery.png)

**4. Refund Analytics**

![Refund Analytics](powerbi/screenshots/04_refund_analytics.png)

**5. India Payments Context**

![India Payments Context](powerbi/screenshots/05_india_payments_context.png)

[Download the Power BI report (.pbix)](powerbi/Payment_Operations_Analytics.pbix)

### Report Pages

**1. Executive Overview**

- Overall transaction KPIs.
- Monthly transaction trends.
- Failure reasons.
- Bank and gateway performance.

**2. Payment Operations**

- Payment method failure rates.
- Transaction volume by payment gateway.
- Transaction volume by bank.
- Transaction volume by payment method.

**3. Failure & Recovery**

- Failed transactions by reason.
- Retry attempt distribution.
- Retry recovery rate.

**4. Refund Analytics**

- Refund status distribution.
- Refund amount by reason.
- Monthly refund amount trend.
- Refund rate.

**5. India Payments Context**

- NPCI UPI transaction volume and value.
- RBI domestic payment fraud volume and value.
- Fraud-to-payment-value ratio.

## 9. Business Recommendations

Based on the analytical findings:

1. **Monitor monthly payment failures:** Investigate periods with higher failure rates and compare performance across payment methods, banks and gateways.
2. **Review retry strategies:** Evaluate retry policies for technical, network and timeout-related failures while avoiding unnecessary retries for non-retryable errors.
3. **Investigate refund drivers:** Examine customer requests and merchant cancellations, which together account for 70.59% of simulated refund records.
4. **Monitor refund completion:** Track initiated, pending and completed refunds to identify potential processing bottlenecks.
5. **Monitor payment ecosystem trends:** Use NPCI UPI statistics and RBI fraud statistics as separate sources of market and risk context.

These are analytical recommendations, not measured real-world improvements.

## 10. Data Validation and Limitations

Data validation checks include:

- Duplicate transaction identifiers.
- Missing key fields.
- Invalid transaction statuses.
- Invalid transaction amounts.
- Invalid retry attempts.
- Invalid refund records.
- Refund eligibility and amount checks.

The final dataset passed the implemented validation checks, including zero invalid refund records.

**Important limitations:**

- Transaction-level operational records are synthetic.
- Bank and gateway comparisons do not represent actual institutional performance.
- Retry recovery is generated through simulated logic.
- Processing times and refund elapsed times are simulated and should not be interpreted as actual service-level performance.
- RBI fraud statistics cover all domestic payment systems, not UPI alone.
- Correlation does not establish causation.
- Observed trends do not prove that an intervention caused an improvement or reduction.

## 11. Reproducibility

To explore the project:

1. Clone the repository.
2. Install Python dependencies required by the scripts.
3. Set up PostgreSQL.
4. Create the database and tables using `sql/01_postgresql_schema.sql`.
5. Load the SQL-ready datasets from `Data/SQL_Ready/`.
6. Execute the SQL analysis and validation scripts in the `sql/` folder.
7. Open `powerbi/Payment_Operations_Analytics.pbix` in Power BI Desktop to explore the dashboards.

The Power BI file requires Power BI Desktop on Windows for native editing.

## 12. Project Outcome

This project demonstrates an end-to-end analytics workflow covering data preparation, SQL-based analysis, KPI development, data validation, operational performance measurement, trend analysis and interactive reporting.

It focuses on translating raw data into measurable findings and actionable business recommendations while maintaining a clear distinction between real public data and simulated operational results.

---

**Project:** Digital Payment Operations Analytics | India
**Tools:** Python, PostgreSQL, Power BI, Excel, Git and GitHub
**Analysis cutoff:** 30 November 2025
**Data classification:** Real public aggregate datasets + synthetic transaction-level operational data
