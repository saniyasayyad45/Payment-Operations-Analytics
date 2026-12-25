
import pandas as pd
from pathlib import Path

# Project folders
folders = [
    Path("Data/Raw"),
    Path("Data/Processed"),
    Path("Data/Synthetic")
]

inventory = []

# Inspect CSV files in each folder
for folder in folders:
    for file_path in sorted(folder.glob("*.csv")):

        df = pd.read_csv(file_path)

        inventory.append({
            "file_name": file_path.name,
            "folder": str(folder),
            "rows": df.shape[0],
            "columns": df.shape[1],
            "missing_values": int(df.isna().sum().sum()),
            "duplicate_rows": int(df.duplicated().sum())
        })

# Create inventory DataFrame
inventory_df = pd.DataFrame(inventory)

# Display results
print("\nPROJECT DATASET INVENTORY")
print(inventory_df.to_string(index=False))

# Save inventory
output_path = Path("Data/Processed/dataset_inventory.csv")
inventory_df.to_csv(output_path, index=False)

print("\nTotal CSV files:", len(inventory_df))
print("Inventory saved:", output_path)
