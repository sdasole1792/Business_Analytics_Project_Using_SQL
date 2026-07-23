INSERT INTO Orders
(CustomerID, EmployeeID, OrderDate, Status)
VALUES

(1,1,'2024-01-05','Delivered'),
(2,2,'2024-01-06','Delivered'),
(3,3,'2024-01-07','Pending'),
(4,4,'2024-01-08','Delivered'),
(5,5,'2024-01-09','Cancelled'),
(6,6,'2024-01-10','Delivered'),
(7,7,'2024-01-11','Returned'),
(8,8,'2024-01-12','Delivered'),
(9,9,'2024-01-13','Pending'),
(10,10,'2024-01-14','Delivered'),

(11,1,'2024-01-15','Delivered'),
(12,2,'2024-01-16','Pending'),
(13,3,'2024-01-17','Delivered'),
(14,4,'2024-01-18','Delivered'),
(15,5,'2024-01-19','Cancelled'),
(16,6,'2024-01-20','Delivered'),
(17,7,'2024-01-21','Delivered'),
(18,8,'2024-01-22','Returned'),
(19,9,'2024-01-23','Delivered'),
(20,10,'2024-01-24','Pending'),

(1,2,'2024-02-01','Delivered'),
(3,4,'2024-02-02','Delivered'),
(5,6,'2024-02-03','Pending'),
(7,8,'2024-02-04','Delivered'),
(9,10,'2024-02-05','Cancelled'),
(11,1,'2024-02-06','Delivered'),
(13,3,'2024-02-07','Returned'),
(15,5,'2024-02-08','Delivered'),
(17,7,'2024-02-09','Pending'),
(19,9,'2024-02-10','Delivered'),

(2,10,'2024-03-01','Delivered'),
(4,9,'2024-03-02','Pending'),
(6,8,'2024-03-03','Delivered'),
(8,7,'2024-03-04','Delivered'),
(10,6,'2024-03-05','Cancelled'),
(12,5,'2024-03-06','Delivered'),
(14,4,'2024-03-07','Delivered'),
(16,3,'2024-03-08','Returned'),
(18,2,'2024-03-09','Delivered'),
(20,1,'2024-03-10','Pending');


SELECT * FROM Orders;