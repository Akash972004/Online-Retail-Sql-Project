CREATE DATABASE RetailStoreDB;
USE RetailStoreDB;

-- Drop tables if they already exist
DROP TABLE IF EXISTS OrderDetails;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Customers;

-- Create Customers table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50)
);

-- Create Products table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2),
    Category VARCHAR(50)
);

-- Create Orders table
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Create OrderDetails table
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- Insert sample Customers
INSERT INTO Customers VALUES
(1, 'Alice Johnson', 'alice@example.com', 'New York'),
(2, 'Bob Smith', 'bob@example.com', 'Chicago'),
(3, 'Charlie Brown', 'charlie@example.com', 'Los Angeles'),
(4, 'Diana Prince', 'diana@example.com', 'Houston');

-- Insert sample Products
INSERT INTO Products VALUES
(101, 'Laptop', 800.00, 'Electronics'),
(102, 'Headphones', 50.00, 'Electronics'),
(103, 'Coffee Maker', 120.00, 'Home Appliances'),
(104, 'Desk Chair', 200.00, 'Furniture'),
(105, 'Smartphone', 600.00, 'Electronics');

-- Insert sample Orders
INSERT INTO Orders VALUES
(1001, 1, '2025-08-01'),
(1002, 2, '2025-08-05'),
(1003, 1, '2025-08-10'),
(1004, 3, '2025-08-15'),
(1005, 4, '2025-08-20');

-- Insert sample OrderDetails
INSERT INTO OrderDetails VALUES
(1, 1001, 101, 1),   -- Alice bought Laptop
(2, 1001, 102, 2),   -- Alice bought 2 Headphones
(3, 1002, 105, 1),   -- Bob bought Smartphone
(4, 1003, 104, 1),   -- Alice bought Desk Chair
(5, 1004, 103, 1),   -- Charlie bought Coffee Maker
(6, 1005, 101, 1),   -- Diana bought Laptop
(7, 1005, 105, 2);   -- Diana bought 2 Smartphones

-- 1. Top 5 Best-Selling Products
SELECT P.ProductName, SUM(OD.Quantity) AS TotalSold
FROM OrderDetails OD
JOIN Products P ON OD.ProductID = P.ProductID
GROUP BY P.ProductName
ORDER BY TotalSold DESC
LIMIT 5;

-- 2. Total Revenue Generated
SELECT SUM(P.Price * OD.Quantity) AS TotalRevenue
FROM OrderDetails OD
JOIN Products P ON OD.ProductID = P.ProductID;

-- 3. Customers with more than 1 order
SELECT C.Name, COUNT(O.OrderID) AS TotalOrders
FROM Customers C
JOIN Orders O ON C.CustomerID = O.CustomerID
GROUP BY C.Name
HAVING COUNT(O.OrderID) > 1;

-- 4. Most Popular Product Category
SELECT P.Category, SUM(OD.Quantity) AS TotalSold
FROM OrderDetails OD
JOIN Products P ON OD.ProductID = P.ProductID
GROUP BY P.Category
ORDER BY TotalSold DESC
LIMIT 1;

-- 5. Order History for a Specific Customer (e.g., Alice)
SELECT C.Name, O.OrderDate, P.ProductName, OD.Quantity
FROM Customers C
JOIN Orders O ON C.CustomerID = O.CustomerID
JOIN OrderDetails OD ON O.OrderID = OD.OrderID
JOIN Products P ON OD.ProductID = P.ProductID
WHERE C.Name = 'Alice Johnson';

