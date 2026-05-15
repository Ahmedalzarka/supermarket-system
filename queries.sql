-- Query 1: full sale info using inner join
SELECT s.SaleID, s.SaleDate, c.CustomerName, ca.CashierName, s.TotalAmount
FROM tbl_Sale s
INNER JOIN tbl_Customer c ON s.CustomerID = c.CustomerID
INNER JOIN tbl_Cashier ca ON s.CashierID = ca.CashierID
ORDER BY s.SaleDate;


-- Query 2: all products and whether they were sold using left join
SELECT p.ProductName, p.ProductPrice, si.SaleID
FROM tbl_Product p
LEFT JOIN tbl_Sale_Item si ON p.ProductID = si.ProductID
ORDER BY p.ProductName;


-- Query 3: all suppliers and their products using right join
SELECT s.SupplierName, p.ProductName, p.ProductPrice
FROM tbl_Product p
RIGHT JOIN tbl_Supplier s ON p.SupplierID = s.SupplierID
ORDER BY s.SupplierName;


-- Query 4: suppliers who provide more than one product
SELECT s.SupplierName, COUNT(p.ProductID) AS ProductCount
FROM tbl_Supplier s
JOIN tbl_Product p ON s.SupplierID = p.SupplierID
GROUP BY s.SupplierName
HAVING COUNT(p.ProductID) > 1
ORDER BY ProductCount DESC;


-- Query 5: managers who approved refunds totaling more than 25
SELECT m.ManagerName, COUNT(r.RefundID) AS RefundCount, SUM(r.Amount) AS TotalRefunded
FROM tbl_Manager m
JOIN tbl_Refund r ON m.ManagerID = r.ManagerID
GROUP BY m.ManagerName
HAVING SUM(r.Amount) > 25
ORDER BY TotalRefunded DESC;


-- Query 6: daily revenue with number of sales per day
SELECT SaleDate, COUNT(SaleID) AS NumSales, SUM(TotalAmount) AS DailyRevenue
FROM tbl_Sale
GROUP BY SaleDate
ORDER BY SaleDate;


-- Query 7: customers who spent above the overall average
SELECT c.CustomerName, s.TotalAmount
FROM tbl_Sale s
JOIN tbl_Customer c ON s.CustomerID = c.CustomerID
WHERE s.TotalAmount > (SELECT AVG(TotalAmount) FROM tbl_Sale)
ORDER BY s.TotalAmount DESC;


-- Query 8: products that were never sold
SELECT ProductName, ProductStockQuantity
FROM tbl_Product
WHERE ProductID NOT IN (SELECT DISTINCT ProductID FROM tbl_Sale_Item);


-- Query 9: label each customer as VIP, Regular, or New based on total spending
SELECT c.CustomerName, SUM(s.TotalAmount) AS TotalSpent,
    CASE
        WHEN SUM(s.TotalAmount) >= 500 THEN 'VIP'
        WHEN SUM(s.TotalAmount) >= 300 THEN 'Regular'
        ELSE 'New'
    END AS CustomerType
FROM tbl_Sale s
JOIN tbl_Customer c ON s.CustomerID = c.CustomerID
GROUP BY c.CustomerName
ORDER BY TotalSpent DESC;


-- Query 10: show stock status for every product
SELECT ProductName, ProductStockQuantity,
    CASE
        WHEN ProductStockQuantity < 50 THEN 'Critical'
        WHEN ProductStockQuantity < 100 THEN 'Low'
        ELSE 'OK'
    END AS StockStatus
FROM tbl_Product
ORDER BY ProductStockQuantity ASC;


-- Query 11: insert a new sale record
INSERT INTO tbl_Sale (SaleID, SaleDate, TotalAmount, CustomerID, CashierID)
SELECT MAX(SaleID)+1, '2025-05-21', 185, 3, 5
FROM tbl_Sale;


-- Query 12: add one item to the new sale
INSERT INTO tbl_Sale_Item (SaleID, ItemID, Quantity, UnitPrice, ProductID)
SELECT MAX(SaleID), 1, 2, 30, 3
FROM tbl_Sale;


-- Query 13: record the payment for the new sale
INSERT INTO tbl_Payment (PaymentID, PaymentMethod, Amount, SaleID)
SELECT MAX(PaymentID)+1, 'Card', 185, (SELECT MAX(SaleID) FROM tbl_Sale)
FROM tbl_Payment;


-- Query 14: deduct sold quantity from stock
UPDATE tbl_Product
SET ProductStockQuantity = ProductStockQuantity - 2
WHERE ProductID = 3;


-- Query 15: delete the most recent refund record
DELETE FROM tbl_Refund
ORDER BY RefundID DESC
LIMIT 1;


-- Query 16: verify the new sale is saved correctly
SELECT s.SaleID, s.SaleDate, c.CustomerName, ca.CashierName,
       p.ProductName, si.Quantity, si.UnitPrice,
       (si.Quantity * si.UnitPrice) AS LineTotal, pay.PaymentMethod
FROM tbl_Sale s
JOIN tbl_Customer c ON s.CustomerID = c.CustomerID
JOIN tbl_Cashier ca ON s.CashierID = ca.CashierID
JOIN tbl_Sale_Item si ON s.SaleID = si.SaleID
JOIN tbl_Product p ON si.ProductID = p.ProductID
JOIN tbl_Payment pay ON s.SaleID = pay.SaleID
WHERE s.SaleID = (SELECT MAX(SaleID) FROM tbl_Sale AS tmp);
