
import pandas as pd
from pathlib import Path

folder = Path("Data/SQL_Ready")

files = [
    "rbi_payment_frauds.csv",
    "npci_upi_monthly.csv",
    "payment_transactions.csv"
]

for file in files:

    path = folder / file
    df = pd.read_csv(path)

    print("\n" + "=" * 65)
    print("FILE:", file)
    print("=" * 65)

    print("\nShape:")
    print(df.shape)

    print("\nColumn names and data types:")
    print(df.dtypes)

    print("\nMissing values:")
    print(df.isnull().sum())

    print("\nDuplicate rows:")
    print(df.duplicated().sum())

    print("\nFirst 5 records:")
    print(df.head().to_string(index=False))

print("\nSQL DATASET INSPECTION COMPLETED")
