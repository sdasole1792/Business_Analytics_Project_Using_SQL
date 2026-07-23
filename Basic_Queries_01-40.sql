USE BusinessAnalytics;

# 1. Display all details of every employee.
SELECT * FROM Employees;

# 2. Display only employee names and departments.
SELECT EmployeeName, Department
FROM employees; 

# 3. Display all employees working in the Sales department.
SELECT * 
FROM employees
WHERE Department = 'Sales';

# 4. Display all products costing more than ₹10,000.
SELECT ProductName, Price
FROM Products
WHERE Price > 10000;

# 5. Display employees whose salary is between ₹50,000 and ₹70,000.
SELECT * 
FROM Employees
WHERE Salary BETWEEN 50000 AND 70000;

# 6. Display customers who belong to Pune or Mumbai
SELECT * 
FROM Customers
WHERE City IN ('Pune','Mumbai');

# 7. Display all product names in alphabetical order.
SELECT ProductName
FROM Products
ORDER BY ProductName ASC;

# 8. Display the top 5 most expensive products.
SELECT *
FROM Products
ORDER BY Price DESC
LIMIT 5 ;

# 9. Find customers whose names start with the letter 'A'.
SELECT *
FROM Customers
WHERE CustomerName LIKE 'A%';

# 10. Display all unique customer cities.
SELECT 
DISTINCT City 
FROM Customers;

# 11. Display all female customers.
SELECT * 
FROM Customers 
WHERE Gender = 'Female';

# 12. Display all male customers.
SELECT * 
FROM Customers 
WHERE Gender = 'Male';

# 13. Display all products having stock greater than 50.
SELECT *
FROM Products
WHERE Stock > 50;

# 14. Display all products having stock less than 20.
SELECT *
FROM Products
WHERE Stock < 20;

# 15. Display employees whose salary is greater than ₹60,000.
SELECT * 
FROM Employees
WHERE Salary > 60000;

# 16. Display employees whose salary is less than ₹50,000.
SELECT * 
FROM Employees
WHERE Salary < 50000;

# 17. Display all products whose price is between ₹500 and ₹5,000.
SELECT *
FROM Products
WHERE Price BETWEEN 500 AND 5000;

# 18. Display all customers whose names end with 'Patil'.
SELECT *
FROM Customers
WHERE CustomerName LIKE '%Patil';

# 19. Display all customers whose names contain 'Sharma'.
SELECT *
FROM Customers
WHERE CustomerName LIKE '%Sharma%';

# 20. Display all products except those belonging to Category ID 1 (Electronics).
SELECT *
FROM Products
WHERE CategoryID != 1;
# ----Alternative----
SELECT *
FROM Products
WHERE CategoryID <> 1;

# 21. Display employees who work in the Sales department and earn more than ₹50,000.
SELECT *
FROM Employees
WHERE Department = 'Sales' AND Salary>50000;

# 22. Display customers who belong to Pune and are Male.
SELECT *
FROM Customers
WHERE City = 'Pune' AND Gender = 'Male
';
# 23. Display employees who work in either the HR or IT department.
SELECT *
FROM Employees
WHERE Department IN ('HR','IT');

# 24. Display products whose price is greater than ₹5,000 and stock is more than 20.
SELECT *
FROM Products
WHERE Price>5000 AND Stock>20;

# 25. Display all orders that were Delivered.
SELECT *
FROM Orders 
WHERE Status = 'Delivered';

# 26. Display all orders that are not Delivered.
SELECT *
FROM Orders 
WHERE Status != 'Delivered';

# 27. Display all orders placed during January 2024.
SELECT *
FROM Orders 
WHERE OrderDate > '2024-1-1' AND  OrderDate < '2024-1-31';

# 28. Display the latest 5 orders.
SELECT *
FROM Orders
ORDER BY OrderDate DESC 
LIMIT 5;

# 29.Display products ordered by stock in descending order.
SELECT *
FROM Products
ORDER BY Stock DESC;

# 30. Display employee name, department, salary, and a new column named AnnualSalary.
SELECT 
EmployeeName,
Department,
Salary,
(Salary*12) as AnnualSalary
FROM Employees;




# 31. Display the first 5 customers after skipping the first 5 records.
SELECT *
FROM Customers
LIMIT 5 OFFSET 5;

# 32. Display all products whose CategoryID is not 1 or 2.
SELECT * 
FROM Products
WHERE CategoryId NOT IN (1,2);

# 33. Display employees whose salary is not between ₹50,000 and ₹60,000.
SELECT *
FROM Employees
WHERE Salary > 60000 OR Salary < 50000;

# 34. Display customers whose names end with 'a'.
SELECT *
FROM Customers
WHERE CustomerName LIKE '%a';

# 35. Display customers whose names have 'a' anywhere in the name.
SELECT *
FROM Customers
WHERE CustomerName LIKE '%a%';

# 36. Display products whose names start with 'S'.
SELECT *
FROM Customers
WHERE CustomerName LIKE 'S%';

# 37. Display products whose names end with 'Laptop'.
SELECT *
FROM Products
WHERE  ProductName LIKE '%Laptop';

# 38. Display all orders that are either Pending or Returned.
SELECT *
FROM Orders
WHERE Status IN ('Pending','Returned');

# 39. Display employee names, salaries, and a salary category using CASE.
SELECT 
	EmployeeName,
    Salary,
	CASE
	WHEN Salary >= 65000 THEN 'HighSalary'
	WHEN Salary >= 50000 THEN 'MediumSalary'
	ELSE 'LowSalary'
	END AS SalaryCategory
FROM Employees;

# 40. Display product name, price, and a price category.
SELECT 
	ProductName,
    Price,
	CASE
	WHEN Price >= 50000 THEN 'PREMIUM'
	WHEN Price >= 10000 THEN 'STANDARD'
	ELSE 'BUDGET'
	END AS ProductCategory
FROM Products;


