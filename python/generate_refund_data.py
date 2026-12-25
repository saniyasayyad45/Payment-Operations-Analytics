
import pandas as pd
import numpy as np

# Set seed for reproducibility
np.random.seed(42)

# Load V3 dataset
df = pd.read_csv(
    "Data/Synthetic/synthetic_payment_transactions_v3.csv"
)

# Reset existing refund fields
df["refund_status"] = "Not Applicable"
df["refund_amount"] = 0.0
df["refund_time_hours"] = np.nan

# Add a refund reason field
df["refund_reason"] = "Not Applicable"

# Only successful transactions are eligible for refunds
successful_indices = df.index[
    df["transaction_status"] == "Success"
]

# Select 5% of successful transactions for refund activity
refund_count = int(len(successful_indices) * 0.05)

refund_indices = np.random.choice(
    successful_indices,
    size=refund_count,
    replace=False
)

# Assign refund statuses
refund_statuses = np.random.choice(
    ["Initiated", "Completed", "Pending"],
    size=refund_count,
    p=[0.30, 0.50, 0.20]
)

df.loc[refund_indices, "refund_status"] = refund_statuses

# Assign refund reasons
refund_reasons = np.random.choice(
    [
        "Customer Request",
        "Duplicate Transaction",
        "Merchant Cancellation",
        "Service Issue"
    ],
    size=refund_count,
    p=[0.45, 0.15, 0.25, 0.15]
)

df.loc[refund_indices, "refund_reason"] = refund_reasons

# Generate partial or full refund amounts
refund_amounts = (
    df.loc[refund_indices, "amount"].values
    * np.random.uniform(0.25, 1.00, size=refund_count)
)

df.loc[refund_indices, "refund_amount"] = refund_amounts

# Generate refund processing or elapsed time in hours
refund_times = np.random.uniform(
    0.5, 120, size=refund_count
)

df.loc[refund_indices, "refund_time_hours"] = refund_times

# Save V4 dataset separately
output_path = (
    "Data/Synthetic/synthetic_payment_transactions_v4.csv"
)

df.to_csv(output_path, index=False)

print("\nV4 REFUND DATA GENERATION SUMMARY")
print("Total transactions:", len(df))
print("\nRefund status distribution:")
print(df["refund_status"].value_counts())

print("\nRefund reason distribution:")
print(df["refund_reason"].value_counts())

print("\nTotal refund records:", refund_count)
print(
    "Total refund amount: ₹",
    round(df["refund_amount"].sum(), 2)
)

print("\nFile saved:", output_path)
