
import pandas as pd

# Load V4 dataset
df = pd.read_csv(
    "Data/Synthetic/synthetic_payment_transactions_v4.csv"
)

print("\nV4 REFUND DATA VALIDATION")

# 1. Check dataset dimensions
print("\nDataset shape:", df.shape)

# 2. Check duplicate transaction IDs
duplicates = df["transaction_id"].duplicated().sum()
print("Duplicate transaction IDs:", duplicates)

# 3. Identify transactions with refunds
refund_mask = df["refund_status"] != "Not Applicable"
refunds = df[refund_mask]

print("Total refund records:", len(refunds))

# 4. Check refunds linked to successful transactions
invalid_refund_status = (
    refunds["transaction_status"] != "Success"
).sum()

print(
    "Refunds linked to non-successful transactions:",
    invalid_refund_status
)

# 5. Check refund amounts are positive
invalid_refund_amount = (
    refunds["refund_amount"] <= 0
).sum()

print("Refunds with zero or negative amount:", invalid_refund_amount)

# 6. Check refund amount does not exceed transaction amount
excess_refund = (
    refunds["refund_amount"] > refunds["amount"]
).sum()

print("Refunds exceeding transaction amount:", excess_refund)

# 7. Check non-refund transactions have zero refund amount
invalid_non_refund_amount = (
    (~refund_mask) & (df["refund_amount"] != 0)
).sum()

print(
    "Non-refund transactions with non-zero refund amount:",
    invalid_non_refund_amount
)

# 8. Check refund records have a valid reason
invalid_reasons = (
    refunds["refund_reason"].isin(["Not Applicable", ""])
).sum()

print("Refunds with missing or invalid reasons:", invalid_reasons)

# 9. Check valid refund statuses
valid_statuses = ["Initiated", "Completed", "Pending"]

invalid_statuses = (
    refunds[~refunds["refund_status"].isin(valid_statuses)]
).shape[0]

print("Refunds with invalid statuses:", invalid_statuses)

# 10. Check refund processing times
missing_refund_time = refunds["refund_time_hours"].isna().sum()

invalid_refund_time = (
    refunds["refund_time_hours"] <= 0
).sum()

print("Refunds with missing processing time:", missing_refund_time)
print("Refunds with non-positive processing time:", invalid_refund_time)

# 11. Check non-refund transactions have no refund time
invalid_non_refund_time = (
    (~refund_mask) & df["refund_time_hours"].notna()
).sum()

print(
    "Non-refund transactions with refund time:",
    invalid_non_refund_time
)

# Final validation result
checks = [
    duplicates,
    invalid_refund_status,
    invalid_refund_amount,
    excess_refund,
    invalid_non_refund_amount,
    invalid_reasons,
    invalid_statuses,
    missing_refund_time,
    invalid_refund_time,
    invalid_non_refund_time
]

if all(value == 0 for value in checks):
    print("\nVALIDATION PASSED")
else:
    print("\nVALIDATION FAILED — REVIEW THE CHECKS ABOVE")
