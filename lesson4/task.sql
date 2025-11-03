-- Сотрудники и их отделы "No Department" если нет отдела
SELECT e.id,
       e.name AS employee_name,
       COALESCE(d.name, 'No Department') AS department_name
FROM employees e
LEFT JOIN departments d ON e.department_id = d.id;

-- Сотрудники и их менеджеры
SELECT e.name AS employee_name,
       m.name AS manager_name
FROM employees e
JOIN employees m ON e.manager_id = m.id;

-- Отделы без сотрудников
SELECT d.id,
       d.name
FROM departments d
LEFT JOIN employees e ON e.department_id = d.id
WHERE e.id IS NULL;

-- Все заказы с именем сотрудника и клиента
SELECT o.id AS order_id,
       COALESCE(e.name, 'No Employee') AS employee_name,
       COALESCE(c.name, 'No Customer') AS customer_name
FROM orders o
LEFT JOIN employees e ON o.employee_id = e.id
LEFT JOIN customers c ON o.customer_id = c.id;

-- Список заказов с товарами (включая заказы без позиций)
SELECT o.id AS order_id,
       p.name AS product_name,
       oi.quantity
FROM orders o
LEFT JOIN order_items oi ON o.id = oi.order_id
LEFT JOIN products p ON oi.product_id = p.id;

-- Для каждого отдела — все заказы (включая отделы без заказов)
SELECT d.name AS department_name,
       o.id AS order_id
FROM departments d
LEFT JOIN employees e ON e.department_id = d.id
LEFT JOIN orders o ON o.employee_id = e.id;

-- Клиенты и продукты, которые клиент НИКОГДА не покупал
SELECT c.id AS customer_id,
       c.name AS customer_name,
       p.id AS product_id,
       p.name AS product_name
FROM customers c
CROSS JOIN products p
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    JOIN order_items oi ON o.id = oi.order_id
    WHERE o.customer_id = c.id
      AND oi.product_id = p.id
);

-- Продукты, которые никогда не продавались
SELECT p.id,
       p.name
FROM products p
LEFT JOIN order_items oi ON oi.product_id = p.id
WHERE oi.product_id IS NULL;

-- Для каждого менеджера — сумма заказов подчинённых
SELECT m.id AS manager_id,
       m.name AS manager_name,
       SUM(o.amount) AS total_amount
FROM employees e
JOIN employees m ON e.manager_id = m.id
JOIN orders o ON o.employee_id = e.id
GROUP BY m.id, m.name;

-- Общее количество заказов и суммарная выручка
SELECT COUNT(*) AS total_orders,
       SUM(amount) AS total_revenue
FROM orders;

-- Средняя и максимальная зарплата по отделам
SELECT d.name AS department_name,
       AVG(e.salary) AS avg_salary,
       MAX(e.salary) AS max_salary
FROM employees e
JOIN departments d ON e.department_id = d.id
GROUP BY d.name;

-- Для каждого заказа — общее количество товаров и уникальных позиций
SELECT o.id AS order_id,
       SUM(oi.quantity) AS total_quantity,
       COUNT(DISTINCT oi.product_id) AS unique_products
FROM orders o
LEFT JOIN order_items oi ON o.id = oi.order_id
GROUP BY o.id;

-- Топ-3 продукта по суммарной выручке
SELECT p.id,
       p.name,
       SUM(oi.quantity * p.price) AS total_price
FROM order_items oi
JOIN products p ON oi.product_id = p.id
GROUP BY p.id, p.name
ORDER BY total_price DESC
LIMIT 3;

-- Количество клиентов, у которых есть хотя бы один заказ
SELECT COUNT(DISTINCT customer_id) AS active_customers
FROM orders;

-- Для каждого отдела — количество сотрудников, средняя зарплата, сумма заказов
SELECT d.name AS department_name,
       COUNT(DISTINCT e.id) AS employee_count,
       AVG(e.salary) AS avg_salary,
       SUM(o.amount) AS total_orders_amount
FROM departments d
LEFT JOIN employees e ON e.department_id = d.id
LEFT JOIN orders o ON o.employee_id = e.id
GROUP BY d.name;

-- Клиенты, чья средняя сумма заказа выше средней по всем заказам
SELECT c.id,
       c.name,
       AVG(o.amount) AS avg_customer_amount
FROM customers c
JOIN orders o ON o.customer_id = c.id
GROUP BY c.id, c.name
HAVING AVG(o.amount) > (SELECT AVG(amount) FROM orders);

-- Дата заказа в формате DD.MM.YYYY HH24:MI
SELECT TO_CHAR(o.order_date, 'DD.MM.YYYY HH24:MI') AS formatted_date
FROM orders o;

-- Заказы старше N дней (пример: N = 30)
SELECT *
FROM orders
WHERE order_date < NOW() - INTERVAL '30 days';

-- Зарплата с NULL → 0 и бонус 10% для определённой позиции
SELECT e.id,
       e.name,
       COALESCE(e.salary, 0) +
       CASE WHEN e.position = 'Senior Developer' THEN COALESCE(e.salary, 0) * 0.10 ELSE 0 END AS total_income
FROM employees e;
