
import pandas as pd

# Load RBI fraud KPI data
rbi = pd.read_csv(
    "Data/Processed/rbi_monthly_fraud_kpi_2025.csv"
)

# Load NPCI UPI data
npci = pd.read_csv(
    "Data/Processed/npci_upi_monthly_2025.csv"
)

# Convert month columns to datetime
rbi["month"] = pd.to_datetime(rbi["month"])
npci["month"] = pd.to_datetime(npci["month"])

# Select the required RBI columns
rbi_selected = rbi[
    [
        "month",
        "fraud_cases",
        "fraud_volume_lakh",
        "fraud_value_crore",
        "fts_bps"
    ]
].copy()

# Combine RBI and NPCI data using month
combined = pd.merge(
    rbi_selected,
    npci,
    on="month",
    how="inner",
    validate="one_to_one"
)

# Sort data chronologically
combined = combined.sort_values("month").reset_index(drop=True)

# Display combined dataset
print("\nCOMBINED RBI + NPCI MONTHLY OVERVIEW")

print(combined.to_string(index=False))

# Validate dataset
print("\nDATASET SHAPE:")
print(combined.shape)

print("\nMISSING VALUES:")
print(combined.isnull().sum())

print("\nDATA TYPES:")
print(combined.dtypes)

# Save combined dataset
output_path = "Data/Processed/combined_rbi_npci_monthly_2025.csv"

combined.to_csv(output_path, index=False)

print("\nCombined RBI + NPCI dataset saved successfully!")
