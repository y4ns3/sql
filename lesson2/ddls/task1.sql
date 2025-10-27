CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL
    
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    amount NUMERIC(10,2) NOT NULL,
    order_date DATE DEFAULT CURRENT_DATE,
    customer_id INT REFERENCES customers(id)

);
