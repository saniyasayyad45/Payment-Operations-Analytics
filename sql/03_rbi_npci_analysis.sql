
-- ============================================================
-- DIGITAL PAYMENT OPERATIONS ANALYTICS
-- RBI AND NPCI PUBLIC DATA ANALYSIS
-- Period: April-November 2025
-- Sources: RBI and NPCI
-- ============================================================


-- ============================================================
-- 1. RBI: MONTHLY DOMESTIC PAYMENT FRAUD TRENDS
-- ============================================================

SELECT
    TO_CHAR(month, 'Mon YYYY') AS month,
    fraud_volume_lakh,
    fraud_value_crore,
    one_in_every_x,
    fts_bps
FROM rbi_payment_frauds
WHERE month >= DATE '2025-04-01'
  AND month < DATE '2025-12-01'
ORDER BY rbi_payment_frauds.month;


-- ============================================================
-- 2. RBI: FRAUD VALUE PER CASE
-- ============================================================

SELECT
    TO_CHAR(month, 'Mon YYYY') AS month,
    ROUND(fraud_volume_lakh, 2) AS fraud_volume_lakh,
    ROUND(fraud_value_crore, 2) AS fraud_value_crore,
    ROUND(
        fraud_value_crore * 10000000
        / NULLIF(fraud_volume_lakh * 100000, 0),
        2
    ) AS avg_fraud_value_per_case_rupees,
    fts_bps
FROM rbi_payment_frauds
WHERE month >= DATE '2025-04-01'
  AND month < DATE '2025-12-01'
ORDER BY rbi_payment_frauds.month;


-- ============================================================
-- 3. RBI: HIGHEST FRAUD VALUE MONTH
-- ============================================================

SELECT
    TO_CHAR(month, 'Mon YYYY') AS month,
    fraud_volume_lakh,
    fraud_value_crore,
    fts_bps
FROM rbi_payment_frauds
WHERE month >= DATE '2025-04-01'
  AND month < DATE '2025-12-01'
ORDER BY fraud_value_crore DESC
LIMIT 1;


-- ============================================================
-- 4. RBI: HIGHEST FRAUD VOLUME MONTH
-- ============================================================

SELECT
    TO_CHAR(month, 'Mon YYYY') AS month,
    fraud_volume_lakh,
    fraud_value_crore,
    fts_bps
FROM rbi_payment_frauds
WHERE month >= DATE '2025-04-01'
  AND month < DATE '2025-12-01'
ORDER BY fraud_volume_lakh DESC
LIMIT 1;



-- ============================================================
-- NPCI: UPI MONTHLY TRANSACTION ANALYSIS
-- Period: April-November 2025
-- ============================================================

-- 5. NPCI: MONTHLY UPI TRANSACTION TRENDS

SELECT
    TO_CHAR(month, 'Mon YYYY') AS month,
    banks_live,
    upi_volume_mn,
    upi_value_crore
FROM npci_upi_monthly
WHERE month >= DATE '2025-04-01'
  AND month < DATE '2025-12-01'
ORDER BY npci_upi_monthly.month;


-- 6. NPCI: MONTH WITH HIGHEST UPI TRANSACTION VOLUME

SELECT
    TO_CHAR(month, 'Mon YYYY') AS month,
    upi_volume_mn,
    upi_value_crore
FROM npci_upi_monthly
WHERE month >= DATE '2025-04-01'
  AND month < DATE '2025-12-01'
ORDER BY upi_volume_mn DESC
LIMIT 1;


-- 7. NPCI: MONTH WITH HIGHEST UPI TRANSACTION VALUE

SELECT
    TO_CHAR(month, 'Mon YYYY') AS month,
    upi_volume_mn,
    upi_value_crore
FROM npci_upi_monthly
WHERE month >= DATE '2025-04-01'
  AND month < DATE '2025-12-01'
ORDER BY upi_value_crore DESC
LIMIT 1;


-- 8. NPCI: MONTH-OVER-MONTH UPI GROWTH

SELECT
    TO_CHAR(month, 'Mon YYYY') AS month,
    upi_volume_mn,
    ROUND(
        (upi_volume_mn - LAG(upi_volume_mn) OVER (ORDER BY month))
        / NULLIF(LAG(upi_volume_mn) OVER (ORDER BY month), 0) * 100,
        2
    ) AS volume_growth_pct,
    upi_value_crore,
    ROUND(
        (upi_value_crore - LAG(upi_value_crore) OVER (ORDER BY month))
        / NULLIF(LAG(upi_value_crore) OVER (ORDER BY month), 0) * 100,
        2
    ) AS value_growth_pct
FROM npci_upi_monthly
WHERE month >= DATE '2025-04-01'
  AND month < DATE '2025-12-01'
ORDER BY npci_upi_monthly.month;;


-- ============================================================
-- COMBINED RBI AND NPCI MONTHLY ANALYSIS
-- Period: April-November 2025
-- ============================================================

-- 9. COMBINE DOMESTIC PAYMENT FRAUD AND UPI TRENDS

SELECT
    TO_CHAR(r.month, 'Mon YYYY') AS month,

    -- RBI fraud indicators
    r.fraud_volume_lakh,
    r.fraud_value_crore,
    r.fts_bps,

    -- NPCI UPI indicators
    n.banks_live,
    n.upi_volume_mn,
    n.upi_value_crore

FROM rbi_payment_frauds AS r

INNER JOIN npci_upi_monthly AS n
    ON r.month = n.month

WHERE r.month >= DATE '2025-04-01'
  AND r.month < DATE '2025-12-01'

ORDER BY r.month;
