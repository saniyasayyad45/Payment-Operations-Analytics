
import shutil
from pathlib import Path

# Create a folder for PostgreSQL-ready CSV files
output_folder = Path("Data/SQL_Ready")
output_folder.mkdir(parents=True, exist_ok=True)

# Select our three primary datasets
datasets = {
    "rbi_payment_frauds.csv":
        Path("Data/Processed/rbi_domestic_payment_frauds.csv"),

    "npci_upi_monthly.csv":
        Path("Data/Processed/npci_upi_monthly_2025.csv"),

    "payment_transactions.csv":
        Path("Data/Synthetic/synthetic_payment_transactions_v4.csv")
}

print("\nPREPARING SQL-READY DATASETS")

for output_name, source_path in datasets.items():

    if not source_path.exists():
        print(f"File not found: {source_path}")
        continue

    destination = output_folder / output_name

    shutil.copy2(source_path, destination)

    print(f"\nSource: {source_path}")
    print(f"Prepared: {destination}")
    print("Status: Copied successfully")

print("\nSQL-ready dataset preparation completed.")
print("Total selected datasets:", len(datasets))
