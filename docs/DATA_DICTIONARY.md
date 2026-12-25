# Data Dictionary

This document describes the columns in the three SQL-ready datasets used in the Digital Payment Operations Analytics project.

## 1. Payment Transactions

**File:** `Data/SQL_Ready/payment_transactions.csv`

**Data classification:** Synthetic transaction-level data

**Records:** 100,000

| Column | Description | Data type / Unit |
|---|---|---|
| transaction_id | Unique identifier assigned to each simulated transaction. | Identifier |
| transaction_date | Date of the simulated payment transaction. | Date |
| amount | Monetary value of the transaction. | Currency (INR) |
| payment_method | Payment method used for the transaction. | Category |
| bank | Bank associated with the simulated transaction. | Category |
| payment_gateway | Payment gateway associated with the simulated transaction. | Category |
| initial_status | Original status of the transaction before retry processing. | Category |
| initial_failure_reason | Failure reason recorded at the initial attempt. | Category |
| transaction_status | Final transaction status after the simulated retry process. | Category |
| failure_reason | Failure reason associated with the final transaction status. | Category |
| retry_attempts | Number of retry attempts made for the transaction. | Count |
| processing_time_ms | Simulated transaction processing time. | Milliseconds |
| refund_status | Status of the associated refund record. | Category |
| refund_amount | Amount associated with the refund record. | Currency (INR) |
| refund_time_hours | Simulated elapsed time associated with refund processing. | Hours |
| refund_reason | Reason assigned to the refund record. | Category |

### Important interpretation notes

- `initial_status` represents the status before retry processing.
- `transaction_status` represents the final status after simulated retry processing.
- `initial_failure_reason` preserves the original failure reason for recovery analysis.
- `failure_reason` is used to describe the final failure outcome.
- Refund fields are populated according to the synthetic refund-generation logic.
- Processing times and refund elapsed times are simulated, not actual bank or gateway service measurements.

## 2. RBI Domestic Payment Fraud Statistics

**File:** `Data/SQL_Ready/rbi_payment_frauds.csv`

**Data classification:** Real public aggregate data from the Reserve Bank of India.

**Coverage:** September 2022 to November 2025.

| Column | Description | Data type / Unit |
|---|---|---|
| month | Reporting month of the domestic payment fraud statistics. | Month |
| fraud_volume_lakh | Number of reported fraud cases expressed in lakh. | Lakh cases |
| fraud_value_crore | Reported fraud value. | INR crore |
| one_in_every_x | Frequency indicator showing one fraud for every X payment transactions, as reported or derived in the source analysis. | Ratio indicator |
| fts_bps | Fraud-to-payment-value ratio expressed in basis points. | Basis points |

### Important interpretation notes

- RBI fraud statistics cover domestic payment systems and are not limited to UPI.
- FTS is calculated as:

  `Fraud Value / Total Payment Value × 10,000`

- One basis point equals 0.01%.
- FTS is a fraud-value ratio, not a transaction failure rate.

## 3. NPCI UPI Monthly Statistics

**File:** `Data/SQL_Ready/npci_upi_monthly.csv`

**Data classification:** Real public aggregate data from the National Payments Corporation of India.

**Analysis period:** April to November 2025.

| Column | Description | Data type / Unit |
|---|---|---|
| month | Reporting month of UPI statistics. | Month |
| banks_live | Number of banks live on UPI during the reporting month. | Count |
| upi_volume_mn | Total UPI transactions processed during the month. | Million transactions |
| upi_value_crore | Total value of UPI transactions during the month. | INR crore |

## 4. Data Classification Summary

| Dataset | Source | Level of detail | Classification |
|---|---|---|---|
| Payment Transactions | Generated for this project | Transaction-level | Synthetic |
| RBI Payment Frauds | Reserve Bank of India | Monthly aggregate | Real public data |
| NPCI UPI Monthly | National Payments Corporation of India | Monthly aggregate | Real public data |

## 5. Analytical Cautions

1. Do not interpret synthetic bank or gateway performance as actual institutional performance.
2. Do not interpret simulated retry recovery as a real-world improvement.
3. Do not use RBI domestic fraud statistics as UPI-specific fraud statistics.
4. Do not treat processing time or refund elapsed time as actual service-level agreement measurements.
5. Distinguish percentage changes from percentage-point changes when comparing rates.
