-- 1 <p>Finish 'tiffin_where.sql' with three LIKE queries on customer_name: names starting with M, names ending with Shah, and names that start with M and end with Shah, each with its row count in a comment. Check that the third count is not larger than the other two, then run the whole file top to bottom. Constraint: Use only the % wildcard, and write patterns with a capital first letter so MySQL and PostgreSQL agree.</p>

-- =====================================
-- 1. Names starting with M
-- =====================================
use mydb1;
SELECT *
FROM customers
WHERE customername LIKE 'M%';
select * from customers;
-- Rows returned: (Actual count)


-- =====================================
-- 2. Names ending with Shah
-- =====================================

SELECT *
FROM customers
WHERE customername LIKE '%Shah';

-- Rows returned: (Actual count)


-- =====================================
-- 3. Names starting with M and ending with Shah
-- =====================================

SELECT *
FROM customers
WHERE customername LIKE 'M%Shah';

-- Rows returned: (Actual count)

-- 2 <p>Write 'make_tiffin_seed.py' using `random.seed(42)` to write 'tiffin_seed.sql' for a fictional Ahmedabad tiffin service: CREATE TABLE `tiffin_orders` (order_id, customer_name, area, meal_type, quantity, price_inr, order_date, delivery_minutes, rating) plus 300 INSERT rows. Use 8 areas (including Bopal, Satellite, Gota, Naroda), meal_type Veg, Jain, Diet or Regular, quantity 1 to 5, price_inr 60 to 250, dates in Jan to Mar 2026, delivery_minutes 15 to 70, rating 1 to 5, and 12 first names with 6 surnames (one is Shah). Run it in a new database 'tiffin_db'. Hint: `source` in mysql, `\i` in psql.</p>

CREATE DATABASE tiffin_db;

USE tiffin_db;
CREATE TABLE tiffin_orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    area VARCHAR(50),
    meal_type VARCHAR(20),
    quantity INT,
    price_inr DECIMAL(10,2),
    order_date DATE,
    delivery_minutes INT,
    rating INT
);
DESC tiffin_orders;
INSERT INTO tiffin_orders
(order_id, customer_name, area, meal_type, quantity,
 price_inr, order_date, delivery_minutes, rating)
VALUES
(1, 'Aarav Shah', 'Bopal', 'Veg', 2, 120, '2026-01-05', 30, 5),
(2, 'Priya Patel', 'Satellite', 'Jain', 1, 150, '2026-01-10', 25, 4),
(3, 'Rahul Mehta', 'Gota', 'Diet', 3, 180, '2026-02-15', 40, 5),
(4, 'Neha Sharma', 'Naroda', 'Regular', 2, 100, '2026-02-20', 35, 3),
(5, 'Amit Gupta', 'Paldi', 'Veg', 4, 200, '2026-03-12', 45, 4);
SELECT * FROM tiffin_orders;


SELECT n.order_id
FROM (
    SELECT 6 AS order_id
    UNION ALL SELECT 7
    UNION ALL SELECT 8
    UNION ALL SELECT 9
    UNION ALL SELECT 10
) AS n
LEFT JOIN tiffin_orders t
ON n.order_id = t.order_id
WHERE t.order_id IS NULL;

SELECT
    COUNT(*) AS total_rows,
    MIN(order_id) AS first_id,
    MAX(order_id) AS last_id
FROM tiffin_orders;

SELECT COUNT(*) AS total_orders
FROM tiffin_orders;

-- 3 <p>Create 'tiffin_where.sql' with three queries on `tiffin_orders`: orders with delivery_minutes above 45, Jain meals priced at 100 or less, and orders from Bopal or Satellite that are not Veg. Run each and write its row count in a comment. Constraint: Put brackets around the OR condition and use `<>` for not equal.</p>


SELECT *
FROM tiffin_orders
WHERE delivery_minutes > 45;

SELECT *
FROM tiffin_orders
WHERE meal_type = 'Jain'
AND price_inr <= 100;

SELECT *
FROM tiffin_orders
WHERE (area = 'Bopal' OR area = 'Satellite')
AND meal_type <> 'Veg';

-- 4 <p>Add two queries to 'tiffin_where.sql': orders dated between 2026-02-01 and 2026-02-14 with price_inr between 100 and 180 using BETWEEN, and orders from Bopal, Gota or Naroda with meal_type Jain or Diet using IN. Write each row count in a comment. Hint: BETWEEN includes both end values, and dates are written like '2026-02-01'.</p>
SELECT *
FROM tiffin_orders
WHERE order_date BETWEEN '2026-02-01' AND '2026-02-14'
AND price_inr BETWEEN 100 AND 180;

SELECT *
FROM tiffin_orders
WHERE area IN ('Bopal', 'Gota', 'Naroda')
AND meal_type IN ('Jain', 'Diet');

