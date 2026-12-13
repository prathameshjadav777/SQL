CREATE DATABASE DataDigger;

USE DataDigger;

SHOW DATABASES;


CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Address VARCHAR(255)
);

DESC Customers;


INSERT INTO Customers (Name, Email, Address)
VALUES
('pratham', 'pratham@gmail.com', 'Surat, Gujarat'),
('Jeet', 'jeet@gmail.com', 'Mumbai, Maharashtra'),
('Dhanush', 'dhanush@gmail.com', 'Ahmedabad, Gujarat'),
('Esha', 'esha@gmail.com', 'Pune, Maharashtra'),
('Ronit', 'ronit@gmail.com', 'Vadodara, Gujarat');

SELECT * FROM Customers;

UPDATE Customers
SET Address = 'Surat, Gujarat'
WHERE CustomerID = 2;

SELECT *
FROM Customers
WHERE Name = 'pratham';

DELETE FROM Customers
WHERE CustomerID = 5;

SELECT * FROM Customers;


CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
);


INSERT INTO Orders (CustomerID, OrderDate, TotalAmount)
VALUES
(1, CURDATE() - INTERVAL 2 DAY, 2500.00),
(2, CURDATE() - INTERVAL 5 DAY, 3500.00),
(3, CURDATE() - INTERVAL 10 DAY, 1800.00),
(1, CURDATE() - INTERVAL 15 DAY, 4200.00),
(4, CURDATE() - INTERVAL 40 DAY, 1200.00);

SELECT * FROM Orders;

SELECT *
FROM Orders
WHERE CustomerID = 1;

SELECT *
FROM Orders
WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY;

SELECT MAX(TotalAmount) AS Highest_Order
FROM Orders;

SELECT MIN(TotalAmount) AS Lowest_Order
FROM Orders;

SELECT AVG(TotalAmount) AS Average_Order
FROM Orders;

DELETE FROM Orders
WHERE OrderID = 5;


CREATE TABLE Products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL
);


INSERT INTO Products (ProductName, Price, Stock)
VALUES
('Laptop', 50000.00, 10),
('Mouse', 800.00, 50),
('Keyboard', 1500.00, 30),
('Headphones', 2000.00, 20),
('Webcam', 1200.00, 0);

SELECT * FROM Products;

SELECT * FROM Products;

SELECT *
FROM Products
ORDER BY Price DESC;

UPDATE Products
SET Price = 900.00
WHERE ProductID = 2;

SELECT *
FROM Products
WHERE Price BETWEEN 500 AND 2000;

SELECT MAX(Price) AS Highest_Price
FROM Products;

SELECT MIN(Price) AS Lowest_Price
FROM Products;


CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    SubTotal DECIMAL(10,2) NOT NULL,

    FOREIGN KEY (OrderID)
    REFERENCES Orders(OrderID),

    FOREIGN KEY (ProductID)
    REFERENCES Products(ProductID)
);


INSERT INTO OrderDetails
(OrderID, ProductID, Quantity, SubTotal)
VALUES
(1, 2, 2, 1600.00),
(1, 3, 1, 1500.00),
(2, 4, 1, 2000.00),
(3, 2, 1, 800.00),
(4, 3, 2, 3000.00);

SELECT * FROM OrderDetails;

SELECT *
FROM OrderDetails
WHERE OrderID = 1;

SELECT SUM(SubTotal) AS Total_Revenue
FROM OrderDetails;

SELECT
    p.ProductID,
    p.ProductName,
    SUM(od.Quantity) AS Total_Ordered
FROM Products p
JOIN OrderDetails od
ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY Total_Ordered DESC
LIMIT 3;

SELECT
    ProductID,
    COUNT(*) AS Times_Sold
FROM OrderDetails
WHERE ProductID = 2
GROUP BY ProductID;

SELECT * FROM OrderDetails;

SELECT
    c.Name,
    o.OrderID,
    p.ProductName,
    od.Quantity,
    od.SubTotal
FROM Customers c
JOIN Orders o
ON c.CustomerID = o.CustomerID
JOIN OrderDetails od
ON o.OrderID = od.OrderID
JOIN Products p
ON od.ProductID = p.ProductID;

DELETE FROM Customers
WHERE CustomerID = 5;

DELETE FROM Orders
WHERE OrderID = 5;

