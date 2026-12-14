/*<p>Install MySQL or PostgreSQL on your laptop (pick one and use it for the whole module), then create a database named 'kirana_db' for a fictional kirana store you name yourself. Save the commands you ran in 'kirana_setup.sql' and confirm the database exists with `SHOW DATABASES;` in MySQL or `\l` in psql. Hint: MySQL switches database with `USE kirana_db;`, while in psql you connect with `\c kirana_db`.</p>
*/
-- Kirana Store Database Setup

-- Create database
CREATE DATABASE kirana_db;

-- Show all databases
SHOW DATABASES;

-- Select database
USE kirana_db;

-- Confirm database
SELECT DATABASE();

/*<p>Create the table `products` in kirana_db with product_id as the primary key, product_name (up to 60 characters, required), category (up to 30 characters), unit_price (up to 6 digits before the decimal point and 2 after), stock_qty (whole number), expiry_date and supplier_id (whole number). Add the statement to 'kirana_setup.sql' and run it. Hint: `NOT NULL` makes a column required, and `DECIMAL(8,2)` suits money.</p>
*/


USE kirana_db;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(60) NOT NULL,
    category VARCHAR(30),
    unit_price DECIMAL(8,2),
    stock_qty INT,
    expiry_date DATE,
    supplier_id INT
);
SHOW TABLES;
DESCRIBE products;

/*<p>Create the table `suppliers` in 'kirana_setup.sql' with supplier_id as the primary key, supplier_name (required), city, credit_days and last_delivery_date, choosing a suitable data type for each. First run the statement with one comma missing and one data type misspelt (such as `VARCHR(40)`), and keep both failed attempts as commented lines above the working version, each with its exact error message beside it.</p>
*/

USE kirana_db;

-- FAILED ATTEMPT 1: Missing comma
-- CREATE TABLE suppliers (
--     supplier_id INT PRIMARY KEY,
--     supplier_name VARCHAR(40) NOT NULL
--     city VARCHAR(40),
--     credit_days INT,
--     last_delivery_date DATE
-- );
-- Error: MySQL Error 1064 (42000) - You have an error in your SQL syntax.

-- FAILED ATTEMPT 2: Misspelt data type
-- CREATE TABLE suppliers (
--     supplier_id INT PRIMARY KEY,
--     supplier_name VARCHR(40) NOT NULL,
--     city VARCHAR(40),
--     credit_days INT,
--     last_delivery_date DATE
-- );
-- Error: MySQL Error 1064 (42000) - You have an error in your SQL syntax.

-- CORRECT VERSION
CREATE TABLE suppliers (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(40) NOT NULL,
    city VARCHAR(40),
    credit_days INT,
    last_delivery_date DATE
);

DESCRIBE suppliers;

/*<p>Rebuild kirana_db from scratch by adding `DROP DATABASE IF EXISTS kirana_db;`, then your CREATE DATABASE, USE or connect line and both CREATE TABLE statements to the top of 'kirana_setup.sql', so the file runs without errors in one go. End the file with commands that list the tables and show the structure of products, such as `SHOW TABLES;` and `DESCRIBE products;` or `\dt` and `\d products`. Hint: PostgreSQL cannot drop the database you are connected to, so start the run from the default 'postgres' database.</p>
*/

-- =====================================
-- KIRANA STORE DATABASE SETUP
-- Store Name: Khushi Kirana Store
-- =====================================

-- Step 1: Drop existing database
DROP DATABASE IF EXISTS kirana_db;

-- Step 2: Create database
CREATE DATABASE kirana_db;

-- Step 3: Select database
USE kirana_db;


-- =====================================
-- Step 4: Create products table
-- =====================================

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(60) NOT NULL,
    category VARCHAR(30),
    unit_price DECIMAL(8,2),
    stock_qty INT,
    expiry_date DATE,
    supplier_id INT
);


-- =====================================
-- Step 5: Failed attempt 1
-- =====================================

-- CREATE TABLE suppliers (
--     supplier_id INT PRIMARY KEY,
--     supplier_name VARCHAR(40) NOT NULL
--     city VARCHAR(40),
--     credit_days INT,
--     last_delivery_date DATE
-- );
-- Error: 1064 - You have an error in your SQL syntax.


-- =====================================
-- Step 6: Failed attempt 2
-- =====================================

-- CREATE TABLE suppliers (
--     supplier_id INT PRIMARY KEY,
--     supplier_name VARCHR(40) NOT NULL,
--     city VARCHAR(40),
--     credit_days INT,
--     last_delivery_date DATE
-- );
-- Error: 1064 - You have an error in your SQL syntax.


-- =====================================
-- Step 7: Correct suppliers table
-- =====================================

CREATE TABLE suppliers (
    supplier_id INT PRIMARY KEY,
    supplier_name VARCHAR(40) NOT NULL,
    city VARCHAR(40),
    credit_days INT,
    last_delivery_date DATE
);


-- =====================================
-- Step 8: Show all tables
-- =====================================

SHOW TABLES;


-- =====================================
-- Step 9: Describe products table
-- =====================================

DESCRIBE products;


-- Describe suppliers table
DESCRIBE suppliers;

