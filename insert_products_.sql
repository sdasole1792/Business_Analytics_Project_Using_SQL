INSERT INTO Products
(ProductName, CategoryID, SupplierID, Price, Stock)
VALUES

-- Electronics
('Dell Inspiron Laptop',1,1,55000.00,25),
('HP Pavilion Laptop',1,2,62000.00,18),
('Samsung Galaxy Tablet',1,3,32000.00,30),
('LG LED Monitor',1,4,18000.00,20),

-- Furniture
('Office Chair',2,5,6500.00,40),
('Wooden Office Desk',2,5,12000.00,15),

-- Office Supplies
('Laser Printer',3,2,15000.00,12),
('Wireless Keyboard',3,1,1800.00,60),

-- Stationery
('Classmate Notebook Pack',4,6,350.00,200),
('Ball Pen Pack',4,6,150.00,300),

-- Fashion
('Nike Running Shoes',5,7,5500.00,35),
('Adidas Sports Shoes',5,10,6000.00,28),

-- Sports
('Football',6,7,900.00,75),
('Cricket Bat',6,10,2200.00,45),

-- Books
('SQL for Beginners',7,6,650.00,90),
('Python Programming Guide',7,6,850.00,70),

-- Groceries
('Nestle Coffee',8,8,450.00,120),
('Corn Flakes',8,8,320.00,100),
('Shampoo',8,9,280.00,150),
('Face Wash',8,9,220.00,180);


SELECT * FROM Products;