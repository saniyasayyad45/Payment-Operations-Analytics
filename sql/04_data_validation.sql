
-- ============================================================
-- DIGITAL PAYMENT OPERATIONS ANALYTICS
-- FINAL DATABASE VALIDATION
-- ============================================================

-- 1. VERIFY ROW COUNTS

SELECT 'RBI Fraud Data' AS dataset, COUNT(*) AS total_rows
FROM rbi_payment_frauds

UNION ALL

SELECT 'NPCI UPI Data', COUNT(*)
FROM npci_upi_monthly

UNION ALL

SELECT 'Payment Transactions', COUNT(*)
FROM payment_transactions;


-- 2. CHECK DUPLICATE TRANSACTION IDs

SELECT
    transaction_id,
    COUNT(*) AS duplicate_count
FROM payment_transactions
GROUP BY transaction_id
HAVING COUNT(*) > 1;


-- 3. CHECK MISSING VALUES IN IMPORTANT FIELDS

SELECT
    COUNT(*) FILTER (WHERE transaction_id IS NULL) AS missing_transaction_id,
    COUNT(*) FILTER (WHERE transaction_date IS NULL) AS missing_transaction_date,
    COUNT(*) FILTER (WHERE amount IS NULL) AS missing_amount,
    COUNT(*) FILTER (WHERE transaction_status IS NULL) AS missing_status,
    COUNT(*) FILTER (WHERE payment_method IS NULL) AS missing_payment_method
FROM payment_transactions;


-- 4. CHECK INVALID TRANSACTION STATUSES

SELECT
    transaction_status,
    COUNT(*) AS total_records
FROM payment_transactions
WHERE transaction_status NOT IN ('Success', 'Failed', 'Pending')
   OR transaction_status IS NULL
GROUP BY transaction_status;


-- 5. CHECK INVALID TRANSACTION AMOUNTS

SELECT COUNT(*) AS invalid_amount_records
FROM payment_transactions
WHERE amount <= 0;


-- 6. CHECK REFUND CONSISTENCY
SELECT COUNT(*) AS invalid_refund_records
FROM payment_transactions
WHERE
    (
        refund_status IN ('Completed', 'Initiated', 'Pending')
        AND (
            transaction_status <> 'Success'
            OR refund_amount IS NULL
            OR refund_amount <= 0
            OR refund_reason IS NULL
            OR refund_reason = 'Not Applicable'
        )
    )
    OR
    (
        refund_status = 'Not Applicable'
        AND (
            refund_amount <> 0
            OR refund_reason <> 'Not Applicable'
            OR refund_time_hours IS NOT NULL
        )
    )
    OR refund_status IS NULL
    OR refund_status NOT IN ('Completed', 'Initiated', 'Pending', 'Not Applicable');

-- 7. CHECK REFUND AMOUNT DOES NOT EXCEED TRANSACTION AMOUNT

SELECT COUNT(*) AS excessive_refund_records
FROM payment_transactions
WHERE refund_amount > amount;


-- 8. CHECK RETRY ATTEMPTS

SELECT COUNT(*) AS invalid_retry_records
FROM payment_transactions
WHERE retry_attempts < 0
   OR retry_attempts > 3;


-- 9. VERIFY REFUND TOTALS

SELECT
    COUNT(*) FILTER (
        WHERE refund_status IN ('Completed', 'Initiated', 'Pending')
    ) AS total_refund_records,

    COUNT(*) FILTER (
        WHERE refund_status = 'Completed'
    ) AS completed_refunds,

    COUNT(*) FILTER (
        WHERE refund_status = 'Pending'
    ) AS pending_refunds,

    COUNT(*) FILTER (
        WHERE refund_status = 'Initiated'
    ) AS initiated_refunds,

    ROUND(SUM(refund_amount), 2) AS total_refund_amount
FROM payment_transactions;
