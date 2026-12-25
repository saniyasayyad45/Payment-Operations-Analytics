
-- ============================================================
-- DIGITAL PAYMENT OPERATIONS ANALYTICS
-- SQL Analysis | Synthetic Transaction Dataset
-- Period: April-November 2025
-- Database: payment_operations_analytics
--
-- IMPORTANT:
-- Transaction-level operational data is synthetic.
-- Do not interpret results as actual bank or gateway performance.
-- ============================================================


-- ============================================================
-- 1. TRANSACTION OVERVIEW
-- ============================================================

-- 1.1 Sample transactions
SELECT *
FROM payment_transactions
LIMIT 10;


-- 1.2 Transaction status distribution
SELECT
    transaction_status,
    COUNT(*) AS total_transactions
FROM payment_transactions
GROUP BY transaction_status
ORDER BY total_transactions DESC;


-- 1.3 Transaction status percentage
SELECT
    transaction_status,
    COUNT(*) AS total_transactions,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM payment_transactions
GROUP BY transaction_status
ORDER BY total_transactions DESC;


-- ============================================================
-- 2. PAYMENT METHOD ANALYSIS
-- ============================================================

-- 2.1 Transaction volume and value by payment method
SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    ROUND(AVG(amount), 2) AS average_transaction_value,
    ROUND(SUM(amount), 2) AS total_transaction_value
FROM payment_transactions
GROUP BY payment_method
ORDER BY total_transactions DESC;


-- 2.2 Failure rate by payment method
SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    COUNT(*) FILTER (
        WHERE transaction_status = 'Failed'
    ) AS failed_transactions,
    ROUND(
        COUNT(*) FILTER (
            WHERE transaction_status = 'Failed'
        ) * 100.0 / COUNT(*),
        2
    ) AS failure_rate_pct
FROM payment_transactions
GROUP BY payment_method
ORDER BY failure_rate_pct DESC;


-- ============================================================
-- 3. BANK AND PAYMENT GATEWAY ANALYSIS
-- ============================================================

-- 3.1 Failure rate by bank
SELECT
    bank,
    COUNT(*) AS total_transactions,
    COUNT(*) FILTER (
        WHERE transaction_status = 'Failed'
    ) AS failed_transactions,
    ROUND(
        COUNT(*) FILTER (
            WHERE transaction_status = 'Failed'
        ) * 100.0 / COUNT(*),
        2
    ) AS failure_rate_pct
FROM payment_transactions
GROUP BY bank
ORDER BY failure_rate_pct DESC;


-- 3.2 Failure rate by payment gateway
SELECT
    payment_gateway,
    COUNT(*) AS total_transactions,
    COUNT(*) FILTER (
        WHERE transaction_status = 'Failed'
    ) AS failed_transactions,
    ROUND(
        COUNT(*) FILTER (
            WHERE transaction_status = 'Failed'
        ) * 100.0 / COUNT(*),
        2
    ) AS failure_rate_pct
FROM payment_transactions
GROUP BY payment_gateway
ORDER BY failure_rate_pct DESC;


-- ============================================================
-- 4. FAILURE AND RETRY ANALYSIS
-- ============================================================

-- 4.1 Final failure reasons
SELECT
    failure_reason,
    COUNT(*) AS failed_transactions,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM payment_transactions
WHERE transaction_status = 'Failed'
GROUP BY failure_reason
ORDER BY failed_transactions DESC;


-- 4.2 Retry attempt distribution
SELECT
    retry_attempts,
    COUNT(*) AS total_transactions,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM payment_transactions
GROUP BY retry_attempts
ORDER BY retry_attempts;


-- 4.3 Retry recovery analysis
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
        COUNT(*) FILTER (
            WHERE initial_status = 'Failed'
            AND transaction_status = 'Success'
        ) * 100.0
        / NULLIF(
            COUNT(*) FILTER (
                WHERE initial_status = 'Failed'
            ), 0
        ),
        2
    ) AS recovery_rate_pct
FROM payment_transactions;


-- ============================================================
-- 5. MONTHLY TRANSACTION PERFORMANCE
-- ============================================================

-- 5.1 Monthly transaction status
SELECT
    DATE_TRUNC('month', transaction_date)::DATE AS month,
    COUNT(*) AS total_transactions,
    COUNT(*) FILTER (
        WHERE transaction_status = 'Success'
    ) AS successful_transactions,
    COUNT(*) FILTER (
        WHERE transaction_status = 'Failed'
    ) AS failed_transactions,
    COUNT(*) FILTER (
        WHERE transaction_status = 'Pending'
    ) AS pending_transactions
FROM payment_transactions
GROUP BY DATE_TRUNC('month', transaction_date)
ORDER BY month;


-- 5.2 Monthly failure rate
SELECT
    DATE_TRUNC('month', transaction_date)::DATE AS month,
    COUNT(*) AS total_transactions,
    COUNT(*) FILTER (
        WHERE transaction_status = 'Failed'
    ) AS failed_transactions,
    ROUND(
        COUNT(*) FILTER (
            WHERE transaction_status = 'Failed'
        ) * 100.0 / COUNT(*),
        2
    ) AS failure_rate_pct
FROM payment_transactions
GROUP BY DATE_TRUNC('month', transaction_date)
ORDER BY month;


-- 5.3 Monthly success rate
SELECT
    DATE_TRUNC('month', transaction_date)::DATE AS month,
    COUNT(*) AS total_transactions,
    COUNT(*) FILTER (
        WHERE transaction_status = 'Success'
    ) AS successful_transactions,
    ROUND(
        COUNT(*) FILTER (
            WHERE transaction_status = 'Success'
        ) * 100.0 / COUNT(*),
        2
    ) AS success_rate_pct
FROM payment_transactions
GROUP BY DATE_TRUNC('month', transaction_date)
ORDER BY month;


-- 5.4 Monthly transaction value
SELECT
    DATE_TRUNC('month', transaction_date)::DATE AS month,
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount), 2) AS total_transaction_value,
    ROUND(AVG(amount), 2) AS average_transaction_value
FROM payment_transactions
GROUP BY DATE_TRUNC('month', transaction_date)
ORDER BY month;


-- ============================================================
-- 6. PROCESSING TIME ANALYSIS
-- ============================================================

-- 6.1 Overall processing time statistics
SELECT
    ROUND(AVG(processing_time_ms), 2) AS average_processing_ms,
    ROUND(
        PERCENTILE_CONT(0.50)
        WITHIN GROUP (ORDER BY processing_time_ms)::NUMERIC,
        2
    ) AS median_processing_ms,
    ROUND(
        PERCENTILE_CONT(0.95)
        WITHIN GROUP (ORDER BY processing_time_ms)::NUMERIC,
        2
    ) AS p95_processing_ms,
    ROUND(MIN(processing_time_ms), 2) AS minimum_processing_ms,
    ROUND(MAX(processing_time_ms), 2) AS maximum_processing_ms
FROM payment_transactions;


-- 6.2 Monthly slow transaction analysis
-- Uses the overall P95 as the slow-transaction threshold.
WITH threshold AS (
    SELECT
        PERCENTILE_CONT(0.95)
        WITHIN GROUP (ORDER BY processing_time_ms) AS p95_ms
    FROM payment_transactions
)
SELECT
    DATE_TRUNC('month', transaction_date)::DATE AS month,
    COUNT(*) AS total_transactions,
    COUNT(*) FILTER (
        WHERE processing_time_ms > threshold.p95_ms
    ) AS slow_transactions,
    ROUND(
        COUNT(*) FILTER (
            WHERE processing_time_ms > threshold.p95_ms
        ) * 100.0 / COUNT(*),
        2
    ) AS slow_transaction_pct
FROM payment_transactions
CROSS JOIN threshold
GROUP BY DATE_TRUNC('month', transaction_date)
ORDER BY month;


-- ============================================================
-- 7. REFUND ANALYSIS
-- ============================================================

-- 7.1 Overall refund KPIs
SELECT
    COUNT(*) FILTER (
        WHERE refund_status <> 'Not Applicable'
    ) AS total_refunds,

    COUNT(*) FILTER (
        WHERE refund_status = 'Completed'
    ) AS completed_refunds,

    COUNT(*) FILTER (
        WHERE refund_status = 'Pending'
    ) AS pending_refunds,

    COUNT(*) FILTER (
        WHERE refund_status = 'Initiated'
    ) AS initiated_refunds,

    ROUND(
        COUNT(*) FILTER (
            WHERE refund_status = 'Completed'
        ) * 100.0
        / NULLIF(
            COUNT(*) FILTER (
                WHERE refund_status <> 'Not Applicable'
            ), 0
        ),
        2
    ) AS refund_completion_rate_pct,

    ROUND(
        SUM(refund_amount) FILTER (
            WHERE refund_status <> 'Not Applicable'
        ), 2
    ) AS total_refund_value
FROM payment_transactions;


-- 7.2 Refund status distribution
SELECT
    refund_status,
    COUNT(*) AS refund_records,
    ROUND(
        COUNT(*) * 100.0
        / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage,
    ROUND(SUM(refund_amount), 2) AS refund_value
FROM payment_transactions
WHERE refund_status <> 'Not Applicable'
GROUP BY refund_status
ORDER BY refund_records DESC;


-- 7.3 Refunds by reason
SELECT
    refund_reason,
    COUNT(*) AS total_refunds,
    ROUND(
        COUNT(*) * 100.0
        / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage,
    ROUND(SUM(refund_amount), 2) AS total_refund_value,
    ROUND(AVG(refund_amount), 2) AS average_refund_value
FROM payment_transactions
WHERE refund_status <> 'Not Applicable'
GROUP BY refund_reason
ORDER BY total_refunds DESC;


-- 7.4 Bank-wise refund performance
SELECT
    bank,
    COUNT(*) AS total_transactions,
    COUNT(*) FILTER (
        WHERE refund_status <> 'Not Applicable'
    ) AS total_refunds,
    ROUND(
        COUNT(*) FILTER (
            WHERE refund_status <> 'Not Applicable'
        ) * 100.0 / COUNT(*),
        2
    ) AS refund_rate_pct,
    ROUND(
        SUM(refund_amount) FILTER (
            WHERE refund_status <> 'Not Applicable'
        ), 2
    ) AS total_refund_value
FROM payment_transactions
GROUP BY bank
ORDER BY refund_rate_pct DESC;


-- 7.5 Gateway-wise refund performance
SELECT
    payment_gateway,
    COUNT(*) AS total_transactions,
    COUNT(*) FILTER (
        WHERE refund_status <> 'Not Applicable'
    ) AS total_refunds,
    ROUND(
        COUNT(*) FILTER (
            WHERE refund_status <> 'Not Applicable'
        ) * 100.0 / COUNT(*),
        2
    ) AS refund_rate_pct,
    ROUND(
        SUM(refund_amount) FILTER (
            WHERE refund_status <> 'Not Applicable'
        ), 2
    ) AS total_refund_value
FROM payment_transactions
GROUP BY payment_gateway
ORDER BY refund_rate_pct DESC;


-- 7.6 Monthly refund trends
SELECT
    DATE_TRUNC('month', transaction_date)::DATE AS month,
    COUNT(*) FILTER (
        WHERE refund_status <> 'Not Applicable'
    ) AS total_refunds,
    ROUND(
        COUNT(*) FILTER (
            WHERE refund_status <> 'Not Applicable'
        ) * 100.0 / COUNT(*),
        2
    ) AS refund_rate_pct,
    ROUND(
        SUM(refund_amount) FILTER (
            WHERE refund_status <> 'Not Applicable'
        ), 2
    ) AS total_refund_value
FROM payment_transactions
GROUP BY DATE_TRUNC('month', transaction_date)
ORDER BY month;


-- 7.7 Refund elapsed-time statistics
SELECT
    ROUND(AVG(refund_time_hours), 2) AS avg_refund_hours,
    ROUND(
        PERCENTILE_CONT(0.50)
        WITHIN GROUP (ORDER BY refund_time_hours)::NUMERIC,
        2
    ) AS median_refund_hours,
    ROUND(MIN(refund_time_hours), 2) AS min_refund_hours,
    ROUND(MAX(refund_time_hours), 2) AS max_refund_hours,
    ROUND(
        PERCENTILE_CONT(0.95)
        WITHIN GROUP (ORDER BY refund_time_hours)::NUMERIC,
        2
    ) AS p95_refund_hours
FROM payment_transactions
WHERE refund_status <> 'Not Applicable';
