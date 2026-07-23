INSERT INTO Returns
(OrderID, ReturnReason, ReturnDate, RefundAmount)
VALUES
(7, 'Damaged Product', '2024-01-15', 19225.00),
(18, 'Wrong Item Delivered', '2024-01-26', 5960.00),
(27, 'Product Defect', '2024-02-12', 18045.00),
(38, 'Size Issue', '2024-03-12', 19802.50),
(9, 'Customer Changed Mind', '2024-01-18', 6266.00),
(16, 'Packaging Damage', '2024-01-24', 2190.00),
(29, 'Duplicate Order', '2024-02-15', 2670.00),
(40, 'Late Delivery', '2024-03-15', 5962.50),
(5, 'Quality Issue', '2024-01-12', 8100.00),
(35, 'Received Wrong Color', '2024-03-10', 16470.00);


SELECT * FROM Returns;