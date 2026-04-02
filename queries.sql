-- Show everything from Products table
SELECT * FROM Products;

-- Show everything from Manufacturers table
SELECT * FROM Manufacturers;

-- Find all products sold by piece
SELECT * FROM products
WHERE unit = 'piece';

-- Get all products with price greater than 3
SELECT * FROM products
WHERE price > 3;

-- Find all products produced in France
SELECT products.name, manufacturers.country
FROM products
JOIN manufacturers
    ON products.manufacturer_id = manufacturers.id
WHERE manufacturers.country = 'France';

-- Get all products with their manufacturers
SELECT 
    products.name AS product_name,
    manufacturers.name AS manufacturer_name
FROM products
JOIN manufacturers
    ON products.manufacturer_id = manufacturers.id;

-- Count how many products each manufacturer has
SELECT 
    manufacturers.name AS manufacturer_name,
    COUNT(products.id) AS product_count
FROM manufacturers
JOIN products
    ON products.manufacturer_id = manufacturers.id
GROUP BY manufacturers.name;

-- Get orders with customer information
SELECT
	orders.id as order_id,
	orders.order_date,
	customers.first_name,
	customers.last_name,
	customers.email
FROM Orders
JOIN Customers
	ON orders.customer_id = customers.id;

-- Get all items in each order
SELECT
    order_items.order_id,
    products.name AS product_name,
    order_items.quantity,
    order_items.price_at_purchase
FROM order_items
JOIN products
    ON order_items.product_id = products.id;

-- Count how many orders each customer has
SELECT
    customers.first_name,
    customers.last_name,
    COUNT(orders.id) AS order_count
FROM customers
LEFT JOIN orders
    ON customers.id = orders.customer_id
GROUP BY customers.id, customers.first_name, customers.last_name;

-- Count how many products each manufacturer has
SELECT
    manufacturers.name AS manufacturer_name,
    COUNT(products.id) AS product_count
FROM manufacturers
LEFT JOIN products
    ON manufacturers.id = products.manufacturer_id
GROUP BY manufacturers.id, manufacturers.name;

-- Calculate total amount for each order
SELECT
    order_items.order_id,
    SUM(order_items.quantity * order_items.price_at_purchase) AS order_total
FROM order_items
GROUP BY order_items.order_id;

-- Find the most popular products by total quantity sold
SELECT
    products.name AS product_name,
    SUM(order_items.quantity) AS total_sold
FROM order_items
JOIN products
    ON order_items.product_id = products.id
GROUP BY products.id, products.name
ORDER BY total_sold DESC;

-- Calculate total revenue by product
SELECT
    products.name AS product_name,
    SUM(order_items.quantity * order_items.price_at_purchase) AS total_revenue
FROM order_items
JOIN products
    ON order_items.product_id = products.id
GROUP BY products.id, products.name
ORDER BY total_revenue DESC;

-- Get products with their categories
SELECT 
    products.name AS product_name,
    products.price,
    categories.name AS category
FROM products
JOIN categories
    ON products.category_id = categories.id;

-- Count products per category
SELECT 
    categories.name AS category,
    COUNT(products.id) AS product_count
FROM categories
LEFT JOIN products
ON products.category_id = categories.id
GROUP BY categories.id, categories.name;

-- Most popular categories by quantity sold
SELECT 
    categories.name AS category,
    SUM(order_items.quantity) AS total_sold
FROM order_items
JOIN products ON order_items.product_id = products.id
JOIN categories ON products.category_id = categories.id
GROUP BY categories.id, categories.name
ORDER BY total_sold DESC;

-- Find 'completed' orders
SELECT *
FROM orders
WHERE status = 'completed';

-- Find revenue by completed orders
SELECT 
    SUM(order_items.quantity * order_items.price_at_purchase) AS revenue
FROM order_items
JOIN orders ON order_items.order_id = orders.id
WHERE orders.status = 'completed';

-- Find goods that are not enough
SELECT name, stock_quantity
FROM products
WHERE stock_quantity < 50;