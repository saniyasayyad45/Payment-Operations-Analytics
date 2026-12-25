
-- Digital Payment Operations Analytics
-- PostgreSQL table schema

CREATE TABLE IF NOT EXISTS rbi_payment_frauds (
    month DATE PRIMARY KEY,
    fraud_volume_lakh NUMERIC(12,5),
    fraud_value_crore NUMERIC(14,6),
    one_in_every_x NUMERIC(14,6),
    fts_bps NUMERIC(8,3)
);

CREATE TABLE IF NOT EXISTS npci_upi_monthly (
    month DATE PRIMARY KEY,
    banks_live INTEGER,
    upi_volume_mn NUMERIC(14,2),
    upi_value_crore NUMERIC(16,2)
);

CREATE TABLE IF NOT EXISTS payment_transactions (
    transaction_id VARCHAR(20) PRIMARY KEY,
    transaction_date TIMESTAMP NOT NULL,
    amount NUMERIC(12,2) NOT NULL,
    payment_method VARCHAR(30),
    bank VARCHAR(60),
    payment_gateway VARCHAR(30),
    initial_status VARCHAR(20),
    initial_failure_reason VARCHAR(50),
    transaction_status VARCHAR(20),
    failure_reason VARCHAR(50),
    retry_attempts INTEGER,
    processing_time_ms NUMERIC(12,2),
    refund_status VARCHAR(30),
    refund_amount NUMERIC(12,2),
    refund_time_hours NUMERIC(12,4),
    refund_reason VARCHAR(50)
);
