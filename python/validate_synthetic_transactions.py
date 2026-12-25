
import pandas as pd

# 1. Load Version 3
df = pd.read_csv(
    "Data/Synthetic/synthetic_payment_transactions_v3.csv"
)

print("\nVERSION 3 DATA VALIDATION")
print("-" * 50)

# 2. Check dataset dimensions
print("Dataset shape:", df.shape)

# 3. Check duplicate transaction IDs
print(
    "Duplicate transaction IDs:",
    df["transaction_id"].duplicated().sum()
)

# 4. Check initial failures missing original reasons
missing_initial_reason = df[
    (df["initial_status"] == "Failed")
    & (df["initial_failure_reason"].isna())
]

print(
    "Initial failures missing original reason:",
    len(missing_initial_reason)
)

# 5. Check recovered transactions
recovered = df[
    (df["initial_status"] == "Failed")
    & (df["transaction_status"] == "Success")
]

print("Recovered transactions:", len(recovered))

# 6. Check recovered transactions retaining original reason
recovered_missing_reason = recovered[
    recovered["initial_failure_reason"].isna()
]

print(
    "Recovered transactions missing original reason:",
    len(recovered_missing_reason)
)

# 7. Check successful initial transactions receiving retries
invalid_retries = df[
    (df["initial_status"] == "Success")
    & (df["retry_attempts"] > 0)
]

print(
    "Initially successful transactions with retries:",
    len(invalid_retries)
)

# 8. Check non-retryable failures receiving retries
non_retryable = [
    "Insufficient Balance",
    "Incorrect UPI PIN"
]

invalid_non_retryable = df[
    (df["initial_failure_reason"].isin(non_retryable))
    & (df["retry_attempts"] > 0)
]

print(
    "Non-retryable transactions receiving retries:",
    len(invalid_non_retryable)
)

# 9. Check retry limits
print(
    "Maximum retry attempts:",
    df["retry_attempts"].max()
)

print(
    "Transactions with negative retries:",
    (df["retry_attempts"] < 0).sum()
)

# 10. Check final successful transactions retaining a failure reason
invalid_success_reason = df[
    (df["transaction_status"] == "Success")
    & (df["failure_reason"].notna())
]

print(
    "Final successful transactions with failure reason:",
    len(invalid_success_reason)
)

print("\nValidation completed!")
