-- =====================================================================
-- FoodDelivery Database Setup
-- Run this entire script in MySQL Workbench (or `mysql -u root -p < database_setup.sql`)
-- Matches the exact table/column names used in your DAO classes.
-- =====================================================================

CREATE DATABASE IF NOT EXISTS fooddelivery;
USE fooddelivery;

-- ---------------------------------------------------------------------
-- USER TABLE
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS orderitem;
DROP TABLE IF EXISTS ordertable;
DROP TABLE IF EXISTS menu;
DROP TABLE IF EXISTS restaurant;
DROP TABLE IF EXISTS user;

CREATE TABLE user (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    name          VARCHAR(100)  NOT NULL,
    password      VARCHAR(100)  NOT NULL,
    email         VARCHAR(100)  NOT NULL UNIQUE,
    phone         VARCHAR(15)   UNIQUE,
    address       VARCHAR(255),
    role          VARCHAR(20)   DEFAULT 'CUSTOMER',
    createddate   TIMESTAMP     DEFAULT CURRENT_TIMESTAMP,
    lastlogindate TIMESTAMP     NULL
);

-- ---------------------------------------------------------------------
-- RESTAURANT TABLE
-- ---------------------------------------------------------------------
CREATE TABLE restaurant (
    restaurantId   INT AUTO_INCREMENT PRIMARY KEY,
    restaurantName VARCHAR(150) NOT NULL,
    cuisineType    VARCHAR(150),
    deliveryTime   INT,            -- minutes
    address        VARCHAR(255),
    rating         DOUBLE,
    isActive       BOOLEAN DEFAULT TRUE,
    imagePath      VARCHAR(255)
);

-- ---------------------------------------------------------------------
-- MENU TABLE
-- ---------------------------------------------------------------------
CREATE TABLE menu (
    menuId       INT AUTO_INCREMENT PRIMARY KEY,
    restaurantId INT NOT NULL,
    itemName     VARCHAR(150) NOT NULL,
    description  VARCHAR(255),
    price        DOUBLE NOT NULL,
    isAvailable  BOOLEAN DEFAULT TRUE,
    imagePath    VARCHAR(255),
    FOREIGN KEY (restaurantId) REFERENCES restaurant(restaurantId)
);

-- ---------------------------------------------------------------------
-- ORDERTABLE (orders)
-- ---------------------------------------------------------------------
CREATE TABLE ordertable (
    orderId      INT AUTO_INCREMENT PRIMARY KEY,
    userId       INT NOT NULL,
    restaurantId INT NOT NULL,
    totalAmount  DOUBLE NOT NULL,
    status       VARCHAR(30) DEFAULT 'PLACED',
    paymentMode  VARCHAR(30),
    orderDate    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (userId) REFERENCES user(id),
    FOREIGN KEY (restaurantId) REFERENCES restaurant(restaurantId)
);

-- ---------------------------------------------------------------------
-- ORDERITEM
-- ---------------------------------------------------------------------
CREATE TABLE orderitem (
    orderItemId  INT AUTO_INCREMENT PRIMARY KEY,
    orderId      INT NOT NULL,
    menuId       INT NOT NULL,
    restaurantId INT NOT NULL,
    itemName     VARCHAR(150),
    price        DOUBLE,
    quantity     INT,
    itemTotal    DOUBLE,
    FOREIGN KEY (orderId) REFERENCES ordertable(orderId),
    FOREIGN KEY (menuId) REFERENCES menu(menuId)
);

-- =====================================================================
-- SAMPLE DATA -- Swiggy/Zomato style restaurants
-- =====================================================================

INSERT INTO restaurant (restaurantName, cuisineType, deliveryTime, address, rating, isActive, imagePath) VALUES
('Spice Garden',        'North Indian, Mughlai',     35, 'MG Road, Bengaluru',        4.3, TRUE, 'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=500'),
('Pizza Paradise',      'Pizza, Italian, Fast Food', 28, 'Koramangala, Bengaluru',     4.5, TRUE, 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=500'),
('Dragon Wok',          'Chinese, Asian',            30, 'Indiranagar, Bengaluru',     4.1, TRUE, 'https://images.unsplash.com/photo-1585032226651-759b368d7246?w=500'),
('Burger Hub',          'Burgers, American, Fast Food', 22, 'HSR Layout, Bengaluru',  4.4, TRUE, 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=500'),
('South Spice',         'South Indian, Tiffins',     25, 'Jayanagar, Bengaluru',      4.6, TRUE, 'https://images.unsplash.com/photo-1630383249896-424e482df921?w=500'),
('Biryani House',       'Biryani, Hyderabadi',        32, 'Whitefield, Bengaluru',    4.2, TRUE, 'https://images.unsplash.com/photo-1631515243349-e0cb75fb8d3a?w=500');

-- Spice Garden (restaurantId = 1)
INSERT INTO menu (restaurantId, itemName, description, price, isAvailable, imagePath) VALUES
(1, 'Butter Chicken',     'Creamy tomato based curry with tender chicken',      320, TRUE,  'https://images.unsplash.com/photo-1603894584373-5ac82b2ae398?w=500'),
(1, 'Paneer Tikka',       'Char-grilled marinated cottage cheese cubes',        260, TRUE,  'https://images.unsplash.com/photo-1567188040759-fb8a883dc6d8?w=500'),
(1, 'Dal Makhani',        'Slow cooked black lentils in butter & cream',        220, TRUE,  'https://images.unsplash.com/photo-1546833999-b9f581a1996d?w=500'),
(1, 'Garlic Naan',        'Soft tandoor baked bread with garlic butter',         60, TRUE,  'https://images.unsplash.com/photo-1633945274405-b6c8069047b0?w=500');

-- Pizza Paradise (restaurantId = 2)
INSERT INTO menu (restaurantId, itemName, description, price, isAvailable, imagePath) VALUES
(2, 'Margherita Pizza',   'Classic cheese & tomato pizza',                      249, TRUE,  'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=500'),
(2, 'Farmhouse Pizza',    'Loaded with onion, capsicum, tomato & mushroom',     349, TRUE,  'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=500'),
(2, 'Garlic Breadsticks', 'Crispy breadsticks with garlic & herbs',             149, TRUE,  'https://images.unsplash.com/photo-1619531040576-f9416740661b?w=500'),
(2, 'Pepperoni Pizza',    'Spicy pepperoni with mozzarella cheese',             399, FALSE, 'https://images.unsplash.com/photo-1628840042765-356cda07504e?w=500');

-- Dragon Wok (restaurantId = 3)
INSERT INTO menu (restaurantId, itemName, description, price, isAvailable, imagePath) VALUES
(3, 'Veg Hakka Noodles',  'Stir-fried noodles with fresh vegetables',           220, TRUE,  'https://images.unsplash.com/photo-1645696301989-902e95b95c80?w=500'),
(3, 'Chilli Chicken',     'Spicy Indo-Chinese chicken stir fry',                280, TRUE,  'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=500'),
(3, 'Veg Manchurian',     'Crispy veg balls in sweet-spicy sauce',              210, TRUE,  'https://images.unsplash.com/photo-1626777552726-4a6b54c97e46?w=500'),
(3, 'Spring Rolls',       'Crispy rolls stuffed with veggies',                  180, TRUE,  'https://images.unsplash.com/photo-1548507200361-69bf8c1c9b29?w=500');

-- Burger Hub (restaurantId = 4)
INSERT INTO menu (restaurantId, itemName, description, price, isAvailable, imagePath) VALUES
(4, 'Classic Cheese Burger', 'Beef patty, cheese, lettuce & special sauce',     199, TRUE,  'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=500'),
(4, 'Crispy Chicken Burger', 'Crispy fried chicken with mayo & lettuce',        229, TRUE,  'https://images.unsplash.com/photo-1606755962773-d324e0a13086?w=500'),
(4, 'Loaded Fries',          'Fries topped with cheese & jalapenos',           160, TRUE,  'https://images.unsplash.com/photo-1630384060421-cb20d0e0649d?w=500'),
(4, 'Veggie Burger',         'Grilled veg patty with fresh veggies',           179, TRUE,  'https://images.unsplash.com/photo-1525059696034-4967a729002e?w=500');

-- South Spice (restaurantId = 5)
INSERT INTO menu (restaurantId, itemName, description, price, isAvailable, imagePath) VALUES
(5, 'Masala Dosa',        'Crispy rice crepe with spiced potato filling',       110, TRUE,  'https://images.unsplash.com/photo-1668236543090-82eba5ee5976?w=500'),
(5, 'Idli Sambar',        'Steamed rice cakes with lentil soup',                 90, TRUE,  'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?w=500'),
(5, 'Filter Coffee',      'Traditional South Indian filter coffee',              50, TRUE,  'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=500'),
(5, 'Vada',               'Crispy fried lentil donuts',                          70, TRUE,  'https://images.unsplash.com/photo-1631452180519-c014fe946bc7?w=500');

-- Biryani House (restaurantId = 6)
INSERT INTO menu (restaurantId, itemName, description, price, isAvailable, imagePath) VALUES
(6, 'Chicken Biryani',    'Aromatic basmati rice with tender chicken',          280, TRUE,  'https://images.unsplash.com/photo-1633945274405-b6c8069047b0?w=500'),
(6, 'Mutton Biryani',     'Slow cooked mutton with fragrant rice',              360, TRUE,  'https://images.unsplash.com/photo-1589302168068-964664d93dc0?w=500'),
(6, 'Veg Biryani',        'Mixed vegetables with spiced basmati rice',          220, TRUE,  'https://images.unsplash.com/photo-1599043513900-ed6fe01d3833?w=500'),
(6, 'Raita',              'Cooling yogurt side with cucumber & spices',          40, TRUE,  'https://images.unsplash.com/photo-1505253716362-afaea1d3d1af?w=500');

-- =====================================================================
-- Sample test user (password is plain text "test123" — matches your
-- current LoginServlet which compares plain text passwords)
-- =====================================================================
INSERT INTO user (name, password, email, phone, address, role, lastlogindate) VALUES
('Test User', 'test123', 'test@example.com', '9876543210', 'Bengaluru, Karnataka', 'CUSTOMER', NOW());
