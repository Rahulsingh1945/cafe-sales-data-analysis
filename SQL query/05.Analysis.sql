-- =========================================
-- 1. Revenue Contribution by Each Item
-- =========================================
SELECT 
    item,
    SUM(total_spent) AS revenue_per_item,
    ROUND(
        SUM(total_spent) * 100.0 / 
        (SELECT SUM(total_spent) FROM transactions_clean),
        2
    ) AS revenue_percentage
FROM transactions_clean
WHERE item IS NOT NULL
  AND TRIM(item) NOT IN ('', 'UNKNOWN', 'ERROR', 'N/A', 'NULL')
GROUP BY item
ORDER BY revenue_per_item DESC;


-- =========================================
-- 2. Sales Performance by Day of Week
-- =========================================
SELECT 
    TRIM(TO_CHAR(transaction_date, 'Day')) AS day,
    COUNT(*) AS total_orders,
    SUM(total_spent) AS total_revenue
FROM transactions_clean
GROUP BY day
ORDER BY total_revenue DESC;


-- =========================================
-- 3. Monthly Sales Performance
-- =========================================
SELECT 
    TRIM(TO_CHAR(transaction_date, 'Month')) AS month,
    COUNT(*) AS total_orders,
    SUM(total_spent) AS total_revenue
FROM transactions_clean
GROUP BY month
ORDER BY total_revenue DESC;


-- =========================================
-- 4. Top 3 Revenue-Generating Products
-- =========================================
SELECT 
    item,
    SUM(total_spent) AS total_revenue
FROM transactions_clean
WHERE item IS NOT NULL
  AND TRIM(item) NOT IN ('UNKNOWN', 'ERROR', 'NULL')
GROUP BY item
ORDER BY total_revenue DESC
LIMIT 3;


-- =========================================
-- 5. Monthly Performance by Item (ALL IN ONE)
-- =========================================
SELECT 
    EXTRACT(MONTH FROM transaction_date) AS month_num,
    TRIM(TO_CHAR(transaction_date, 'Month')) AS month,
    LOWER(TRIM(item)) AS item,

    SUM(quantity) AS total_quantity,
    SUM(total_spent) AS total_revenue,

    ROUND(
        SUM(total_spent) * 100.0 / 
        SUM(SUM(total_spent)) OVER (PARTITION BY LOWER(TRIM(item))),
        2
    ) AS revenue_percentage

FROM transactions_clean

WHERE transaction_date IS NOT NULL
  AND quantity IS NOT NULL
  AND total_spent IS NOT NULL
  AND item IS NOT NULL
  AND TRIM(item) NOT IN ('', 'UNKNOWN', 'ERROR', 'N/A', 'NULL')

GROUP BY month_num, month, LOWER(TRIM(item))

ORDER BY item, month_num;

SELECT 
    item,
    SUM(total_spent) AS item_revenue,
    ROUND(
        (SUM(total_spent) * 100.0) / SUM(SUM(total_spent)) OVER (), 
        2
    ) AS contribution_percentage
FROM transactions_clean
WHERE item IS NOT NULL
  AND item NOT IN ('UNKNOWN', 'ERROR')
GROUP BY item
ORDER BY contribution_percentage DESC;

SELECT * FROM transactions_clean


SELECT 
    payment_method,
    SUM(total_spent) AS revenue,
    ROUND(
        (SUM(total_spent) * 100.0) / SUM(SUM(total_spent)) OVER (),
        2
    ) AS percentage_contribution
FROM transactions_clean
WHERE payment_method IS NOT NULL
  AND payment_method NOT IN ('UNKNOWN', 'ERROR')
GROUP BY payment_method
ORDER BY percentage_contribution DESC;

SELECT DISTINCT location
FROM transactions_clean;
SELECT 
    item,
    location,
    ROUND(
        (SUM(quantity) * 100.0) / 
        SUM(SUM(quantity)) OVER (PARTITION BY item),
        2
    ) AS percentage_within_item
FROM transactions_clean
WHERE item IS NOT NULL
  AND item NOT IN ('ERROR', 'UNKNOWN')
GROUP BY item, location
ORDER BY item, percentage_within_item DESC;


















