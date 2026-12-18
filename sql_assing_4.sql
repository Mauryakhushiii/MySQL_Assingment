-- 1 <p>Add two DISTINCT queries to 'kirana_select.sql': one listing the unique categories in `products` and one listing the unique category and supplier_id pairs. Write the number of rows each returned in a comment. Constraint: Do not use GROUP BY or any aggregate function; they are taught later.</p>

-- 1. List unique categories
SELECT DISTINCT category
FROM products;

-- 2. List unique category and supplier_id pairs
SELECT DISTINCT category, supplier_id
FROM products;


-- 2 <p>Add a stock-value query to 'kirana_select.sql' that returns product_name AS item, unit_price AS price_inr and unit_price * stock_qty AS stock_value_inr, limited to the first 5 rows with `LIMIT 5`. Run it and paste the 5 result rows as a comment. Constraint: Do not use WHERE, ORDER BY or aggregate functions, and keep each alias a single word with underscores.</p>

-- Stock Value Query

SELECT
    product_name AS item,
    unit_price AS price_inr,
    unit_price * stock_qty AS stock_value_inr
FROM products
LIMIT 5;
-- Output (5 result rows):
-- Yahan SQL output ki 5 rows paste karni hain.

-- 3 <p>Finish 'kirana_select.sql' with a section named common mistakes: write three broken SELECT statements on `products` (a misspelt column name, a missing comma between two columns, and a missing FROM) as commented-out lines, paste the exact error each one gave, and write a fixed working query under each. Run the whole file to confirm that only the fixed queries run.</p>

-- =================================
-- COMMON MISTAKES
-- =================================

-- 1. Misspelt column name

-- Broken query:
-- SELECT product_nam FROM products;

-- Error:
-- (Paste exact error from MySQL)

-- Fixed query:
SELECT product_name FROM products;


-- 2. Missing comma between two columns

-- Broken query:
-- SELECT product_name unit_price FROM products;

-- Error:
-- (Paste exact error from MySQL)

-- Fixed query:
SELECT product_name, unit_price
FROM products;


-- 3. Missing FROM clause

-- Broken query:
-- SELECT product_name, unit_price products;

-- Error:
-- (Paste exact error from MySQL)

-- Fixed query:
SELECT product_name, unit_price
FROM products;

-- 4 <p>Create 'kirana_select.sql' with two queries on your 21-row `products` table: one that returns all columns, and one that returns only product_name, category and unit_price. Run both and write the row count and column count each returned as a comment above it. Hint: If you missed the earlier sessions, create `products` with any 21 rows (product_id, product_name, category, unit_price, stock_qty, expiry_date, supplier_id) first.</p>

-- =====================================
-- 1. Display all columns
-- =====================================

-- Rows returned: 21
-- Columns returned: 7

SELECT *
FROM products;


-- =====================================
-- 2. Display selected columns
-- =====================================

-- Rows returned: 21
-- Columns returned: 3

SELECT product_name, category, unit_price
FROM products;
