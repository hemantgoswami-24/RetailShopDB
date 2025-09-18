CREATE DATABASE RetailShopDB;
USE RetailShopDB;

-- create products table
CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    cost_price DECIMAL(10,2),
    selling_price DECIMAL(10,2),
    stock_quantity INT
);
INSERT INTO Products (product_name, category, cost_price, selling_price, stock_quantity) VALUES
('Ceiling Fan', 'Electronics', 1200.00, 1800.00, 50),
('Mixer Grinder', 'Kitchen Appliances', 2000.00, 2800.00, 30),
('Gas Stove', 'Kitchen Appliances', 1500.00, 2200.00, 40),
('Water Geyser', 'Electronics', 3500.00, 4800.00, 20),
('Steel Cooker', 'Cookware', 800.00, 1200.00, 60); 
-- create table Customers
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    phone VARCHAR(15),
    city VARCHAR(50)
);
INSERT INTO Customers (customer_name, phone, city) VALUES
('Rahul Sharma', '9876543210', 'Mumbai'),
('Priya Verma', '9123456780', 'Pune'),
('Amit Singh', '9988776655', 'Delhi'),
('Neha Gupta', '8899776655', 'Jaipur');

-- create table supplier
CREATE TABLE Suppliers (
    supplier_id INT PRIMARY KEY AUTO_INCREMENT,
    supplier_name VARCHAR(100),
    contact_person VARCHAR(100),
    phone VARCHAR(15),
    city VARCHAR(50)
);
INSERT INTO Suppliers (supplier_name, contact_person, phone, city) VALUES
('Bajaj Electronics', 'Suresh Kumar', '9012345678', 'Mumbai'),
('Prestige Kitchenware', 'Ravi Mehta', '9023456789', 'Delhi'),
('Havells India', 'Anita Desai', '9034567890', 'Pune');


-- create sales table
CREATE TABLE Sales (
    sale_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT,
    customer_id INT,
    quantity INT,
    sale_date DATE,
    FOREIGN KEY (product_id) REFERENCES Products(product_id),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
INSERT INTO Sales (product_id, customer_id, quantity, sale_date) VALUES
(1, 1, 2, '2025-09-01'),
(2, 2, 1, '2025-09-02'),
(3, 3, 3, '2025-09-03'),
(1, 4, 1, '2025-09-03'),
(4, 1, 1, '2025-09-04'),
(5, 2, 2, '2025-09-05'),
(2, 3, 2, '2025-09-05');

SELECT * FROM Products;
SELECT * FROM Customers;
SELECT * FROM Suppliers;
SELECT * FROM Sales;

-- View Profit per Product
SELECT
 product_name, selling_price - cost_price AS profit_per_unit
FROM Products;

-- Total sales per product
SELECT 
p.product_name, SUM(s.quantity) AS total_sold
FROM Sales s
JOIN Products p
 ON s.product_id = p.product_id
GROUP BY p.product_name;

-- Fast-Moving vs Slow-Moving Products
SELECT 
p.product_name, 
SUM(s.quantity) AS total_sold
FROM Sales s
JOIN Products p
ON s.product_id = p.product_id
GROUP BY  p.product_name
ORDER BY total_sold DESC;

-- Show all products and how many units are available in stock.
SELECT product_name, stock_quantity
FROM Products;

-- show how many units have been sold so far.
SELECT 
p.product_name, SUM(s.quantity) AS total_sold
FROM Sales s
JOIN Products p 
ON s.product_id = p.product_id
GROUP BY p.product_name;

-- Display all sales that happened on a particular date.
SELECT * 
FROM Sales
WHERE sale_date = '2025-09-03';

-- average selling of per product.
select product_name, avg(selling_price) from products
group by product_name;

-- List each sale with customer name, product name, quantity sold, and sale date.
SELECT 
c.customer_name, p.product_name, s.quantity, s.sale_date
FROM Sales s
JOIN Customers c
ON s.customer_id = c.customer_id
JOIN Products p 
ON s.product_id = p.product_id;




