CREATE DATABASE RetailAnalyticsDB;

USE RetailAnalyticsDB;

CREATE TABLE items
(
item_id INT PRIMARY KEY AUTO_INCREMENT,

item_name VARCHAR(100),

category VARCHAR(50),

brand VARCHAR(50),

purchase_price DECIMAL(10,2),

selling_price DECIMAL(10,2),

stock_quantity INT,

supplier_name VARCHAR(100)
);

INSERT INTO items
(item_name,category,brand,purchase_price,selling_price,stock_quantity,supplier_name)

VALUES

('Laptop','Electronics','HP',45000,52000,40,'ABC Traders'),

('Mobile','Electronics','Samsung',18000,22000,80,'XYZ Electronics'),

('Refrigerator','Electronics','LG',28000,34000,25,'Cool Appliances'),

('Office Chair','Furniture','Nilkamal',2200,3500,100,'Furniture World'),

('Dining Table','Furniture','Godrej',12000,17000,30,'Furniture World'),

('Rice 10kg','Grocery','India Gate',700,900,250,'Fresh Foods'),

('Cooking Oil','Grocery','Fortune',120,170,300,'Fresh Foods'),

('T-Shirt','Clothing','Levis',500,900,150,'Fashion Hub');

CREATE TABLE orders
(
order_id INT PRIMARY KEY AUTO_INCREMENT,

order_date DATE,

customer_name VARCHAR(100),

city VARCHAR(50),

payment_mode VARCHAR(30),

quantity INT,

item_id INT,

FOREIGN KEY(item_id)
REFERENCES items(item_id)
);

INSERT INTO orders
(order_date,customer_name,city,payment_mode,quantity,item_id)

VALUES

('2026-01-02','Rahul','Delhi','UPI',2,2),

('2026-01-03','Priya','Noida','Cash',1,1),

('2026-01-05','Amit','Delhi','Card',3,6),

('2026-01-07','Neha','Mumbai','UPI',1,3),

('2026-01-09','Rohit','Pune','Card',2,4),

('2026-01-10','Pooja','Delhi','Cash',5,7),

('2026-01-12','Ankit','Jaipur','UPI',2,8),

('2026-01-14','Komal','Delhi','Card',1,5),

('2026-01-16','Mohit','Noida','UPI',2,2),

('2026-01-18','Nisha','Lucknow','Cash',1,1);

SELECT * FROM items;
SELECT * FROM orders;
SELECT *
FROM items
WHERE category = 'Electronics';

SELECT  *
FROM orders 
 where city = 'Delhi';

SELECT *
FROM items
WHERE purchase_price > 2000;
SELECT *
FROM orders
WHERE payment_mode = 'UPI';

SELECT *
FROM items
WHERE selling_price > 20000;


SELECT DISTINCT city
FROM orders;

SELECT *
FROM items
ORDER BY selling_price DESC;

SELECT *
FROM items
ORDER BY selling_price DESC
LIMIT 5;

SELECT
o.customer_name,
i.item_name,
o.quantity
FROM orders o
INNER JOIN items i
ON o.item_id = i.item_id;

SELECT
o.customer_name,
i.category
FROM orders o
INNER JOIN items i
ON o.item_id = i.item_id;

SELECT
i.brand,
o.quantity
FROM orders o
INNER JOIN items i
ON o.item_id = i.item_id;


SELECT
o.customer_name,
i.item_name,
i.selling_price
FROM orders o
INNER JOIN items i
ON o.item_id = i.item_id;

-- Display supplier name with customer.
SELECT
o.customer_name,
i.supplier_name
FROM orders o
INNER JOIN items i
ON o.item_id = i.item_id;

-- GROUP BY
-- Product-wise quantity sold.
SELECT
i.item_name,
SUM(o.quantity) AS Total_Quantity
FROM orders o
INNER JOIN items i
ON o.item_id = i.item_id
GROUP BY i.item_name;

-- Category-wise sales quantity.
SELECT
i.category,
SUM(o.quantity) AS Total_Quantity
FROM orders o
INNER JOIN items i
ON o.item_id = i.item_id
GROUP BY i.category;

-- Brand-wise quantity sold.
SELECT
i.brand,
SUM(o.quantity) AS Total_Quantity
FROM orders o
INNER JOIN items i
ON o.item_id = i.item_id
GROUP BY i.brand;

-- Supplier-wise sales.
SELECT
i.supplier_name,
SUM(o.quantity) AS Total_Sales
FROM orders o
INNER JOIN items i
ON o.item_id = i.item_id
GROUP BY i.supplier_name;

-- City-wise orders.
SELECT
city,
COUNT(*) AS Total_Orders
FROM orders
GROUP BY city;

-- Payment mode analysis.
SELECT
payment_mode,
COUNT(*) AS Total_Orders
FROM orders
GROUP BY payment_mode;

--  Number of orders per product.
SELECT
i.item_name,
COUNT(o.order_id) AS Total_Orders
FROM items i
INNER JOIN orders o
ON i.item_id = o.item_id
GROUP BY i.item_name;

-- Category-wise products.
SELECT
category,
COUNT(*) AS Total_Products
FROM items
GROUP BY category;

--  Brand-wise products.
SELECT
brand,
COUNT(*) AS Total_Products
FROM items
GROUP BY brand;

-- Supplier-wise products.
SELECT
supplier_name,
COUNT(*) AS Total_Products
FROM items
GROUP BY supplier_name;

-- Aggregate Functions
-- Most Sold Product
SELECT
i.item_name,
SUM(o.quantity) AS Total_Quantity
FROM orders o
INNER JOIN items i
ON o.item_id = i.item_id
GROUP BY i.item_name
ORDER BY Total_Quantity DESC
LIMIT 1;

--  Least Sold Product
SELECT
i.item_name,
SUM(o.quantity) AS Total_Quantity
FROM orders o
INNER JOIN items i
ON o.item_id = i.item_id
GROUP BY i.item_name
ORDER BY Total_Quantity
LIMIT 1;

-- Highest Selling Price Product
SELECT *
FROM items
ORDER BY selling_price DESC
LIMIT 1;

-- Lowest Selling Price Product
SELECT *
FROM items
ORDER BY selling_price
LIMIT 1;

-- Average Selling Price
SELECT
AVG(selling_price) AS Average_Price
FROM items;

-- Total Stock Available
SELECT
SUM(stock_quantity) AS Total_Stock
FROM items;

-- Total Quantity Sold
SELECT
SUM(quantity) AS Total_Quantity_Sold
FROM orders;

-- Total Number of Products
SELECT
COUNT(*) AS Total_Products
FROM items;

-- Total Number of Orders
SELECT
COUNT(*) AS Total_Orders
FROM orders;

-- Average Order Quantity
SELECT
AVG(quantity) AS Average_Order_Quantity
FROM orders;
-- Business Analytics Queries
-- Which Category is Most Popular?
SELECT
i.category,
SUM(o.quantity) AS Quantity_Sold
FROM items i
INNER JOIN orders o
ON i.item_id = o.item_id
GROUP BY i.category
ORDER BY Quantity_Sold DESC
LIMIT 1;

-- Which City Places the Most Orders?
SELECT
city,
COUNT(*) AS Total_Orders
FROM orders
GROUP BY city
ORDER BY Total_Orders DESC
LIMIT 1;

-- Which Supplier's Products Sell the Most?
SELECT
i.supplier_name,
SUM(o.quantity) AS Quantity_Sold
FROM items i
INNER JOIN orders o
ON i.item_id = o.item_id
GROUP BY i.supplier_name
ORDER BY Quantity_Sold DESC
LIMIT 1;

-- Which Payment Mode is Most Used?
SELECT
payment_mode,
COUNT(*) AS Total_Orders
FROM orders
GROUP BY payment_mode
ORDER BY Total_Orders DESC
LIMIT 1;

-- Which Product Has Never Been Ordered?
SELECT
i.item_name
FROM items i
LEFT JOIN orders o
ON i.item_id = o.item_id
WHERE o.order_id IS NULL;

-- Products Having Low Stock (Less than 20)
SELECT *
FROM items
WHERE stock_quantity < 20;

-- Customers Who Bought Electronics
SELECT
DISTINCT o.customer_name
FROM orders o
INNER JOIN items i
ON o.item_id = i.item_id
WHERE i.category='Electronics';

-- Customers Who Bought Furniture
SELECT
DISTINCT o.customer_name
FROM orders o
INNER JOIN items i
ON o.item_id = i.item_id
WHERE i.category='Furniture';

-- Brand Generating Highest Sales Quantity
SELECT
i.brand,
SUM(o.quantity) AS Quantity_Sold
FROM items i
INNER JOIN orders o
ON i.item_id = o.item_id
GROUP BY i.brand
ORDER BY Quantity_Sold DESC
LIMIT 1;

-- Product Having Highest Stock
SELECT *
FROM items
ORDER BY stock_quantity DESC
LIMIT 1;

-- Product Having Lowest Stock
SELECT *
FROM items
ORDER BY stock_quantity
LIMIT 1;

-- Which City Purchased the Highest Quantity?
SELECT
city,
SUM(quantity) AS Total_Quantity
FROM orders
GROUP BY city
ORDER BY Total_Quantity DESC
LIMIT 1;

-- Supplier Having Maximum Products
SELECT
supplier_name,
COUNT(*) AS Total_Products
FROM items
GROUP BY supplier_name
ORDER BY Total_Products DESC
LIMIT 1;

-- Which Product Category Should Be Restocked First?
SELECT
category,
SUM(stock_quantity) AS Available_Stock
FROM items
GROUP BY category
ORDER BY Available_Stock
LIMIT 1;

-- Business KPI Dashboard
SELECT
COUNT(DISTINCT item_id) AS Total_Products,
(SELECT COUNT(*) FROM orders) AS Total_Orders,
(SELECT SUM(quantity) FROM orders) AS Total_Quantity_Sold,
SUM(stock_quantity) AS Total_Stock,
ROUND(AVG(selling_price),2) AS Average_Selling_Price
FROM items;

-- Bonus Interview Questions (51–60)
-- These are commonly asked in SQL interviews for Data Analytics.
-- Calculate Revenue Generated by Each Product
SELECT
i.item_name,
SUM(o.quantity * i.selling_price) AS Revenue
FROM items i
INNER JOIN orders o
ON i.item_id = o.item_id
GROUP BY i.item_name;

-- Top 3 Revenue-Generating Products
SELECT
i.item_name,
SUM(o.quantity * i.selling_price) AS Revenue
FROM items i
INNER JOIN orders o
ON i.item_id = o.item_id
GROUP BY i.item_name
ORDER BY Revenue DESC
LIMIT 3;

-- Category-wise Revenue
SELECT
i.category,
SUM(o.quantity * i.selling_price) AS Revenue
FROM items i
INNER JOIN orders o
ON i.item_id = o.item_id
GROUP BY i.category;

-- Supplier-wise Revenue
SELECT
i.supplier_name,
SUM(o.quantity * i.selling_price) AS Revenue
FROM items i
INNER JOIN orders o
ON i.item_id = o.item_id
GROUP BY i.supplier_name;

-- Average Revenue Per Order
SELECT
ROUND(AVG(o.quantity * i.selling_price),2) AS Average_Revenue
FROM orders o
INNER JOIN items i
ON o.item_id=i.item_id;


       
			





