-- =====================================================================
-- DBMS Interview Prep — Sample Schema & Seed Data
-- Compatible with PostgreSQL (MySQL/SQLite: minor dialect swaps noted).
-- Run first:  psql -U postgres -f sql/00-setup.sql
-- =====================================================================

DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    dept_id   INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL,
    location  VARCHAR(50)
);

CREATE TABLE employees (
    emp_id     INT PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    dept_id    INT REFERENCES departments(dept_id),
    manager_id INT REFERENCES employees(emp_id),   -- self-referencing FK
    salary     NUMERIC(10,2) CHECK (salary >= 0),
    hire_date  DATE,
    city       VARCHAR(50)
);

INSERT INTO departments (dept_id, dept_name, location) VALUES
    (1, 'Engineering', 'Bangalore'),
    (2, 'Sales',       'Mumbai'),
    (3, 'Marketing',   'Delhi'),
    (4, 'HR',          'Pune');

INSERT INTO employees (emp_id, name, dept_id, manager_id, salary, hire_date, city) VALUES
    (1,  'Alice', 1, NULL, 120000.00, '2020-01-15', 'Bangalore'),
    (2,  'Bob',   1, 1,    110000.00, '2021-03-10', 'Bangalore'),
    (3,  'Carol', 2, 1,     95000.00, '2019-07-22', 'Mumbai'),
    (4,  'Dave',  2, 3,     88000.00, '2022-11-05', 'Mumbai'),
    (5,  'Eve',   3, 1,     78000.00, '2020-05-30', 'Delhi'),
    (6,  'Frank', 3, 5,     82000.00, '2023-02-14', 'Delhi'),
    (7,  'Grace', 4, 1,     70000.00, '2018-09-01', 'Pune'),
    (8,  'Heidi', 4, 7,     65000.00, '2024-01-20', 'Pune'),
    (9,  'Ivan',  1, 2,    125000.00, '2017-04-12', 'Bangalore'),
    (10, 'Judy',  2, 3,     92000.00, '2021-08-08', 'Mumbai');