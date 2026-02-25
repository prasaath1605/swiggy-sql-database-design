TRUNCATE TABLE
Order_Items,
Payments,
Reviews,
Orders,
Menu_Items,
Delivery_Partners,
Addresses,
Restaurants,
Users
CASCADE;

-- USERS
INSERT INTO Users (user_id, phone, name, email)
VALUES
('u1','9876543210','Guru Prasaath','guru@email.com'),
('u2','9123456789','Rahul Kumar','rahul@email.com');

-- ADDRESSES
INSERT INTO Addresses (
    address_id, user_id, address_line, city,
    pincode, latitude, longitude, is_default
)
VALUES
('a1','u1','Anna Nagar','Chennai','600040',13.0827,80.2707,TRUE),
('a2','u2','BTM Layout','Bangalore','560076',12.9716,77.5946,TRUE);

-- RESTAURANTS
INSERT INTO Restaurants (
    restaurant_id, name, phone, address, city,
    latitude, longitude, avg_rating, is_active
)
VALUES
('r1','Paradise Biryani','9000000000','T Nagar','Chennai',
13.0827,80.2707,4.5,TRUE),
('r2','Pizza Hut','9000000001','MG Road','Bangalore',
12.9716,77.5946,4.2,TRUE);

-- MENU ITEMS
INSERT INTO Menu_Items (
    item_id, restaurant_id, item_name,
    category, price, is_veg, is_available
)
VALUES
('m1','r1','Chicken Biryani','Main Course',250,FALSE,TRUE),
('m2','r1','Veg Biryani','Main Course',200,TRUE,TRUE),
('m3','r2','Margherita Pizza','Main Course',300,TRUE,TRUE);

-- DELIVERY PARTNERS
INSERT INTO Delivery_Partners (
    partner_id, name, phone,
    vehicle_type, current_lat, current_lng, is_available
)
VALUES
('d1','Ravi Kumar','9000000011','Bike',13.08,80.27,TRUE),
('d2','Suresh','9000000012','Scooter',12.97,77.59,TRUE);

-- ORDERS
INSERT INTO Orders (
    order_id, user_id, restaurant_id, partner_id,
    address_id, order_status, total_amount,
    delivery_fee, payment_method, order_time, delivery_time
)
VALUES
('SWG1001','u1','r1','d1','a1',
'Delivered',450,30,'UPI',NOW(),NOW()+ INTERVAL '45 minutes'),
('SWG1002','u2','r2','d2','a2',
'Delivered',300,25,'Card',NOW(),NOW() + INTERVAL '30 minutes');

-- ORDER ITEMS
INSERT INTO Order_Items (
    order_item_id, order_id, item_id,
    quantity, price
)
VALUES
('oi1','SWG1001','m1',1,250),
('oi2','SWG1001','m2',1,200),
('oi3','SWG1002','m3',1,300);

-- REVIEWS
INSERT INTO Reviews (
    review_id, order_id, restaurant_id,
    partner_id, rating, comment
)
VALUES
('rev1','SWG1001','r1','d1',5,'Excellent food and fast delivery'),
('rev2','SWG1002','r2','d2',4,'Good pizza and quick service');

-- PAYMENTS
INSERT INTO Payments (
    payment_id, order_id, amount,
    payment_status, method, payment_time
)
VALUES
('p1','SWG1001',480,'Paid','UPI',NOW()),
('p2','SWG1002',325,'Paid','Card',NOW());


select * from orders ;