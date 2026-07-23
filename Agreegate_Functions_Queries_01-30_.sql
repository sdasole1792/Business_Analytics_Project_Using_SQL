USE BusinessAnalytics;

# 1. Find the total number of customers.
SELECT COUNT(*) 
FROM Customers; 

# 2 Find the total number of employees.
SELECT COUNT(*) as TotalEmployees
FROM Employees; 

# 3 Find the total number of products.
SELECT COUNT(*) as TotalProducts
FROM Products; 

# 4 Find the total stock available in the inventory.
SELECT SUM(Stock) as TotalStock
FROM Products;

# 5 Find the total salary paid to all employees.
SELECT SUM(Salary) as TotalSalary
FROM Employees;

# 6 Find the average salary of employees.
SELECT AVG(Salary) as AverageSalary
FROM Employees;

# 7 Find the average product price.
SELECT AVG(Price) as AveragePrice
FROM Products;

# 8 Find the highest employee salary.
SELECT MAX(Salary) as MaxSalary
FROM Employees;

# 9 Find the lowest product price.
SELECT MIN(Price) as MinimumPrice
FROM Products;

# 10 Find the difference between the highest and lowest employee salary.
SELECT (MAX(Salary) - MIN(Salary)) as Difference
FROM Employees;

# 11 Find the number of employees in each department.
SELECT 
	Department, 
	COUNT(*) as TotalEmployees
FROM Employees
GROUP BY Department;

# 12 Find the average salary of each department.
SELECT 
	Department, 
	AVG(Salary) as TotalEmployees 
FROM Employees
GROUP BY Department;

# 13 Find the highest salary in each department.
SELECT Department, MAX(Salary) as MaxSalary
FROM Employees
GROUP BY Department;

# 14 Find the total salary paid in each department.
SELECT Department, SUM(Salary) as TotalSalary
FROM Employees
GROUP BY Department;

# 15 Find the number of customers in each city.
SELECT City, COUNT(*) as TotalCustomers
FROM Customers
GROUP BY City;

# 16 Find the number of products in each category.
SELECT CategoryID, COUNT(*) as TotalProducts
FROM Products
GROUP BY CategoryID;

# 17 Find the total stock available in each category.
SELECT CategoryID, COUNT(*) as AvailableStock
FROM Products
GROUP BY CategoryID;

# 18 Find the average product price in each category.
SELECT CategoryID, AVG(Price) as AveragePrice
FROM Products
GROUP BY CategoryID;

# 19 Find the number of orders for each order status.
SELECT Status, COUNT(*) as TotalOrders
FROM Orders
GROUP BY Status;

# 20 Find the total payment amount collected through each payment method.
SELECT PaymentMethod , SUM(Amount) as TotalCollection
FROM Payments
GROUP BY PaymentMethod;

# 21 Display departments having more than 1 employee.
SELECT Department
FROM Employees 
GROUP BY Department
HAVING COUNT(*)>1;

# 22 Display cities having more than 1 customer.
SELECT 
	City,
    COUNT(*) AS TotalCustomers
FROM Customers
GROUP BY City
HAVING COUNT(*)>1;

# 23 Display categories having more than 2 products.
SELECT CategoryID, COUNT(*) as TotalProducts
FROM Products
GROUP BY CategoryID
HAVING COUNT(*) > 2;

# 24 Display payment methods whose total collection is greater than ₹50,000.
SELECT PaymentMethod, SUM(Amount) as TotalCollection
FROM Payments
GROUP BY PaymentMethod
HAVING SUM(Amount) > 50000;

# 25 Display departments whose average salary is greater than ₹55,000.
SELECT Department, AVG(Salary) as AverageSalary
FROM Employees 
GROUP BY Department
HAVING AVG(Salary) > 55000;

# 26 Display suppliers supplying more than 1 product.
SELECT SupplierID, COUNT(*) AS TotalProducts
FROM Products
GROUP BY SupplierID
HAVING COUNT(*) > 1;

# 27 Display customers who have placed more than 1 order.
SELECT
    CustomerID,
    COUNT(*) AS TotalOrders
FROM Orders
GROUP BY CustomerID
HAVING COUNT(*) > 1;

# 28 Display employees who have handled more than 3 orders.
SELECT EmployeeID, COUNT(*) AS OrdersHandled
FROM Orders
GROUP BY EmployeeID
HAVING COUNT(*) > 3;

# 29 Display categories whose total stock is greater than 100.
SELECT CategoryID, SUM(Stock) AS TotalStock
FROM Products
GROUP BY CategoryID
HAVING SUM(Stock) > 100;

# 30 Display payment methods having more than 5 transactions.
SELECT PaymentMethod, COUNT(*) AS TotalTransactions
FROM Payments
GROUP BY PaymentMethod
HAVING COUNT(*) > 5;

