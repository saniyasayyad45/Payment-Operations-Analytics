
-- =========================================================
-- DIGITAL PAYMENT OPERATIONS ANALYTICS
-- 05. BUSINESS INSIGHTS AND KPI QUERIES
-- Historical period: April-November 2025
--
-- RBI/NPCI data: Real public aggregate data
-- Payment transaction data: Synthetic
-- =========================================================


-- 1. OVERALL PAYMENT OPERATIONS KPIs
SELECT
    COUNT(*) AS total_transactions,
    COUNT(*) FILTER (
        WHERE transaction_status = 'Success'
    ) AS successful_transactions,
    COUNT(*) FILTER (
        WHERE transaction_status = 'Failed'
    ) AS failed_transactions,
    COUNT(*) FILTER (
        WHERE transaction_status = 'Pending'
    ) AS pending_transactions,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE transaction_status = 'Success'
        ) / COUNT(*), 2
    ) AS success_rate_pct,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE transaction_status = 'Failed'
        ) / COUNT(*), 2
    ) AS failure_rate_pct,

    ROUND(SUM(amount), 2) AS total_transaction_value,
    ROUND(AVG(amount), 2) AS average_transaction_value,
    ROUND(AVG(processing_time_ms), 2) AS avg_processing_time_ms

FROM payment_transactions;


-- 2. MONTHLY PAYMENT PERFORMANCE
SELECT
    TO_CHAR(DATE_TRUNC('month', transaction_date), 'Mon YYYY') AS month,
    COUNT(*) AS total_transactions,

    COUNT(*) FILTER (
        WHERE transaction_status = 'Success'
    ) AS successful_transactions,

    COUNT(*) FILTER (
        WHERE transaction_status = 'Failed'
    ) AS failed_transactions,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE transaction_status = 'Success'
        ) / COUNT(*), 2
    ) AS success_rate_pct,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE transaction_status = 'Failed'
        ) / COUNT(*), 2
    ) AS failure_rate_pct,

    ROUND(SUM(amount), 2) AS total_transaction_value

FROM payment_transactions
GROUP BY DATE_TRUNC('month', transaction_date)
ORDER BY DATE_TRUNC('month', transaction_date);


-- 3. PAYMENT METHOD PERFORMANCE
SELECT
    payment_method,
    COUNT(*) AS total_transactions,

    COUNT(*) FILTER (
        WHERE transaction_status = 'Failed'
    ) AS failed_transactions,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE transaction_status = 'Failed'
        ) / COUNT(*), 2
    ) AS failure_rate_pct,

    ROUND(SUM(amount), 2) AS total_transaction_value

FROM payment_transactions
GROUP BY payment_method
ORDER BY failure_rate_pct DESC;


-- 4. BANK-WISE PERFORMANCE
SELECT
    bank,
    COUNT(*) AS total_transactions,

    COUNT(*) FILTER (
        WHERE transaction_status = 'Failed'
    ) AS failed_transactions,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE transaction_status = 'Failed'
        ) / COUNT(*), 2
    ) AS failure_rate_pct,

    ROUND(AVG(processing_time_ms), 2) AS avg_processing_time_ms

FROM payment_transactions
GROUP BY bank
ORDER BY failure_rate_pct DESC;


-- 5. GATEWAY-WISE PERFORMANCE
SELECT
    payment_gateway,
    COUNT(*) AS total_transactions,

    COUNT(*) FILTER (
        WHERE transaction_status = 'Failed'
    ) AS failed_transactions,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE transaction_status = 'Failed'
        ) / COUNT(*), 2
    ) AS failure_rate_pct,

    ROUND(AVG(processing_time_ms), 2) AS avg_processing_time_ms

FROM payment_transactions
GROUP BY payment_gateway
ORDER BY failure_rate_pct DESC;


-- 6. FAILURE REASON ANALYSIS
SELECT
    failure_reason,
    COUNT(*) AS failed_transactions,

    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2
    ) AS share_of_failures_pct

FROM payment_transactions
WHERE transaction_status = 'Failed'
GROUP BY failure_reason
ORDER BY failed_transactions DESC;


-- 7. RETRY AND RECOVERY ANALYSIS
SELECT
    COUNT(*) FILTER (
        WHERE initial_status = 'Failed'
    ) AS initially_failed,

    COUNT(*) FILTER (
        WHERE initial_status = 'Failed'
          AND transaction_status = 'Success'
    ) AS recovered_transactions,

    COUNT(*) FILTER (
        WHERE initial_status = 'Failed'
          AND transaction_status = 'Failed'
    ) AS unresolved_failures,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE initial_status = 'Failed'
              AND transaction_status = 'Success'
        ) /
        NULLIF(
            COUNT(*) FILTER (
                WHERE initial_status = 'Failed'
            ), 0
        ), 2
    ) AS recovery_rate_pct

FROM payment_transactions;


-- 8. REFUND PERFORMANCE KPIs
SELECT
    COUNT(*) FILTER (
        WHERE refund_status IN ('Completed', 'Initiated', 'Pending')
    ) AS total_refund_records,

    COUNT(*) FILTER (
        WHERE refund_status = 'Completed'
    ) AS completed_refunds,

    COUNT(*) FILTER (
        WHERE refund_status = 'Initiated'
    ) AS initiated_refunds,

    COUNT(*) FILTER (
        WHERE refund_status = 'Pending'
    ) AS pending_refunds,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE refund_status = 'Completed'
        ) /
        NULLIF(
            COUNT(*) FILTER (
                WHERE refund_status IN ('Completed', 'Initiated', 'Pending')
            ), 0
        ), 2
    ) AS refund_completion_rate_pct,

    ROUND(
        SUM(refund_amount) FILTER (
            WHERE refund_status IN ('Completed', 'Initiated', 'Pending')
        ), 2
    ) AS total_refund_amount

FROM payment_transactions;


-- 9. REFUND REASONS
SELECT
    refund_reason,
    COUNT(*) AS refund_records,
    ROUND(SUM(refund_amount), 2) AS total_refund_amount,
    ROUND(AVG(refund_amount), 2) AS average_refund_amount

FROM payment_transactions
WHERE refund_status IN ('Completed', 'Initiated', 'Pending')
GROUP BY refund_reason
ORDER BY refund_records DESC;


-- 10. RBI DOMESTIC PAYMENT FRAUD TRENDS
SELECT
    TO_CHAR(month, 'Mon YYYY') AS month,
    fraud_volume_lakh,
    fraud_value_crore,
    fts_bps
FROM rbi_payment_frauds
WHERE month >= DATE '2025-01-01'
  AND month < DATE '2025-12-01'
ORDER BY rbi_payment_frauds.month;


-- 11. NPCI UPI MONTHLY TRENDS
SELECT
    TO_CHAR(month, 'Mon YYYY') AS month,
    banks_live,
    upi_volume_mn,
    upi_value_crore
FROM npci_upi_monthly
WHERE month >= DATE '2025-04-01'
  AND month < DATE '2025-12-01'
ORDER BY npci_upi_monthly.month;


-- 12. COMBINED RBI AND NPCI MONTHLY OVERVIEW
SELECT
    TO_CHAR(r.month, 'Mon YYYY') AS month,
    r.fraud_volume_lakh,
    r.fraud_value_crore,
    r.fts_bps,
    n.banks_live,
    n.upi_volume_mn,
    n.upi_value_crore

FROM rbi_payment_frauds AS r
INNER JOIN npci_upi_monthly AS n
    ON r.month = n.month

WHERE r.month >= DATE '2025-04-01'
  AND r.month < DATE '2025-12-01'

ORDER BY r.month;
