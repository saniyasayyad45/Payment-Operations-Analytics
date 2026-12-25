import pandas as pd

# File path
file_path = (
    "Data/Raw/"
    "Product-Statistics-UPI-Product-statistics-upi-2025-26-Monthly.xlsx"
)

# Load Excel data
df = pd.read_excel(
    file_path,
    sheet_name="Product Statistics"
)

# Clean column names
df.columns = [
    "month",
    "banks_live",
    "upi_volume_mn",
    "upi_value_crore"
]

# Remove unwanted spaces and tabs
df["month"] = df["month"].astype(str).str.strip()

# Clean numeric columns
numeric_columns = [
    "banks_live",
    "upi_volume_mn",
    "upi_value_crore"
]

for column in numeric_columns:
    df[column] = (
        df[column]
        .astype(str)
        .str.replace(",", "", regex=False)
        .str.replace("\t", "", regex=False)
        .str.strip()
    )

    df[column] = pd.to_numeric(
        df[column],
        errors="coerce"
    )

# Convert month into datetime
df["month"] = pd.to_datetime(
    df["month"],
    format="%B-%Y",
    errors="coerce"
)

# Filter April to November 2025
df = df[
    (df["month"] >= "2025-04-01") &
    (df["month"] <= "2025-11-30")
].copy()

# Sort chronologically
df = df.sort_values("month").reset_index(drop=True)

# Display cleaned data
print("\nCLEANED NPCI UPI DATA")
print(df.to_string(index=False))

print("\nDATASET SHAPE:")
print(df.shape)

print("\nMISSING VALUES:")
print(df.isnull().sum())

print("\nDATA TYPES:")
print(df.dtypes)

# Save cleaned dataset
output_path = "Data/Processed/npci_upi_monthly_2025.csv"

df.to_csv(output_path, index=False)

print("\nNPCI dataset saved successfully!")