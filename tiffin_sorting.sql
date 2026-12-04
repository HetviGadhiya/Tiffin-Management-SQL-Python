-- Task 1: Basic Sorting

-- 1. Price: Lowest to Highest
SELECT order_id, customer_name, price_inr
FROM tiffin_orders
ORDER BY price_inr ASC;

-- 2. Price: Highest to Lowest
SELECT order_id, customer_name, price_inr
FROM tiffin_orders
ORDER BY price_inr DESC;

-- 3. Latest Orders First
SELECT order_id, customer_name, price_inr
FROM tiffin_orders
ORDER BY order_date DESC;

-- Task 2: Dispatch List

SELECT area, meal_type, delivery_minutes, order_id
FROM tiffin_orders
ORDER BY area ASC, meal_type ASC, delivery_minutes DESC;

-- Task 3: Top Records

-- 1. 10 Most Expensive Orders
SELECT order_id, customer_name, price_inr
FROM tiffin_orders
ORDER BY price_inr DESC
LIMIT 10;
-- Price range: Lowest = 246, Highest = 250

-- 2. 5 Fastest Deliveries with Rating 5
SELECT order_id, customer_name, delivery_minutes, rating
FROM tiffin_orders
WHERE rating = 5
ORDER BY delivery_minutes ASC
LIMIT 5;
-- Delivery range: Lowest = 15 minutes, Highest = 18 minutes

-- 3. 5 Most Recent Orders
SELECT order_id, customer_name, order_date
FROM tiffin_orders
ORDER BY order_date DESC
LIMIT 5;
-- Date range: Oldest = 2026-03-30, Latest = 2026-03-31

-- Task 4: Top 10 Highest Priced Orders
SELECT order_id, customer_name, price_inr AS top_price_inr
FROM tiffin_orders
ORDER BY price_inr DESC, order_id ASC
LIMIT 10;
-- Leaderboard Order IDs: 91, 120, 213, 281, 172, 269, 83, 84, 27, 177