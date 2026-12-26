-- create database
CREATE DATABASE retail_sales_db;

-- select the database
use retail_sales_db;

-- check customers table
select * from customers;

-- check products table
SELECT * FROM products;

-- drop old tables if they exist to fix data types
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS sales_targets;

-- create orders table with proper data types
CREATE TABLE orders (
    Order_ID VARCHAR(50),
    Order_Date DATE,
    Customer_ID VARCHAR(50),
    Product_ID VARCHAR(50),
    Quantity INT,
    Discount DOUBLE,
    Status VARCHAR(50),
    Channel VARCHAR(50),
    Delivery_Days INT,
    Shipping_Cost DOUBLE,
    Payment_Method VARCHAR(50),
    Year INT,
    Month INT,
    Month_Name VARCHAR(20)
);

-- create sales_targets table with proper data types
CREATE TABLE sales_targets (
    Month DATE,
    Region VARCHAR(50),
    Target_Revenue INT
);

-- check orders table after import
select * from orders;

-- check sales_targets table after import
select * from sales_targets;

-- join orders with customers table
select orders.*, customers.Segment, customers.State, customers.Region from orders left join customers
 on orders.Customer_ID = customers.Customer_ID;

-- join orders with customers and products tables for final dataset
SELECT 
    orders.*, 
    customers.Segment, 
    customers.State, 
    customers.Region,
    products.Product_Name,
    products.Category,
    products.Unit_Price,
    products.Unit_Cost
FROM orders
LEFT JOIN customers ON orders.Customer_ID = customers.Customer_ID
LEFT JOIN products ON orders.Product_ID = products.Product_ID;
