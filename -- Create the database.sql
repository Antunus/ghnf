-- Create the database
CREATE DATABASE IF NOT EXISTS company_db;
USE company_db;

-- Create Employees table
CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10, 2),
    hire_date DATE,
    age INT,
    performance_rating DECIMAL(3, 2)
);

-- Create Orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    order_amount DECIMAL(10, 2),
    status VARCHAR(20)
);

-- Create Products table
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10, 2),
    stock_quantity INT
);

-- ========================================
-- 2. INSERT SAMPLE DATA
-- ========================================

-- Insert Employees
INSERT INTO employees (first_name, last_name, email, department, salary, hire_date, age, performance_rating) VALUES
('John', 'Doe', 'john.doe@company.com', 'IT', 75000.00, '2020-01-15', 28, 4.5),
('Jane', 'Smith', 'jane.smith@company.com', 'HR', 65000.00, '2019-03-20', 32, 4.2),
('Mike', 'Johnson', 'mike.j@company.com', 'IT', 82000.00, '2018-06-10', 35, 4.8),
('Emily', 'Brown', 'emily.b@company.com', 'Sales', 70000.00, '2021-02-14', 27, 4.3),
('David', 'Wilson', 'david.w@company.com', 'Sales', 68000.00, '2020-08-22', 29, 4.0),
('Sarah', 'Davis', 'sarah.d@company.com', 'IT', 79000.00, '2019-11-05', 31, 4.6),
('Tom', 'Anderson', 'tom.a@company.com', 'HR', 62000.00, '2021-05-18', 26, 3.9),
('Lisa', 'Martinez', 'lisa.m@company.com', 'Sales', 72000.00, '2018-09-30', 34, 4.7),
('James', 'Taylor', NULL, 'IT', 85000.00, '2017-12-12', 38, 4.9),
('Anna', 'White', 'anna.w@company.com', 'Marketing', 67000.00, '2020-04-25', 30, 4.1),
('Robert', 'Lee', 'robert.l@company.com', 'Marketing', 69000.00, '2019-07-08', 33, 4.4),
('Michelle', 'Garcia', 'michelle.g@company.com', 'HR', 64000.00, '2021-01-20', 28, 4.0);

-- Insert Orders
INSERT INTO orders (customer_id, order_date, order_amount, status) VALUES
(101, '2024-01-15', 1500.00, 'Completed'),
(102, '2024-01-16', 2300.00, 'Completed'),
(103, '2024-01-17', 800.00, 'Pending'),
(101, '2024-01-18', 1200.00, 'Completed'),
(104, '2024-01-19', 3500.00, 'Completed'),
(102, '2024-01-20', 950.00, 'Cancelled'),
(105, '2024-01-21', 2100.00, 'Completed'),
(103, '2024-01-22', 1800.00, 'Completed'),
(106, '2024-01-23', 4200.00, 'Pending'),
(101, '2024-01-24', 1650.00, 'Completed'),
(107, '2024-01-25', 2800.00, 'Completed'),
(104, '2024-01-26', 1100.00, 'Completed');

-- Insert Products
INSERT INTO products (product_name, category, price, stock_quantity) VALUES
('Laptop Pro', 'Electronics', 1299.99, 45),
('Wireless Mouse', 'Electronics', 29.99, 150),
('Office Chair', 'Furniture', 249.99, 30),
('Desk Lamp', 'Furniture', 45.99, 80),
('USB-C Cable', 'Electronics', 15.99, 200),
('Monitor 27"', 'Electronics', 399.99, 25),
('Keyboard Mechanical', 'Electronics', 89.99, 60),
('Standing Desk', 'Furniture', 599.99, 15),
('Webcam HD', 'Electronics', 79.99, 40),
('Headphones', 'Electronics', 149.99, 55);

-- ========================================
-- 3. BASIC AGGREGATE FUNCTIONS
-- ========================================

-- COUNT() - Count all rows
SELECT COUNT(*) AS total_employees
FROM employees;

-- COUNT() - Count non-null values
SELECT COUNT(email) AS employees_with_email
FROM employees;

-- COUNT(DISTINCT) - Count unique values
SELECT COUNT(DISTINCT department) AS unique_departments
FROM employees;

-- SUM() - Total of all salaries
SELECT SUM(salary) AS total_payroll
FROM employees;

-- AVG() - Average salary
SELECT AVG(salary) AS average_salary
FROM employees;

-- ROUND with AVG for cleaner output
SELECT ROUND(AVG(salary), 2) AS average_salary
FROM employees;

-- MAX() - Highest salary
SELECT MAX(salary) AS highest_salary
FROM employees;

-- MIN() - Lowest salary
SELECT MIN(salary) AS lowest_salary
FROM employees;