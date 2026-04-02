INSERT INTO Manufacturers (name, country)
VALUES
    ('Nestle', 'Switzerland'),
    ('Danone', 'France'),
    ('Local Farm', 'Czech Rebuplic'),
    ('Fresh Fruits Co',	'Spain'),
    ('Green Valley', 'Germany'),
    ('Organic Market', 'Italy'),
    ('Agro Foods', 'Poland');

INSERT INTO Products (name, price, unit, manufacturer_id)
VALUES
    ('Milk', 1.2, 'liter', 2),
    ('Yogurt', 0.8,	'piece', 2),
    ('Chocolate Bar', 1.5, 'piece',	1),
    ('Apple', 2, 'kg', 3),
    ('Banana', 1.8, 'kg', 4),
    ('Cheese', 3.5, 'kg', 5),
    ('Olive Oil', 6, 'liter', 6),
    ('Bread', 1, 'piece', 7);

INSERT INTO Customers (first_name, last_name, email)
VALUES
    ('Alex', 'Johnson',	'alex.johnson@email.com'),
    ('Maria', 'Novak',	'maria.novak@email.com'),
    ('Daniel', 'Smith', 'daniel.smith@email.com'),
    ('Eva', 'Kralova', 'eva.kralova@email.com'),
    ('Tom', 'Brown', 'tom.brown@email.com');

INSERT INTO Orders (customer_id, order_date)
VALUES
    (1, 2026-03-20),
    (2, 2026-03-21),
    (3, 2026-03-22),
    (1, 2026-03-23),
    (4, 2026-03-24),
    (5	2026-03-25),
    (2	2026-03-26);

INSERT INTO Order_items (order_id, product_id, quantity, price_at_purchase)
VALUES
    (1, 1, 2, 1.2),
    (1, 8, 1, 1),
    (2, 4, 1.5, 2),
    (2, 5, 2, 1.8),
    (3, 3, 3, 1.5),
    (3, 2, 2, 0.8),
    (4, 6, 0.5, 3.5),
    (4, 7, 1, 6),
    (5, 4, 2, 2),
    (5, 8, 2, 1),
    (6, 1, 1, 1.2),
    (6, 3, 2, 1.5),
    (7, 5, 1.2, 1.8),
    (7, 2, 4, 0.8);

INSERT INTO Categories (name)
VALUES
    ('Dairy'),
    ('Fruits'),
    ('Bakery'),
    ('Beverages'),
    ('Snacks');