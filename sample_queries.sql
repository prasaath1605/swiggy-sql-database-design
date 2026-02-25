-- 1. Top rated restaurants
SELECT restaurant_id, name, avg_rating
FROM Restaurants
ORDER BY avg_rating DESC
LIMIT 5;

-- 2. User order history
SELECT o.order_id, u.name, r.name AS restaurant,
       o.total_amount, o.order_status
FROM Orders o
JOIN Users u ON o.user_id = u.user_id
JOIN Restaurants r ON o.restaurant_id = r.restaurant_id;

-- 3. Revenue per restaurant
SELECT r.name, SUM(o.total_amount) AS revenue
FROM Restaurants r
JOIN Orders o ON r.restaurant_id = o.restaurant_id
WHERE o.order_status = 'Delivered'
GROUP BY r.name;

-- 4. Most popular items
SELECT m.item_name, COUNT(*) AS times_ordered
FROM Menu_Items m
JOIN Order_Items oi ON m.item_id = oi.item_id
GROUP BY m.item_name
ORDER BY times_ordered DESC;

-- 5. Delivery partner performance
SELECT dp.name, COUNT(o.order_id) AS deliveries
FROM Delivery_Partners dp
LEFT JOIN Orders o
ON dp.partner_id = o.partner_id
AND o.order_status = 'Delivered'
GROUP BY dp.name;

-- 6. Average order value
SELECT AVG(total_amount) AS avg_order_value
FROM Orders;

-- 7. Users with no orders
SELECT u.user_id, u.name
FROM Users u
LEFT JOIN Orders o ON u.user_id = o.user_id
WHERE o.order_id IS NULL;