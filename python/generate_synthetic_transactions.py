
import pandas as pd
import numpy as np

# 1. Set seed for reproducibility
np.random.seed(42)

# 2. Define dataset size and date range
n = 100_000

dates = pd.to_datetime(
    np.random.randint(
        pd.Timestamp("2025-04-01").value // 10**9,
        pd.Timestamp("2025-12-01").value // 10**9,
        n
    ),
    unit="s"
)

# 3. Generate transaction details
amounts = np.clip(
    np.random.lognormal(mean=5.5, sigma=1.2, size=n),
    10,
    100000
).round(2)

payment_methods = np.random.choice(
    ["UPI", "Debit Card", "Credit Card", "Net Banking", "Wallet"],
    n,
    p=[0.65, 0.12, 0.10, 0.08, 0.05]
)

banks = np.random.choice(
    [
        "SBI",
        "HDFC Bank",
        "ICICI Bank",
        "Axis Bank",
        "Kotak Mahindra Bank",
        "Punjab National Bank"
    ],
    n
)

gateways = np.random.choice(
    ["Gateway_A", "Gateway_B", "Gateway_C", "Gateway_D"],
    n
)

# 4. Generate initial transaction status
initial_status = np.random.choice(
    ["Success", "Failed", "Pending"],
    n,
    p=[0.92, 0.06, 0.02]
)

# 5. Define failure reasons
retryable_reasons = [
    "Bank Server Timeout",
    "Technical Error",
    "Network Issue"
]

non_retryable_reasons = [
    "Insufficient Balance",
    "Incorrect UPI PIN"
]

all_failure_reasons = (
    retryable_reasons + non_retryable_reasons
)

# 6. Generate initial failure reasons
initial_failure_reason = []

for status in initial_status:
    if status == "Failed":
        reason = np.random.choice(
            all_failure_reasons,
            p=[0.30, 0.25, 0.20, 0.15, 0.10]
        )
        initial_failure_reason.append(reason)
    else:
        initial_failure_reason.append(None)

# 7. Simulate retry attempts
final_status = []
failure_reason = []
retry_attempts = []

for status, reason in zip(
    initial_status,
    initial_failure_reason
):

    if status != "Failed":
        final_status.append(status)
        failure_reason.append(None)
        retry_attempts.append(0)

    elif reason in non_retryable_reasons:
        final_status.append("Failed")
        failure_reason.append(reason)
        retry_attempts.append(0)

    else:
        current_status = "Failed"
        attempts = 0

        for attempt in range(3):
            attempts += 1

            if np.random.random() < 0.45:
                current_status = "Success"
                break

        final_status.append(current_status)

        if current_status == "Failed":
            failure_reason.append(reason)
        else:
            failure_reason.append(None)

        retry_attempts.append(attempts)

# 8. Generate processing time
processing_time_ms = np.random.lognormal(
    mean=6.2,
    sigma=0.7,
    size=n
).round(2)

# 9. Keep refund fields neutral for now
refund_status = ["Not Applicable"] * n
refund_amount = [0.0] * n
refund_time_hours = [np.nan] * n

# 10. Create transaction IDs
transaction_ids = [
    f"TXN{i:07d}" for i in range(1, n + 1)
]

# 11. Build the dataset
df = pd.DataFrame({
    "transaction_id": transaction_ids,
    "transaction_date": dates,
    "amount": amounts,
    "payment_method": payment_methods,
    "bank": banks,
    "payment_gateway": gateways,
    "initial_status": initial_status,
    "initial_failure_reason": initial_failure_reason,
    "transaction_status": final_status,
    "failure_reason": failure_reason,
    "retry_attempts": retry_attempts,
    "processing_time_ms": processing_time_ms,
    "refund_status": refund_status,
    "refund_amount": refund_amount,
    "refund_time_hours": refund_time_hours
})

# 12. Export Version 3 separately
df.to_csv(
    "Data/Synthetic/synthetic_payment_transactions_v3.csv",
    index=False
)

# 13. Display summary
print("\nVERSION 3 DATASET CREATED")
print("-" * 45)

print("Dataset shape:", df.shape)

print("\nInitial status distribution:")
print(df["initial_status"].value_counts())

print("\nFinal status distribution:")
print(df["transaction_status"].value_counts())

print("\nOriginal failure reasons:")
print(df["initial_failure_reason"].value_counts())

print("\nRetry attempts:")
print(df["retry_attempts"].value_counts().sort_index())

print(
    "\nVersion 3 dataset saved successfully!"
)
