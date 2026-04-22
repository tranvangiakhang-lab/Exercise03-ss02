CREATE DATABASE MarketingDB;
USE MarketingDB;

CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    Age INT CHECK (Age >= 0 AND Age <= 120)
);

CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY,
    OrderDate DATE DEFAULT GETDATE(),
    TotalAmount DECIMAL(18,2) CHECK (TotalAmount >= 0),
    CustomerID INT NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES CUSTOMERS(CustomerID)
);

INSERT INTO CUSTOMERS (CustomerID, FullName, Email, Age)
VALUES
(1, N'Nguyễn Văn A', 'vana@example.com', 30),
(2, N'Trần Thị B', 'thib@example.com', 25),
(3, N'Lê Văn C', 'vanc@example.com', 40);

INSERT INTO ORDERS (OrderID, TotalAmount, CustomerID)
VALUES
(101, 1500000, 1),
(102, 2500000, 2),
(103, 500000, 1);