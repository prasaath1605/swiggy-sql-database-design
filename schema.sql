CREATE TABLE Users (
    user_id VARCHAR(36) PRIMARY KEY,      
    phone VARCHAR(15) UNIQUE NOT NULL,    
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT NOW()
	
);

CREATE TABLE Addresses (
    address_id VARCHAR(36) PRIMARY KEY,
    user_id VARCHAR(36) NOT NULL,
    address_line VARCHAR(200) NOT NULL,
    city VARCHAR(50) NOT NULL,
    pincode VARCHAR(10) NOT NULL,
    latitude DECIMAL(10,7),
    longitude DECIMAL(11,7),
    is_default BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
	
);
CREATE TABLE Restaurants (
    restaurant_id VARCHAR(36) PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    phone VARCHAR(15),
    address VARCHAR(200) NOT NULL,
    city VARCHAR(50) NOT NULL,
    latitude DECIMAL(10,7) NOT NULL,
    longitude DECIMAL(11,7) NOT NULL,
    avg_rating DECIMAL(2,1) DEFAULT 0.0,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE Menu_Items (
    item_id VARCHAR(36) PRIMARY KEY,
    restaurant_id VARCHAR(36) NOT NULL,
    item_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,        -- 'Starters', 'Main Course', etc.
    price DECIMAL(6,2) NOT NULL,
    is_veg BOOLEAN DEFAULT TRUE,
    is_available BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id)
);
CREATE TABLE Delivery_Partners (
    partner_id VARCHAR(36) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    vehicle_type VARCHAR(20),             -- 'Bike', 'Scooter', 'Car'
    current_lat DECIMAL(10,7),
    current_lng DECIMAL(11,7),
    is_available BOOLEAN DEFAULT TRUE
);
CREATE TABLE Orders (
    order_id VARCHAR(20) PRIMARY KEY,     -- 'SWG123456789'
    user_id VARCHAR(36) NOT NULL,
    restaurant_id VARCHAR(36) NOT NULL,
    partner_id VARCHAR(36),
    address_id VARCHAR(36) NOT NULL,
    order_status VARCHAR(20) NOT NULL,    -- 'Placed', 'Cooking', 'Out for Delivery', 'Delivered'
    total_amount DECIMAL(8,2) NOT NULL,
    delivery_fee DECIMAL(6,2) DEFAULT 0,
    payment_method VARCHAR(20),           -- 'Cash', 'UPI', 'Card'
    order_time TIMESTAMP DEFAULT NOW(),
    delivery_time TIMESTAMP ,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id),
    FOREIGN KEY (partner_id) REFERENCES Delivery_Partners(partner_id),
    FOREIGN KEY (address_id) REFERENCES Addresses(address_id)
);
CREATE TABLE Order_Items (
    order_item_id VARCHAR(36) PRIMARY KEY,
    order_id VARCHAR(20) NOT NULL,
    item_id VARCHAR(36) NOT NULL,
    quantity INT DEFAULT 1 CHECK (quantity > 0),
    price DECIMAL(6,2) NOT NULL,          -- Price at time of order
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (item_id) REFERENCES Menu_Items(item_id)
);
CREATE TABLE Reviews (
    review_id VARCHAR(36) PRIMARY KEY,
    order_id VARCHAR(20) NOT NULL,
    restaurant_id VARCHAR(36),
    partner_id VARCHAR(36),
    rating INT CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    review_date DATE DEFAULT CURRENT_DATE ,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id),
    FOREIGN KEY (partner_id) REFERENCES Delivery_Partners(partner_id)
);
CREATE TABLE Payments (
    payment_id VARCHAR(36) PRIMARY KEY,
    order_id VARCHAR(20) NOT NULL,
    amount DECIMAL(8,2) NOT NULL,
    payment_status VARCHAR(20) NOT NULL,  -- 'Pending', 'Paid', 'Failed'
    method VARCHAR(20) NOT NULL,          -- 'Cash', 'UPI', 'Card'
    payment_time TIMESTAMP DEFAULT NOW(),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);
