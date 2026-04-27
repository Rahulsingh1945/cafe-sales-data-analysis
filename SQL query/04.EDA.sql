-- =========================================
-- 1. DATE RANGE ANALYSIS
-- =========================================

SELECT 
    MIN(transaction_date) AS earliest_order,
    MAX(transaction_date) AS latest_order
FROM transactions_clean;


-- =========================================
-- 2. DATA PREVIEW
-- =========================================

SELECT * 
FROM transactions_clean;


-- =========================================
-- 3. UNIQUE ITEMS (CLEANED)
-- =========================================

SELECT DISTINCT item
FROM transactions_clean
WHERE item IS NOT NULL
  AND item NOT IN ('UNKNOWN', 'ERROR');


-- =========================================
-- 4. TOTAL REVENUE
-- =========================================

SELECT 
    SUM(total_spent) AS total_revenue
FROM transactions_clean;


-- =========================================
-- 5. REVENUE BY ITEM
-- =========================================

SELECT 
    item,
    SUM(total_spent) AS revenue_per_item
FROM transactions_clean
WHERE item IS NOT NULL
  AND item NOT IN ('UNKNOWN', 'ERROR')
GROUP BY item
ORDER BY revenue_per_item DESC;


-- =========================================
-- 6. TOTAL UNITS SOLD BY ITEM
-- =========================================

SELECT 
    item,
    SUM(quantity) AS total_units_sold
FROM transactions_clean
WHERE item IS NOT NULL
  AND item NOT IN ('UNKNOWN', 'ERROR')
GROUP BY item
ORDER BY total_units_sold DESC;


-- =========================================
-- 7. LOCATION DISTRIBUTION (DATA QUALITY CHECK)
-- =========================================

SELECT 
    COALESCE(location, 'Unknown') AS location,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage
FROM transactions_clean
GROUP BY COALESCE(location, 'Unknown')
ORDER BY percentage DESC;