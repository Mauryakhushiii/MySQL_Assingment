-- 1<p>Create 'tiffin_sorting.sql' with three queries on `tiffin_orders` that show order_id, customer_name and price_inr, sorted by price_inr ascending, by price_inr descending, and by order_date descending. Run each one. Hint: If you missed Session 5, create `tiffin_orders` with at least 30 INSERT rows of your own before starting.</p>

-- 1. Price: Low to High

SELECT order_id, customer_name, price_inr
FROM tiffin_orders
ORDER BY price_inr ASC;


-- 2. Price: High to Low

SELECT order_id, customer_name, price_inr
FROM tiffin_orders
ORDER BY price_inr DESC;


-- 3. Latest orders first

SELECT order_id, customer_name, price_inr
FROM tiffin_orders
ORDER BY order_date DESC;

-- 2<p>Add a dispatch-list query to 'tiffin_sorting.sql' that sorts orders by area ascending, then meal_type ascending, then delivery_minutes descending, and shows area, meal_type, delivery_minutes and order_id. Run it and check that all rows of one area sit together. Constraint: Use one ORDER BY clause with three columns, not three separate queries.</p>

-- 4. Dispatch List

SELECT
    area,
    meal_type,
    delivery_minutes,
    order_id
FROM tiffin_orders
ORDER BY
    area ASC,
    meal_type ASC,
    delivery_minutes DESC;
    
-- 3 <p>Add three top-record queries to 'tiffin_sorting.sql' using ORDER BY with LIMIT: the 10 most expensive orders, the 5 fastest deliveries among orders rated 5, and the 5 most recent orders. Run them and write the lowest and highest value shown in each result as a comment. Hint: LIMIT goes after ORDER BY, and WHERE goes before it.</p>
-- 4. Top 10 Most Expensive Orders
SELECT order_id, customer_name, price_inr
FROM tiffin_orders
ORDER BY price_inr DESC
LIMIT 10;

-- 5. Top 5 Fastest Deliveries (Rating 5)
SELECT order_id, customer_name, delivery_minutes, rating
FROM tiffin_orders
WHERE rating = 5
ORDER BY delivery_minutes ASC
LIMIT 5;

-- 6. Top 5 Most Recent Orders
SELECT order_id, customer_name, order_date
FROM tiffin_orders
ORDER BY order_date DESC
LIMIT 5;

-- 4 <p>Finish 'tiffin_sorting.sql' with a leaderboard query for the 10 highest-priced orders that returns the same rows in the same order every time: sort by price_inr descending, then order_id ascending to break ties, list named columns instead of `*`, and give price_inr the alias top_price_inr. Run it twice and save the 10 order_id values as a comment.</p>
-- 7. Top 10 Highest-Priced Orders (Leaderboard)
SELECT
    order_id,
    customer_name,
    price_inr AS top_price_inr
FROM tiffin_orders
ORDER BY
    price_inr DESC,
    order_id ASC
LIMIT 10;