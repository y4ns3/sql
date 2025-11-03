-- Сотрудники с зарплатой выше средней по компании
SELECT
    name,
    salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);

-- Продукты дороже средней цены
SELECT
    name,
    price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);

-- Отделы, где есть хотя бы один сотрудник с зарплатой > 10 000
SELECT DISTINCT d.id, d.name
FROM departments d
WHERE EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.department_id = d.id
      AND e.salary > 10000
);

-- Продукты, которые чаще всего встречаются в заказах
SELECT p.id, p.name
FROM products p
WHERE p.id IN (
    SELECT product_id
    FROM order_items
    GROUP BY product_id
    HAVING COUNT(*) = (
        SELECT MAX(cnt)
        FROM (
            SELECT COUNT(*) AS cnt
            FROM order_items
            GROUP BY product_id
        ) AS sub
    )
);

-- Для каждого клиента — количество его заказов
SELECT
    c.id,
    c.name,
    (
        SELECT COUNT(*)
        FROM orders o
        WHERE o.customer_id = c.id
    ) AS order_count
FROM customers c;

-- Топ-3 отдела по средней зарплате
SELECT
    d.id,
    d.name,
    (
        SELECT AVG(e.salary)
        FROM employees e
        WHERE e.department_id = d.id
    ) AS avg_salary
FROM departments d
ORDER BY avg_salary DESC
LIMIT 3;

-- Клиенты без заказов
SELECT id, name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.id
);

-- Сотрудники, зарабатывающие больше, чем любой из менеджеров
SELECT id, name, salary
FROM employees
WHERE salary > ALL (
    SELECT salary
    FROM employees
    WHERE position ILIKE '%manager%'
);

-- Отделы, где все сотрудники зарабатывают выше 5000
SELECT id, name
FROM departments d
WHERE NOT EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.department_id = d.id
      AND e.salary <= 5000
);
