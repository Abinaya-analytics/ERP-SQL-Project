-- DATABASE CREATION
CREATE DATABASE ERP_system;
USE ERP_system;

-- Table Creation:

CREATE TABLE company (
    company_id INT PRIMARY KEY AUTO_INCREMENT,
    company_name VARCHAR(100) NOT NULL,
    registration_no VARCHAR(50),
    address VARCHAR(200),
    city VARCHAR(50),
    phone VARCHAR(15),
    email VARCHAR(100),
    created_at DATE
);

CREATE TABLE department (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    created_at DATE
);

CREATE TABLE role (
    role_id INT PRIMARY KEY AUTO_INCREMENT,
    role_name VARCHAR(100) NOT NULL,
    description VARCHAR(200)
);

CREATE TABLE employee (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    dob DATE,
    phone VARCHAR(15),
    email VARCHAR(100),
    hire_date DATE,
    salary DECIMAL(10,2),
    dept_id INT,
    role_id INT,
    status VARCHAR(20),
    FOREIGN KEY (dept_id) REFERENCES department(dept_id),
    FOREIGN KEY (role_id) REFERENCES role(role_id)
);

CREATE TABLE supplier (
    supplier_id INT PRIMARY KEY AUTO_INCREMENT,
    supplier_name VARCHAR(100) NOT NULL,
    contact_person VARCHAR(100),
    phone VARCHAR(15),
    email VARCHAR(100),
    address VARCHAR(200),
    city VARCHAR(50)
);

CREATE TABLE category (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL,
    description VARCHAR(200)
);

CREATE TABLE product (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category_id INT,
    supplier_id INT,
    price DECIMAL(10,2),
    cost_price DECIMAL(10,2),
    created_at DATE,
    FOREIGN KEY (category_id) REFERENCES category(category_id),
    FOREIGN KEY (supplier_id) REFERENCES supplier(supplier_id)
);

CREATE TABLE warehouse (
    warehouse_id INT PRIMARY KEY AUTO_INCREMENT,
    warehouse_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    capacity INT
);

CREATE TABLE inventory (
    inventory_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT,
    warehouse_id INT,
    quantity INT,
    last_updated DATE,
    FOREIGN KEY (product_id) REFERENCES product(product_id),
    FOREIGN KEY (warehouse_id) REFERENCES warehouse(warehouse_id)
);

CREATE TABLE customer (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    email VARCHAR(100),
    address VARCHAR(200),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    order_status VARCHAR(20),
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

CREATE TABLE order_details (
    order_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    subtotal DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES product(product_id)
);

CREATE TABLE payment (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    payment_method VARCHAR(50),
    payment_status VARCHAR(20),
    amount DECIMAL(10,2),
    payment_date DATE,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

CREATE TABLE purchase (
    purchase_id INT PRIMARY KEY AUTO_INCREMENT,
    supplier_id INT,
    purchase_date DATE,
    total_amount DECIMAL(10,2),
    status VARCHAR(20),
    FOREIGN KEY (supplier_id) REFERENCES supplier(supplier_id)
);

CREATE TABLE purchase_details (
    purchase_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    purchase_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    subtotal DECIMAL(10,2),
    FOREIGN KEY (purchase_id) REFERENCES purchase(purchase_id),
    FOREIGN KEY (product_id) REFERENCES product(product_id)
);

INSERT INTO company (company_name, registration_no, address, city, phone, email, created_at) VALUES
('TechNova_Solutions', 'TN-REG-2024-001', '12, Anna Salai',
 'Chennai', '9876543210', 'info@technova.com', '2024-01-01');
 
 INSERT INTO department (dept_name, location, created_at) VALUES
('HR', 'Chennai', '2024-01-01'),
('Finance', 'Chennai', '2024-01-01'),
('IT', 'Bangalore', '2024-01-01'),
('Sales', 'Mumbai', '2024-01-01'),
('Warehouse', 'Chennai', '2024-01-01');

INSERT INTO role (role_name, description) VALUES
('HR_Manager', 'Handles recruitment and policies'),
('Accountant', 'Manages financial records'),
('Software_Developer', 'Develops applications'),
('Sales_Executive', 'Handles sales and clients'),
('Warehouse_Manager', 'Manages warehouse operations'),
('Admin', 'System administrator');

INSERT INTO employee (emp_name, gender, dob, phone, email, hire_date, salary, dept_id, role_id, status) VALUES
('Arun', 'Male', '1995-05-10', '9000000001', 'arun@technova.com', '2024-02-01', 50000, 3, 3, 'Active'),
('Priya', 'Female', '1994-03-12', '9000000002', 'priya@technova.com', '2024-02-05', 45000, 1, 1, 'Active'),
('Rahul', 'Male', '1993-07-21', '9000000003', 'rahul@technova.com', '2024-02-10', 40000, 2, 2, 'Active'),
('Sneha', 'Female', '1996-09-18', '9000000004', 'sneha@technova.com', '2024-03-01', 35000, 4, 4, 'Active'),
('Vikram', 'Male', '1992-11-15', '9000000005', 'vikram@technova.com', '2024-03-05', 60000, 3, 3, 'Active'),
('Meena', 'Female', '1995-02-20', '9000000006', 'meena@technova.com', '2024-03-12', 42000, 2, 2, 'Active'),
('Karthik', 'Male', '1997-08-08', '9000000007', 'karthik@technova.com', '2024-04-01', 30000, 5, 5, 'Active'),
('Divya', 'Female', '1998-06-30', '9000000008', 'divya@technova.com', '2024-04-10', 28000, 4, 4, 'Active');

INSERT INTO supplier (supplier_name, contact_person, phone, email, address, city) VALUES
('ABC_Traders', 'Ramesh', '9111111111', 'abc@gmail.com', 'T Nagar', 'Chennai'),
('Global_Supplies', 'Suresh', '9222222222', 'global@gmail.com', 'MG Road', 'Bangalore'),
('Fresh_Mart', 'Anita', '9333333333', 'fresh@gmail.com', 'Andheri', 'Mumbai'),
('Techparts_Ltd', 'Manoj', '9444444444', 'techparts@gmail.com', 'OMR', 'Chennai'),
('Prime_Wholesale', 'Lakshmi', '9555555555', 'prime@gmail.com', 'Velachery', 'Chennai');

INSERT INTO category (category_name, description) VALUES
('Electronics', 'Electronic items'),
('Groceries', 'Daily grocery products'),
('Stationery', 'Office supplies'),
('Furniture', 'Office furniture'),
('Accessories', 'Computer accessories');

INSERT INTO product (product_name, category_id, supplier_id, price, cost_price, created_at) VALUES
('Laptop', 1, 4, 60000, 55000, '2024-04-01'),
('Mouse', 5, 4, 500, 300, '2024-04-01'),
('Keyboard', 5, 4, 800, 500, '2024-04-01'),
('Office Chair', 4, 1, 3000, 2500, '2024-04-01'),
('Notebook Pack', 3, 2, 200, 120, '2024-04-01'),
('Rice Bag', 2, 3, 1200, 1000, '2024-04-01'),
('Printer', 1, 2, 15000, 13000, '2024-04-01'),
('Pen Pack', 3, 1, 100, 60, '2024-04-01'),
('Monitor', 1, 4, 12000, 10000, '2024-04-01'),
('USB Cable', 5, 5, 250, 150, '2024-04-01');

INSERT INTO warehouse (warehouse_name, location, capacity) VALUES
('Main Warehouse', 'Chennai', 1000),
('Secondary Warehouse', 'Bangalore', 700),
('Mumbai Storage', 'Mumbai', 500);

INSERT INTO inventory (product_id, warehouse_id, quantity, last_updated) VALUES
(1,1,50,'2024-05-01'),
(2,1,200,'2024-05-01'),
(3,2,150,'2024-05-01'),
(4,1,80,'2024-05-01'),
(5,2,300,'2024-05-01'),
(6,3,120,'2024-05-01'),
(7,1,40,'2024-05-01'),
(8,2,500,'2024-05-01'),
(9,3,60,'2024-05-01'),
(10,1,250,'2024-05-01');

INSERT INTO customer (customer_name, phone, email, address, city) VALUES
('Ravi Kumar', '9666666661', 'ravi@gmail.com', 'Adyar', 'Chennai'),
('Anjali Mehta', '9666666662', 'anjali@gmail.com', 'Koramangala', 'Bangalore'),
('Suresh Babu', '9666666663', 'suresh@gmail.com', 'Anna Nagar', 'Chennai'),
('Pooja Singh', '9666666664', 'pooja@gmail.com', 'Andheri', 'Mumbai'),
('Vignesh', '9666666665', 'vignesh@gmail.com', 'Velachery', 'Chennai'),
('Neha Kapoor', '9666666666', 'neha@gmail.com', 'Whitefield', 'Bangalore');

INSERT INTO orders (customer_id, order_date, order_status, total_amount) VALUES
(1,'2024-05-10','Completed',60500),
(2,'2024-05-11','Completed',800),
(3,'2024-05-12','Pending',3000),
(4,'2024-05-13','Completed',1200),
(5,'2024-05-14','Completed',15000),
(6,'2024-05-15','Pending',250),
(1,'2024-05-16','Completed',12000),
(2,'2024-05-17','Completed',500);

INSERT INTO order_details (order_id, product_id, quantity, price, subtotal) VALUES
(1,1,1,60000,60000),
(1,2,1,500,500),
(2,3,1,800,800),
(3,4,1,3000,3000),
(4,6,1,1200,1200),
(5,7,1,15000,15000),
(6,10,1,250,250),
(7,9,1,12000,12000),
(8,2,1,500,500),
(3,8,5,100,500);

INSERT INTO payment (order_id, payment_method, payment_status, amount, payment_date) VALUES
(1,'UPI','Paid',60500,'2024-05-10'),
(2,'Card','Paid',800,'2024-05-11'),
(4,'Cash','Paid',1200,'2024-05-13'),
(5,'Net Banking','Paid',15000,'2024-05-14'),
(7,'Card','Paid',12000,'2024-05-16'),
(8,'UPI','Paid',500,'2024-05-17');

INSERT INTO purchase (supplier_id, purchase_date, total_amount, status) VALUES
(4,'2024-04-20',200000,'Received'),
(1,'2024-04-21',50000,'Received'),
(2,'2024-04-22',70000,'Received'),
(3,'2024-04-23',40000,'Pending'),
(5,'2024-04-24',30000,'Received');

INSERT INTO purchase_details (purchase_id, product_id, quantity, price, subtotal) VALUES
(1,1,10,55000,550000),
(1,9,10,10000,100000),
(2,4,20,2500,50000),
(3,7,5,13000,65000),
(4,6,30,1000,30000),
(5,10,100,150,15000),
(3,5,200,120,24000),
(2,8,300,60,18000);

-- Show top 5 highest paid employees
SELECT * FROM employee
ORDER BY salary DESC
LIMIT 5;

-- Find total number of customers.
SELECT COUNT(*) AS total_customers
FROM customer;

-- Get all completed orders.
SELECT * FROM orders
WHERE order_status = 'Completed';

-- Find products price between 500 and 2000.
SELECT * FROM product
WHERE price BETWEEN 500 AND 2000;

-- Show distinct cities of customers.
SELECT DISTINCT city
FROM customer;

-- Update salary of employees in Sales department by 10%.
UPDATE employee
SET salary = salary * 1.10
WHERE dept_id = (
    SELECT dept_id FROM department WHERE dept_name = 'Sales');

-- Show employees hired after 2024-03-01.
SELECT * FROM employee
WHERE hire_date > '2024-03-01';

-- List customers whose name starts with ‘A’.
SELECT * FROM customer
WHERE customer_name LIKE 'A%';

-- Department wise employee count.
SELECT d.dept_name, COUNT(e.emp_id) AS total_employees
FROM department d
LEFT JOIN employee e ON d.dept_id = e.dept_id
GROUP BY d.dept_name;

-- Find total sales amount.
SELECT SUM(total_amount) AS total_sales
FROM orders
WHERE order_status = 'Completed';

-- Find average salary per department.
SELECT dept_id, AVG(salary) AS avg_salary
FROM employee
GROUP BY dept_id;

-- List products with supplier name.
SELECT p.product_name, s.supplier_name
FROM product p
JOIN supplier s ON p.supplier_id = s.supplier_id;

-- Show orders with customer name.
SELECT o.order_id, c.customer_name, o.total_amount
FROM orders o
JOIN customer c ON o.customer_id = c.customer_id;

-- Find top selling product.
SELECT p.product_name, SUM(od.quantity) AS total_sold
FROM order_details od
JOIN product p ON od.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC
LIMIT 1;

-- Find customers who placed more than 2 orders.
SELECT customer_id, COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id) > 2;

-- List products that are out of stock.
SELECT p.product_name
FROM product p
JOIN inventory i ON p.product_id = i.product_id
WHERE i.quantity = 0;

-- Find suppliers who supplied more than 3 products.
SELECT supplier_id, COUNT(product_id) AS total_products
FROM product
GROUP BY supplier_id
HAVING COUNT(product_id) > 3;

-- Show monthly sales report.
SELECT MONTH(order_date) AS month,
       SUM(total_amount) AS monthly_sales
FROM orders
WHERE order_status = 'Completed'
GROUP BY MONTH(order_date);

-- Employees earning more than average salary.
SELECT * FROM employee
WHERE salary > (SELECT AVG(salary) FROM employee);

-- Customers who never placed an order.
SELECT * FROM customer
WHERE customer_id NOT IN (SELECT customer_id FROM orders);

-- Create view for sales report.
CREATE VIEW sales_summary AS
SELECT c.customer_name, o.order_id, o.total_amount
FROM customer c
JOIN orders o ON c.customer_id = o.customer_id;

-- Display sales report
select * from sales_summary;

-- Stored Procedure to get department employees.
DELIMITER $$
CREATE PROCEDURE GetDeptEmployees(IN dept INT)
BEGIN
    SELECT *
    FROM employee
    WHERE dept_id = dept;
END $$
DELIMITER ;

-- Execute procedure
call GetDeptEmployees(3)