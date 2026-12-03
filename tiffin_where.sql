-- Task 1(a): Names starting with M
-- Row count: 24
SELECT * FROM tiffin_orders
WHERE customer_name LIKE 'M%';

-- Task 1(b): Names ending with Shah
-- Row count: 43
SELECT * FROM tiffin_orders
WHERE customer_name LIKE '%Shah';

-- Task 1(c): Names starting with M and ending with Shah
-- Row count: 4
SELECT * FROM tiffin_orders
WHERE customer_name LIKE 'M%Shah';

-- Task 3(a): Delivery time greater than 45 minutes
-- Row count: 118
SELECT * FROM tiffin_orders
WHERE delivery_minutes > 45;

-- Task 3(b): Jain meals with price less than or equal to 100
-- Row count: 10
SELECT * FROM tiffin_orders
WHERE meal_type = 'Jain'
AND price_inr <= 100;

-- Task 3(c): Bopal or Satellite orders excluding Veg
-- Row count: 55
SELECT * FROM tiffin_orders
WHERE (area = 'Bopal' OR area = 'Satellite')
AND meal_type <> 'Veg';

-- Task 4(a): Orders between 1 Feb and 14 Feb with price between 100 and 180
-- Row count: 17
SELECT * FROM tiffin_orders
WHERE order_date BETWEEN '2026-02-01' AND '2026-02-14'
AND price_inr BETWEEN 100 AND 180;

-- Task 4(b): Find Jain and Diet orders from Bopal, Gota, and Naroda
-- Row count: 61
SELECT * FROM tiffin_orders
WHERE area IN ('Bopal', 'Gota', 'Naroda')
AND meal_type IN ('Jain', 'Diet');