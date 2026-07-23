
-- REGIONS

CREATE TABLE Regions (
    RegionID INT PRIMARY KEY AUTO_INCREMENT,
    RegionName VARCHAR(50) NOT NULL
);



-- CATEGORIES

CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY AUTO_INCREMENT,
    CategoryName VARCHAR(100) NOT NULL
);



-- SUPPLIERS

CREATE TABLE Suppliers (
    SupplierID INT PRIMARY KEY AUTO_INCREMENT,
    SupplierName VARCHAR(100),
    City VARCHAR(50)
);



-- EMPLOYEES

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    EmployeeName VARCHAR(100),
    Department VARCHAR(50),
    Salary DECIMAL(10,2),
    RegionID INT,
    FOREIGN KEY (RegionID)
    REFERENCES Regions(RegionID)
);



-- CUSTOMERS

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100),
    Gender VARCHAR(10),
    City VARCHAR(50),
    Email VARCHAR(100)
);



-- PRODUCTS

CREATE TABLE Products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(100),
    CategoryID INT,
    SupplierID INT,
    Price DECIMAL(10,2),
    Stock INT,

    FOREIGN KEY(CategoryID)
    REFERENCES Categories(CategoryID),

    FOREIGN KEY(SupplierID)
    REFERENCES Suppliers(SupplierID)
);



-- ORDERS

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    EmployeeID INT,
    OrderDate DATE,
    Status VARCHAR(30),

    FOREIGN KEY(CustomerID)
    REFERENCES Customers(CustomerID),

    FOREIGN KEY(EmployeeID)
    REFERENCES Employees(EmployeeID)
);



-- ORDER DETAILS

CREATE TABLE OrderDetails (

    OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,

    OrderID INT,

    ProductID INT,

    Quantity INT,

    UnitPrice DECIMAL(10,2),

    Discount DECIMAL(5,2),

    FOREIGN KEY(OrderID)
    REFERENCES Orders(OrderID),

    FOREIGN KEY(ProductID)
    REFERENCES Products(ProductID)

);



-- PAYMENTS

CREATE TABLE Payments (

    PaymentID INT PRIMARY KEY AUTO_INCREMENT,

    OrderID INT,

    PaymentMethod VARCHAR(30),

    Amount DECIMAL(10,2),

    PaymentDate DATE,

    FOREIGN KEY(OrderID)
    REFERENCES Orders(OrderID)

);



-- RETURNS

CREATE TABLE Returns (

    ReturnID INT PRIMARY KEY AUTO_INCREMENT,

    OrderID INT,

    ReturnReason VARCHAR(100),

    ReturnDate DATE,

    RefundAmount DECIMAL(10,2),

    FOREIGN KEY(OrderID)
    REFERENCES Orders(OrderID)

);