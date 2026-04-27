-- ================================
-- 1. Create Clean Table
-- ================================
CREATE TABLE transactions_clean (
    transaction_id   VARCHAR(20),
    item             VARCHAR(50),
    quantity         INT,
    price_per_unit   DECIMAL(5,2),
    total_spent      DECIMAL(6,2),
    payment_method   VARCHAR(30),
    location         VARCHAR(30),
    transaction_date DATE
);

-- ================================
-- 2. Insert Cleaned Data
-- ================================
INSERT INTO transactions_clean
SELECT 
    transaction_id,

    NULLIF(item, '') AS item,

    CASE 
        WHEN quantity IN ('ERROR', '', 'UNKNOWN') THEN NULL
        ELSE quantity::INT
    END AS quantity,

    CASE 
        WHEN price_per_unit IN ('ERROR', '', 'UNKNOWN') THEN NULL
        ELSE price_per_unit::DECIMAL
    END AS price_per_unit,

    CASE 
        WHEN quantity IN ('ERROR', '', 'UNKNOWN') 
          OR price_per_unit IN ('ERROR', '', 'UNKNOWN')
        THEN NULL
        ELSE quantity::DECIMAL * price_per_unit::DECIMAL
    END AS total_spent,

    CASE 
        WHEN payment_method IN ('ERROR', '', 'UNKNOWN') THEN NULL
        ELSE payment_method
    END AS payment_method,

    CASE 
        WHEN location IN ('ERROR', '', 'UNKNOWN') THEN NULL
        ELSE location
    END AS location,

    CASE 
        WHEN transaction_date IN ('ERROR', '', 'UNKNOWN') THEN NULL
        ELSE transaction_date::DATE
    END AS transaction_date

FROM transactions_raw;

-- ================================
-- 3. Data Quality Check
-- ================================
SELECT 
    COUNT(*) AS total_rows,

    COUNT(*) FILTER (WHERE quantity IS NULL)        AS missing_quantity,
    COUNT(*) FILTER (WHERE price_per_unit IS NULL)  AS missing_price,
    COUNT(*) FILTER (WHERE total_spent IS NULL)     AS missing_total,
    COUNT(*) FILTER (WHERE payment_method IS NULL)  AS missing_payment,
    COUNT(*) FILTER (WHERE location IS NULL)        AS missing_location,
    COUNT(*) FILTER (WHERE transaction_date IS NULL) AS missing_date

FROM transactions_clean;

-- ================================
-- 4. Preview Data
-- ================================
SELECT * 
FROM transactions_clean;

-- ================================
-- 5. Payment Method Analysis
-- ================================
SELECT 
    payment_method,
    COUNT(*) AS total_transactions
FROM transactions_clean
GROUP BY payment_method
ORDER BY total_transactions DESC;

-- ================================
-- 6. Unique Payment Methods
-- ================================
SELECT DISTINCT payment_method
FROM transactions_clean;

-- ================================
-- 7. Payment Method (Including Missing)
-- ================================
SELECT 
    COALESCE(payment_method, 'Missing') AS payment_method,
    COUNT(*) AS total_transactions
FROM transactions_clean
GROUP BY payment_method
ORDER BY total_transactions DESC;





























































