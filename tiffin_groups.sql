-- Task 1: Area wise summary
SELECT area, COUNT(*) AS orders,
SUM(quantity * price_inr) AS revenue_inr,
AVG(rating) AS avg_rating
FROM tiffin_orders
GROUP BY area
ORDER BY revenue_inr DESC;

-- Task 2: Area and meal type wise summary
SELECT area, meal_type, COUNT(*) AS orders,
SUM(quantity) AS total_quantity,
ROUND(AVG(delivery_minutes), 1) AS avg_delivery_minutes
FROM tiffin_orders
GROUP BY area, meal_type
ORDER BY area, meal_type;
-- Total rows returned: 32

-- Task 3: Filter areas using HAVING
SELECT area, COUNT(*) AS orders,
AVG(delivery_minutes) AS avg_delivery
FROM tiffin_orders
GROUP BY area
HAVING COUNT(*) >= 30
AND AVG(delivery_minutes) > 43;

-- Task 4: February Area Report
SELECT area, COUNT(*) AS orders,
SUM(quantity * price_inr) AS revenue_inr
FROM tiffin_orders
WHERE order_date BETWEEN '2026-02-01' AND '2026-02-28'
GROUP BY area
HAVING SUM(quantity * price_inr) > 5000
ORDER BY revenue_inr DESC;
-- Report name: february_area_report
-- Total rows returned: 3