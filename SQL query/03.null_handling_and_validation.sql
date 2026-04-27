----------null_handling_and_validation.sql----------
-- ============================================
-- Step 1: Check data
-- ============================================
SELECT *
FROM transactions_clean;


-- ============================================
-- Step 2: Identify rows with missing prices
-- ============================================
SELECT 
    item,
    price_per_unit
FROM transactions_clean
WHERE price_per_unit IS NULL;


-- ============================================
-- Step 3: Fill missing prices based on menu
-- ============================================
UPDATE transactions_clean
SET price_per_unit = 
	CASE 
	    WHEN item = 'Coffee'   THEN 2
	    WHEN item = 'Tea'      THEN 1.5
	    WHEN item = 'Sandwich' THEN 4
	    WHEN item = 'Salad'    THEN 5
	    WHEN item = 'Cake'     THEN 3
	    WHEN item = 'Cookie'   THEN 1
	    WHEN item = 'Smoothie' THEN 4
	    WHEN item = 'Juice'    THEN 3
    ELSE price_per_unit
END
WHERE price_per_unit IS NULL;

-- ============================================
-- Step 4: Validate no NULL prices remain
-- ============================================
SELECT COUNT(*) AS remaining_nulls
FROM transactions_clean
WHERE price_per_unit IS NULL;


-- ============================================
-- Step 5: Attempt to fill missing items (version 1)
-- ============================================
UPDATE transactions_clean
SET item = 
	CASE 
	    WHEN price_per_unit = 2 THEN 'Coffee'
	    WHEN price_per_unit = 1.5 THEN 'Tea'
	    WHEN price_per_unit = 4 THEN 'Sandwich'
	    WHEN price_per_unit =  5  THEN 'Salad'
	    WHEN price_per_unit =  3   THEN 'Cake'
	    WHEN price_per_unit =  1  THEN 'Cookie'
	    WHEN price_per_unit = 4 THEN 'Smoothie'
	    WHEN price_per_unit = 3    THEN 'Juice'
    ELSE price_per_unit
END


-- ============================================
-- Step 6: Attempt to fill missing items (version 2)
-- ============================================
UPDATE transactions_clean
SET item = CASE 
    WHEN price_per_unit = 2 THEN 'Coffee'
    WHEN price_per_unit = 1.5 THEN 'Tea'
    WHEN price_per_unit = 5 THEN 'Salad'
    WHEN price_per_unit = 1 THEN 'Cookie'
    ELSE item
END

-- ============================================
-- Step 7: Count items (including NULL)
-- ============================================
SELECT 
    COALESCE(item, 'NULL') AS item,
    COUNT(*) AS count
FROM transactions_clean
GROUP BY COALESCE(item, 'NULL')
ORDER BY count DESC;

-- ============================================
-- Step 8: Inspect problematic rows
-- ============================================
SELECT *
FROM transactions_clean
WHERE COALESCE(item, 'NULL') IN ('UNKNOWN', 'ERROR', 'NULL');

-- ============================================
-- Step 9: Inspect rows with missing core values
-- ============================================
SELECT *
FROM transactions_clean
WHERE quantity IS NULL
  AND price_per_unit IS NULL
  AND total_spent IS NULL;

-- ============================================
-- Step 10: Remove unusable rows
-- ============================================
DELETE FROM transactions_clean
WHERE quantity IS NULL 
  AND price_per_unit IS NULL;

-- ============================================
-- Step 11: Recalculate total_spent where possible
-- ============================================
UPDATE transactions_clean
SET total_spent = quantity * price_per_unit
WHERE total_spent IS NULL
  AND quantity IS NOT NULL
  AND price_per_unit IS NOT NULL;

-- ============================================
-- Step 12: Validate remaining NULL totals
-- ============================================
SELECT *
FROM transactions_clean
WHERE total_spent IS NULL
  AND quantity IS NOT NULL
  AND price_per_unit IS NOT NULL;



-- ============================================
-- Step 13: create a csv file of after null
-- ============================================
copy (
    SELECT * 
    FROM transactions_clean
) 
TO 'C:\project list\cafe_sql\transactions_clean.csv' 
WITH CSV HEADER;





