CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL
    
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    position TEXT NOT NULL,
    department_id INT REFERENCES departments(id) ON DELETE SET NULL
);
