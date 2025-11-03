-- Departments
INSERT INTO departments (name, location) VALUES
('IT', 'Tashkent'),
('HR', 'Samarkand'),
('Finance', 'Bukhara'),
('Marketing', 'Tashkent');

-- Employees
INSERT INTO employees (name, position, salary, department_id, manager_id) VALUES
('Yuriy Kim', 'Software Engineer', 5000.00, 1, NULL),
('Alex Lee', 'HR Manager', 4500.00, 2, NULL),
('John Doe', 'Accountant', 4000.00, 3, NULL),
('Sara Park', 'Marketing Specialist', 3800.00, 4, NULL),
('Ivan Ivanov', 'Team Lead', 6500.00, 1, 1);

-- Customers
INSERT INTO customers (name, city) VALUES
('TechCorp', 'Tashkent'),
('Global Solutions', 'Samarkand'),
('Bright Future', 'Bukhara'),
('MegaTrade', 'Namangan');

-- Orders
INSERT INTO orders (order_date, amount, employee_id, customer_id) VALUES
('2025-10-01', 1500.00, 1, 1),
('2025-10-03', 2300.00, 5, 2),
('2025-10-05', 980.00, 3, 3),
('2025-10-07', 1200.00, 4, 4);

-- Products
INSERT INTO products (name, price) VALUES
('Laptop', 1200.00),
('Mouse', 25.00),
('Keyboard', 40.00),
('Monitor', 300.00),
('Printer', 450.00);

-- Order Items
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 2, 2),
(2, 5, 1),
(3, 3, 3),
(4, 4, 2);
