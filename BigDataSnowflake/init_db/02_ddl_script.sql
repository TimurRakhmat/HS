DROP TABLE IF EXISTS customers;
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    age INT,
    email TEXT,
    country TEXT,
    postal_code TEXT
);

DROP TABLE IF EXISTS sellers;
CREATE TABLE sellers (
    seller_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT,
    country TEXT,
    postal_code TEXT
);

DROP TABLE IF EXISTS products;
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    category TEXT,
    weight NUMERIC,
    color TEXT,
    size TEXT,
    brand TEXT,
    material TEXT,
    description TEXT,
    rating NUMERIC,
    reviews INT,
    release_date DATE,
    expiry_date DATE,
    price NUMERIC
);

DROP TABLE IF EXISTS stores;
CREATE TABLE stores (
    store_id SERIAL PRIMARY KEY,
    name TEXT UNIQUE,
    location TEXT,
    city TEXT,
    state TEXT,
    country TEXT,
    phone TEXT,
    email TEXT
);

DROP TABLE IF EXISTS suppliers;
CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    name TEXT UNIQUE,
    contact TEXT,
    email TEXT,
    phone TEXT,
    address TEXT,
    city TEXT,
    country TEXT
);

DROP TABLE IF EXISTS sales;
CREATE TABLE sales (
    sale_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    seller_id INT NOT NULL REFERENCES sellers(seller_id),
    product_id INT NOT NULL REFERENCES products(product_id),
    store_id INT NOT NULL REFERENCES stores(store_id),
    supplier_id INT NOT NULL REFERENCES suppliers(supplier_id),
    sale_date DATE,
    sale_quantity INT,
    sale_total_price NUMERIC
);