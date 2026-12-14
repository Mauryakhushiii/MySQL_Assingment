/*<p>Insert your first product into `products` with an explicit column list, then add 24 more products in a single multi-row INSERT, saving everything in 'kirana_data.sql'. Use at least 5 categories (one named Oils), unit_price 10 to 400, stock_qty 0 to 200, supplier_id 1 to 6, and give exactly 4 products an expiry_date before 2026-01-01. Confirm that `SELECT COUNT(*) FROM products;` returns 25. Hint: If you missed Session 2, create `products` and `suppliers` first.</p>
*/
USE kirana_db;

INSERT INTO products
(product_id, product_name, category, unit_price, stock_qty, expiry_date, supplier_id)
VALUES
(1, 'Fortune Mustard Oil', 'Oils', 180.00, 50, '2025-06-15', 1);

INSERT INTO products
(product_id, product_name, category, unit_price, stock_qty, expiry_date, supplier_id)
VALUES
(2, 'Amul Milk', 'Dairy', 60.00, 100, '2025-12-20', 2),
(3, 'Tata Salt', 'Grocery', 25.00, 150, '2027-05-10', 3),
(4, 'Aashirvaad Atta', 'Grocery', 250.00, 40, '2027-08-15', 4),
(5, 'Parle G Biscuits', 'Snacks', 10.00, 200, '2025-10-10', 5),
(6, 'Maggi Noodles', 'Snacks', 15.00, 120, '2025-11-15', 6),
(7, 'Surf Excel', 'Household', 120.00, 60, NULL, 1),
(8, 'Dettol Soap', 'Personal Care', 45.00, 80, NULL, 2),
(9, 'Dabur Honey', 'Grocery', 180.00, 35, '2027-04-20', 3),
(10, 'Saffola Oil', 'Oils', 220.00, 45, '2027-06-10', 4),
(11, 'Amul Butter', 'Dairy', 55.00, 70, '2027-03-15', 5),
(12, 'Good Day Biscuits', 'Snacks', 30.00, 90, '2027-02-10', 6),
(13, 'Lux Soap', 'Personal Care', 35.00, 100, NULL, 1),
(14, 'Vim Bar', 'Household', 20.00, 110, NULL, 2),
(15, 'Red Label Tea', 'Grocery', 150.00, 55, '2027-09-10', 3),
(16, 'Groundnut Oil', 'Oils', 190.00, 30, '2027-10-15', 4),
(17, 'Amul Cheese', 'Dairy', 90.00, 65, '2027-01-20', 5),
(18, 'Kurkure', 'Snacks', 20.00, 130, '2027-11-10', 6),
(19, 'Colgate Toothpaste', 'Personal Care', 85.00, 75, NULL, 1),
(20, 'Harpic Cleaner', 'Household', 95.00, 40, NULL, 2),
(21, 'Moong Dal', 'Grocery', 110.00, 85, '2027-12-10', 3),
(22, 'Coconut Oil', 'Oils', 140.00, 25, '2027-05-15', 4),
(23, 'Paneer', 'Dairy', 80.00, 0, '2027-04-10', 5),
(24, 'Oreo Biscuits', 'Snacks', 40.00, 95, '2027-08-20', 6),
(25, 'Toor Dal', 'Grocery', 160.00, 50, '2027-09-15', 3);

SELECT COUNT(*) AS total_products
FROM products;
SELECT * FROM products;

/*<p>Write three UPDATE statements in 'kirana_data.sql' to prepare the store for Diwali: raise unit_price by 8% for the Oils category with `unit_price * 1.08`, set stock_qty to 100 for every product whose stock_qty is 0, and change the city of one supplier. Constraint: Every UPDATE needs a WHERE clause, and you must run a SELECT with the same WHERE first to see which rows will change.</p>
*/


INSERT INTO suppliers
(supplier_id, supplier_name, city, credit_days, last_delivery_date)
VALUES
(1, 'Amit Traders', 'Surat', 15, '2026-01-10'),
(2, 'Shree Suppliers', 'Ahmedabad', 30, '2026-02-15'),
(3, 'Krishna Agency', 'Mumbai', 10, '2026-03-20'),
(4, 'Royal Distributors', 'Delhi', 45, '2026-04-12'),
(5, 'Mohan Enterprises', 'Jaipur', 20, '2026-05-18'),
(6, 'Sai Traders', 'Surat', 0, '2026-06-25');

SELECT * FROM suppliers;
SELECT COUNT(*) AS total_suppliers
FROM suppliers;

/*<p>Write three UPDATE statements in 'kirana_data.sql' to prepare the store for Diwali: raise unit_price by 8% for the Oils category with `unit_price * 1.08`, set stock_qty to 100 for every product whose stock_qty is 0, and change the city of one supplier. Constraint: Every UPDATE needs a WHERE clause, and you must run a SELECT with the same WHERE first to see which rows will change.</p>
*/

USE kirana_db;

-- STEP 1: Check Oils products
SELECT *
FROM products
WHERE category = 'Oils';

-- Increase Oils price by 8%
UPDATE products
SET unit_price = unit_price * 1.08
WHERE category = 'Oils';


-- STEP 2: Check zero stock products
SELECT *
FROM products
WHERE stock_qty = 0;

-- Set stock quantity to 100
UPDATE products
SET stock_qty = 100
WHERE stock_qty = 0;


-- STEP 3: Check supplier city
SELECT *
FROM suppliers
WHERE supplier_id = 6;

-- Change supplier city
UPDATE suppliers
SET city = 'Vadodara'
WHERE supplier_id = 6;


-- STEP 4: Verify changes
SELECT * FROM products;
SELECT * FROM suppliers;


/*<p>Delete the 4 expired products (expiry_date before 2026-01-01) from `products`: first run a SELECT with the same WHERE and confirm it returns exactly 4 rows, then run the DELETE, then confirm that `SELECT COUNT(*) FROM products;` returns 21. Save all three statements in 'kirana_data.sql'. Hint: If MySQL safe update mode blocks the DELETE, add the key to the condition, such as `WHERE product_id > 0 AND expiry_date < '2026-01-01'`.</p>
*/
USE kirana_db;

-- Step 1: Check expired products
SELECT *
FROM products
WHERE product_id > 0
AND expiry_date < '2026-01-01';

-- Step 2: Delete expired products
DELETE FROM products
WHERE product_id > 0
AND expiry_date < '2026-01-01';

-- Step 3: Check remaining products
SELECT COUNT(*) AS total_products
FROM products;

