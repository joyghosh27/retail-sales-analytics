CREATE DATABASE retail_sales_db;

use retail_sales_db;

select * from customers;

SELECT * FROM products;

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS sales_targets;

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

CREATE TABLE sales_targets (
    Month DATE,
    Region VARCHAR(50),
    Target_Revenue INT
);

select * from orders;

select * from sales_targets;

select orders.*, customers.Segment, customers.State, customers.Region from orders left join customers
 on orders.Customer_ID = customers.Customer_ID;
 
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