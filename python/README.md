# Python Workflow

This folder contains the selected Python scripts for the Digital Payment Operations Analytics project.

## Execution Environment

Run all commands from the project root.

Activate the virtual environment:

    source .venv/bin/activate

Install dependencies:

    pip install -r requirements.txt

## Execution Order

### 1. Public Data Preparation

Extract RBI fraud data:

    python python/extract_rbi_fraud_data.py

Clean NPCI UPI data:

    python python/clean_npci_data.py

Combine RBI and NPCI datasets:

    python python/combine_rbi_npci_data.py

### 2. Synthetic Transaction Data

Generate V3 transaction data:

    python python/generate_synthetic_transactions.py

Validate V3:

    python python/validate_synthetic_transactions.py

### 3. Refund Data

Generate V4 refund data:

    python python/generate_refund_data.py

Validate V4:

    python python/validate_refund_data.py

### 4. SQL Dataset Preparation

Prepare SQL-ready datasets:

    python python/prepare_sql_datasets.py

Inspect SQL-ready datasets:

    python python/inspect_sql_datasets.py

### 5. Dataset Inventory

    python python/create_dataset_inventory.py

## Script Overview

| Script | Purpose |
|---|---|
| extract_rbi_fraud_data.py | Extract RBI domestic payment fraud data |
| clean_npci_data.py | Clean NPCI UPI monthly statistics |
| combine_rbi_npci_data.py | Combine RBI and NPCI monthly datasets |
| generate_synthetic_transactions.py | Generate 100,000 synthetic transactions |
| validate_synthetic_transactions.py | Validate the V3 transaction dataset |
| generate_refund_data.py | Generate simulated refund records in V4 |
| validate_refund_data.py | Validate the V4 refund dataset |
| prepare_sql_datasets.py | Prepare CSV files for PostgreSQL |
| inspect_sql_datasets.py | Inspect SQL-ready datasets |
| create_dataset_inventory.py | Generate a CSV dataset inventory |

## Data Dependencies

- RBI extraction uses the public RBI source workbook in Data/Raw/.
- NPCI cleaning uses the public NPCI source workbook in Data/Raw/.
- The combination script uses the processed RBI and NPCI CSV files.
- Refund generation uses the V3 synthetic transaction dataset.
- SQL preparation uses processed RBI data, processed NPCI data and synthetic V4 data.
- All commands must be run from the project root because scripts use relative paths.

## Data Transparency and Limitations

- RBI and NPCI datasets contain public aggregate statistics.
- Transaction-level payment, retry and refund records are synthetically generated.
- Synthetic records do not represent actual customer transactions or real bank and gateway performance.
- Random generation uses a fixed seed of 42 for reproducibility.
- The synthetic transaction period is April to November 2025.
- RBI fraud statistics cover domestic payment systems and are not limited to UPI.
- Validation scripts print checks and results in the terminal.
- Original exploratory scripts are preserved locally in python_archive/ and are excluded from the curated GitHub workflow.
