CREATE DATABASE online_food_delivery;
USE online_food_delivery;

-- Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    phone VARCHAR(15)
);

-- Restaurants Table
CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(100),
    city VARCHAR(50),
    rating DECIMAL(2,1)
);

-- Menu Table
CREATE TABLE menu (
    menu_id INT PRIMARY KEY,
    restaurant_id INT,
    item_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
);

-- Orders Table
drop table if exists orders;
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    menu_id INT,
    quantity INT,
    order_date date,
    status VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (menu_id) REFERENCES menu(menu_id)
    );
 
-- Customers
INSERT INTO customers VALUES
(101,'Rahul Sharma','Hyderabad','9876543210'),
(102,'Priya Reddy','Bangalore','9876543211'),
(103,'Amit Kumar','Chennai','9876543212'),
(104,'Sneha Patel','Mumbai','9876543213'),
(105,'Kiran Rao','Hyderabad','9876543214'),
(106,'Anjali Singh','Pune','9876543215'),
(107,'Rohit Verma','Delhi','9876543216'),
(108,'Neha Gupta','Kolkata','9876543217'),
(109,'Arjun Das','Visakhapatnam','9876543218'),
(110,'Pooja Nair','Kochi','9876543219');

-- Restaurants
INSERT INTO restaurants VALUES
(201,'Spicy Hub','Hyderabad',4.5),
(202,'Pizza World','Bangalore',4.3),
(203,'Food Palace','Chennai',4.4),
(204,'Burger Point','Mumbai',4.2),
(205,'Biryani House','Hyderabad',4.8);

-- Menu
INSERT INTO menu VALUES
(301,201,'Chicken Biryani','Main Course',250.00),
(302,201,'Veg Biryani','Main Course',180.00),
(303,202,'Margherita Pizza','Pizza',299.00),
(304,202,'Veg Supreme Pizza','Pizza',399.00),
(305,203,'Fried Rice','Chinese',180.00),
(306,203,'Noodles','Chinese',170.00),
(307,204,'Veg Burger','Fast Food',120.00),
(308,204,'Chicken Burger','Fast Food',180.00),
(309,205,'Mutton Biryani','Main Course',350.00),
(310,205,'Chicken 65','Starter',220.00);
INSERT INTO orders VALUES
(401,101,301,2,'2026-07-01','delivered'),
(402,102,303,1,'2026-07-01','delivered'),
(403,103,305,3,'2026-07-02','delivered'),
(404,104,307,2,'2026-07-02','Canclled'),
(405,105,309,1,'2026-07-03','Delivered'),
(406,106,304,2,'2026-07-03','Delivered'),
(407,107,308,1,'2026-07-04','Pending'),
(408,108,306,2,'2026-07-04','Delivered'),
(409,109,302,1,'2026-07-05','Delivered'),
(410,110,310,2,'2026-07-05','Delivered'),
(411,101,303,1,'2026-07-06','Delivered'),
(412,102,309,2,'2026-07-06','Delivered'),
(413,103,307,3,'2026-07-07','Cancelled'),
(414,104,305,1,'2026-07-07','Delivered'),
(415,105,301,2,'2026-07-08','Pending'),
(416,106,310,1,'2026-07-08','Delivered'),
(417,107,304,2,'2026-07-09','Delivered'),
(418,108,308,1,'2026-07-09','Delivered'),
(419,109,306,2,'2026-07-10','Delivered'),
(420,110,309,1,'2026-07-10','Delivered');
-- 1.Display all customers
SELECT * FROM customers;

-- 2. Display all restaurants
SELECT * FROM restaurants;

-- 3. Display all menu items
SELECT * FROM menu;

-- 4. Display all orders
SELECT * FROM orders;

-- 5. Customers from Hyderabad
SELECT * FROM customers
WHERE city = 'Hyderabad';

-- 6. Restaurants with rating greater than 4.4
SELECT * FROM restaurants
WHERE rating > 4.4;

-- 7. Menu items costing more than 200
SELECT * FROM menu
WHERE price > 200;

-- 8. Total number of customers
SELECT COUNT(*) AS total_customers
FROM customers;

-- 9. Total number of orders
SELECT COUNT(*) AS total_orders
FROM orders;

-- 10. Average menu price
SELECT AVG(price) AS average_price
FROM menu;

-- 11. Highest priced menu item
SELECT * FROM menu
ORDER BY price DESC
Limit 1;
-- 16. Display customer name with order details
SELECT c.customer_name, o.order_id, o.order_date, o.status
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id;

-- 17. Display food item ordered by each customer
SELECT c.customer_name, m.item_name, o.quantity
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN menu m
ON o.menu_id = m.menu_id;

-- 18. Total revenue
SELECT SUM(m.price * o.quantity) AS total_revenue
FROM orders o
JOIN menu m
ON o.menu_id = m.menu_id
WHERE o.status = 'Delivered';

-- 19. Restaurant-wise total menu items
SELECT r.restaurant_name, COUNT(m.menu_id) AS total_menu_items
FROM restaurants r
JOIN menu m
ON r.restaurant_id = m.restaurant_id
GROUP BY r.restaurant_name;
-- 20. Category-wise average price
SELECT category, AVG(price) AS average_price
FROM menu
GROUP BY category;

-- 21. Top 5 expensive menu items
SELECT item_name, price
FROM menu
ORDER BY price DESC
LIMIT 5;

-- 22. Customer who placed the highest number of orders
SELECT c.customer_name, COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY total_orders DESC
LIMIT 1;

-- 23. Total orders by status
SELECT status, COUNT(*) AS total_orders
FROM orders
GROUP BY status;

-- 24. Restaurant with highest rating
SELECT *
FROM restaurants
ORDER BY rating DESC
LIMIT 1;

-- 25. Most expensive food item
SELECT item_name, price
FROM menu
ORDER BY price DESC
LIMIT 1;

-- 26. Customers who ordered more than once
SELECT customer_id, COUNT(*) AS order_count
FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- 27. Revenue by restaurant
SELECT r.restaurant_name,
SUM(m.price * o.quantity) AS revenue
FROM restaurants r
JOIN menu m
ON r.restaurant_id = m.restaurant_id
JOIN orders o
ON m.menu_id = o.menu_id
WHERE o.status = 'Delivered'
GROUP BY r.restaurant_name;

-- 28. Delivered orders only
SELECT *
FROM orders
WHERE status = 'Delivered';

-- 29. Pending orders only
SELECT *
FROM orders
WHERE status = 'Pending';

-- 30. Cancelled orders only
SELECT *
FROM orders
WHERE status = 'Cancelled';