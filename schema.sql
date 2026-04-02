CREATE TABLE Manufacturers (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    country TEXT
);

CREATE TABLE Products (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    price REAL NOT NULL,
    unit TEXT NOT NULL,
    manufacturer_id INTEGER,
	category_id INTEGER,
	stock_quantity INTEGER,
    FOREIGN KEY (manufacturer_id) REFERENCES manufacturers(id),
	FOREIGN KEY (category_id) REFERENCES categories(id)
);

CREATE TABLE Customers (
	id INTEGER PRIMARY KEY AUTOINCREMENT,
	first_name TEXT NOT NULL,
	last_name TEXT NOT NULL,
	email TEXT NOT NULL UNIQUE
);

CREATE TABLE Orders (
	id INTEGER PRIMARY KEY AUTOINCREMENT,
	customer_id INTEGER,
	order_date TEXT,
	status TEXT,
	FOREIGN KEY(customer_id) REFERENCES Customers(id)
);

CREATE TABLE Order_items (
	id INTEGER PRIMARY KEY AUTOINCREMENT,
	order_id INTEGER NOT NULL,
	product_id INTEGER NOT NULL,
	quantity REAL NOT NULL,
	price_at_purchase REAL NOT NULL,
	FOREIGN KEY(order_id) REFERENCES Orders(id),
	FOREIGN KEY(product_id) REFERENCES Products(id)
);

CREATE TABLE Categories (
	id INTEGER PRIMARY KEY AUTOINCREMENT,
	name TEXT NOT NULL
);