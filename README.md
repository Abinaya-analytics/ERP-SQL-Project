# 🚀 ERP SQL Database Project

## 📌 Project Overview

This project is a structured ERP (Enterprise Resource Planning) Database System built using MySQL.

It simulates real-time business operations including:

- HR Management (Employee, Department, Role)
- Sales Management (Customer, Orders, Payment)
- Purchase Management (Supplier, Purchase)
- Inventory Management (Product, Warehouse, Inventory)

The database is fully relational with proper foreign key constraints and normalized schema design.

---

## 🗂 Database Structure

**Total Tables: 15**

- Company
- Department
- Role
- Employee
- Supplier
- Category
- Product
- Warehouse
- Inventory
- Customer
- Orders
- Order_Details
- Payment
- Purchase
- Purchase_Details

✔ One-to-Many relationships implemented  
✔ Referential Integrity maintained using Foreign Keys  
✔ Designed using normalized structure (up to 3NF)

---

## 🔥 Implemented SQL Interview Scenarios

This project includes real-time SQL scenario queries from basic to advanced level.

### ✅ Basic Level Queries

- Show top 5 highest paid employees
- Find total number of customers
- Get all completed orders
- Find products priced between 500 and 2000
- Show distinct cities of customers
- Show employees hired after a specific date
- List customers whose name starts with ‘A’

---

### ✅ Intermediate Level Queries

- Update salary of employees in Sales department by 10%
- Department-wise employee count
- Find total sales amount
- Find average salary per department
- List products with supplier name
- Show orders with customer name
- Find customers who placed more than 2 orders
- List products that are out of stock
- Find suppliers who supplied more than 3 products
- Show monthly sales report

---

### ✅ Advanced Level Queries

- Find top selling product
- Employees earning more than average salary (Subquery)
- Customers who never placed an order (NOT IN Subquery)
- Create View for sales report
- Create Stored Procedure to fetch department employees

---

## 🧠 SQL Concepts Demonstrated

✔ CRUD Operations  
✔ WHERE, ORDER BY, LIMIT  
✔ DISTINCT  
✔ AND, OR, IN, BETWEEN, LIKE  
✔ Aggregate Functions (COUNT, SUM, AVG)  
✔ GROUP BY & HAVING  
✔ INNER JOIN  
✔ LEFT JOIN  
✔ Subqueries (Single-row & Multi-row)  
✔ Views  
✔ Stored Procedures

---

## 📁 Project Files

- `database_schema.sql` → 15 Table Structures
- `sample_data.sql` → Sample Data
- `er_diagram.png` → ER Diagram

---

## 🖼 ER Diagram

![ER Diagram](er_diagram.png)

---

## ⚙ Technologies Used

- MySQL
- MySQL Workbench
- GitHub

---

## 🎯 What This Project Demonstrates

- Strong understanding of relational database design
- Ability to write optimized SQL queries
- Business problem solving using SQL
- Handling real-time ERP data scenarios
- Practical implementation of joins, aggregates, and subqueries

---

## 🚀 How to Run

1. Create Database:
   ```sql
   CREATE DATABASE erp_system;
   USE erp_system;
   ```
2. Run database_schema.sql
3. Run sample_data.sql
4. Execute SQL queries from queries.sql

   ```

   ```

## 📂 Project Structure

ERP_SQL_Project
│
├── ERP_Project.sql
├── ERP_project (ER diagram).pdf
└── README.md

```

```
