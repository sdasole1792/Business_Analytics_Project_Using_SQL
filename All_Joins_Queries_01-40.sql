USE BusinessAnalytics;

# ==============
# INNER JOINS
# ==============

# 1 Display each employee along with their region name.
SELECT
	e.EmployeeName,
    e.Department,
    e.EmployeeID,
    e.Salary,
    r.RegionName
FROM Employees e
INNER JOIN Regions r
WHERE e.RegionID = e.RegionID;

# 2 Display every product with its category name.
SELECT 
	p.ProductID,
	p.ProductName,
    p.Price,
    c.CategoryName,
    p.Stock
FROM Products p
INNER JOIN Categories c
ON c.CategoryID = p.CategoryID;

# 3 Display every product with its supplier name.
SELECT 
	p.ProductName,
    p.Price,
    p.Stock,
    s.SupplierID,
    s.SupplierName
FROM Products p
INNER JOIN Suppliers s
ON s.SupplierID = p.SupplierID;

# 4 Display each order along with the customer name.
SELECT 
	c.CustomerName,
    o.OrderDate,
    o.Status
FROM Orders o
INNER JOIN Customers c
ON o.CustomerID = c.CustomerID;

# 5 Display each order along with the employee who handled it.
SELECT 
	e.EmployeeName,
    e.Department,
    e.Salary,
    o.OrderDate,
    o.Status
FROM Orders o
INNER JOIN Employees e
ON e.EmployeeID = o.EmployeeID;

# 6 Display order details with product names.
SELECT 
	p.ProductName,
	o.OrderID,
    o.Quantity,
    o.UnitPrice,
    o.Discount
FROM OrderDetails o
INNER JOIN Products p
ON o.ProductID = p.ProductID;

# 7 Display payment details along with the customer name.
SELECT 
	c.CustomerName,
    p.PaymentID,
    p.PaymentMethod,
    p.Amount,
    p.PaymentDate
FROM Payments p
INNER JOIN Orders o
ON o.OrderID = p.OrderID
INNER JOIN Customers c
ON c.CustomerID = o.CustomerID;

# 8 Display return details with customer names.
SELECT
	r.ReturnID,
    c.CustomerName,
    r.ReturnReason,
    r.ReturnDate,
    r.RefundAmount
FROM Returns r
INNER JOIN Orders o
ON o.OrderID = r.OrderID
INNER JOIN Customers c
ON c.CustomerID = o.CustomerID;

# 9 Display products along with both category name and supplier name.
SELECT 
	p.ProductID,
    p.ProductName,
    c.CategoryName,
    s.SupplierName,
    p.Price,
    p.Stock
FROM Products p
INNER JOIN Suppliers s 
ON p.SupplierID = s.SupplierID
INNER JOIN Categories c
ON c.CategoryID = p.CategoryID;

# 10 Display complete order information including customer name and employee name.
SELECT
    o.OrderID,
    c.CustomerName,
    e.EmployeeName,
    o.OrderDate,
    o.Status
FROM Orders o
INNER JOIN Customers c
ON o.CustomerID = c.CustomerID
INNER JOIN Employees e
ON o.EmployeeID = e.EmployeeID;

# ========================
# Multi-Table INNER JOIN
# ========================

# 11 Display complete order information including customer name, employee name, payment amount, and payment method.
# 12 Display each ordered product with customer name.
# 13 Display product name, category name, supplier name, and stock.
# 14 Display customer name, product name, quantity purchased, and order date.
# 15 Display employee name, customer name, and order status.
# 16 Display product name, payment method, and payment amount.
# 17 Display return details along with customer name and payment amount.
# 18 Display employee name, region name, customer name, and order date.
# 19 Display customer name, ordered product, category, supplier, quantity, and payment amount.
# 20 Generate a complete sales report showing order, customer, employee, product, category, supplier, payment, and order status.
  
  
  
  # =============
  # LEFT JOINS
  # =============
  
# 21 Display all customers and their orders, including customers who have not placed any orders.
# 22 Display all employees and the orders handled by them, including employees who have not handled any orders.
# 23 Display all products and their order details, including products that have never been ordered.
# 24 Display all suppliers and their products, including suppliers with no products.
# 25 Display all categories and their products, including categories with no products.
# 26 Display customers who have never placed an order.
# 27 Display employees who have never handled an order.
# 28 Display products that have never been ordered.
# 29 Display suppliers who do not supply any products.
# 30 Generate a report showing all customers, their orders, payments, and returns, including customers who have never ordered anything.

 
 # =============
 # RIGHT JOINS
 # =============
 
# 31 Display all regions and the employees assigned to them, including regions with no employees.
# 32 Display all categories and their products, including categories without products.
# 33 Display all suppliers and their products, including suppliers with no products.
# 34  Display all customers and their orders, including customers who have not placed any orders.
# 35 Display all employees and the orders they handled, including employees with no orders.


# =============
# CROSS JOINS
# =============

# 36 Display every possible combination of customers and products.
# 37 Display every possible combination of employees and regions.
# 38  Display every possible combination of suppliers and categories.
# 39 Display every possible combination of products and payment methods.
# 40 Generate every possible combination of customers, employees, and regions.

 