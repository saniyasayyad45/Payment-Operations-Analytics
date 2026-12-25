
import pandas as pd

# Load RBI workbook
file_path = "Data/Raw/PSINOVEMBER2025F3C36563A3A9490C8A780F848C96E32E.XLSX"

df = pd.read_excel(
    file_path,
    sheet_name="November 2025",
    header=None
)

# Extract 39 monthly observations, excluding the heading row
fraud_data = df.iloc[119:158, 1:6].copy()

# Rename columns
fraud_data.columns = [
    "month",
    "fraud_volume_lakh",
    "fraud_value_crore",
    "one_in_every_x",
    "fts_bps"
]

# Correct spelling in source data
fraud_data["month"] = (
    fraud_data["month"]
    .astype(str)
    .str.strip()
    .replace({"Jauuary 2025": "January 2025"})
)

# Convert month to datetime
fraud_data["month"] = pd.to_datetime(
    fraud_data["month"],
    format="%B %Y",
    errors="coerce"
)

# Convert numerical columns
numeric_columns = [
    "fraud_volume_lakh",
    "fraud_value_crore",
    "one_in_every_x"
]

for column in numeric_columns:
    fraud_data[column] = pd.to_numeric(
        fraud_data[column],
        errors="coerce"
    )

# Remove bps text and convert FTS to numeric
fraud_data["fts_bps"] = pd.to_numeric(
    fraud_data["fts_bps"]
    .astype(str)
    .str.replace("bps", "", regex=False)
    .str.strip(),
    errors="coerce"
)

# Display cleaned data
print("\nCLEANED FRAUD DATA")
print(fraud_data.to_string(index=False))

print("\nDATASET SHAPE:")
print(fraud_data.shape)

print("\nMISSING VALUES:")
print(fraud_data.isnull().sum())

print("\nDATA TYPES:")
print(fraud_data.dtypes)

# Export cleaned data
output_path = "Data/Processed/rbi_domestic_payment_frauds.csv"
fraud_data.to_csv(output_path, index=False)

print("\nCleaned dataset saved successfully!")
