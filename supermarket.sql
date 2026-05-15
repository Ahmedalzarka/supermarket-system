CREATE TABLE tbl_Customer (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    CustomerPhone VARCHAR(20)
);
CREATE TABLE tbl_Manager (
	ManagerID INT PRIMARY KEY,
	ManagerName VARCHAR (100) NOT NULL,
	ManagerEmail VARCHAR (100) UNIQUE
);
CREATE TABLE tbl_Supplier (
	SupplierID INT PRIMARY KEY,
    SupplierName VARCHAR(100) NOT NULL,
    SupplierEmail VARCHAR(100) UNIQUE
);
CREATE TABLE tbl_Cashier (
	CashierID INT PRIMARY KEY,
    CashierName VARCHAR(100) NOT NULL,
    CashierEmail VARCHAR(100) UNIQUE,
    ManagerID INT,
    FOREIGN KEY (ManagerID) REFERENCES tbl_Manager(ManagerID)
);
CREATE TABLE tbl_Product (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    ProductPrice DECIMAL(10,2)CHECK (ProductPrice > 0),
    ProductStockQuantity INT CHECK (ProductStockQuantity >= 0),
    SupplierID INT,
    FOREIGN KEY (SupplierID) REFERENCES tbl_Supplier(SupplierID)
);
CREATE TABLE tbl_Sale (
    SaleID INT PRIMARY KEY,
    SaleDate DATE DEFAULT GETDATE(),
    TotalAmount DECIMAL(10,2) CHECK (TotalAmount > 0),
    CustomerID INT,
    CashierID INT,
	ItemID INT,
    FOREIGN KEY (CustomerID) REFERENCES tbl_Customer(CustomerID),
    FOREIGN KEY (CashierID) REFERENCES tbl_Cashier(CashierID),
);
ALTER TABLE tbl_Sale
DROP COLUMN ItemID;

CREATE TABLE tbl_Payment (
    PaymentID INT PRIMARY KEY,
    PaymentMethod VARCHAR(50) CHECK (PaymentMethod IN ('Cash', 'Card', 'Online')),
    Amount DECIMAL(10,2),
    SaleID INT,
    FOREIGN KEY (SaleID) REFERENCES tbl_Sale(SaleID)
);
CREATE TABLE tbl_Purchase (
    PurchaseID INT PRIMARY KEY,
    PurchaseDate DATE DEFAULT GETDATE(),
    TotalAmount DECIMAL(10,2),
    SupplierID INT,
    ManagerID INT,
    FOREIGN KEY (SupplierID) REFERENCES tbl_Supplier(SupplierID),
    FOREIGN KEY (ManagerID) REFERENCES tbl_Manager(ManagerID)
);
CREATE TABLE tbl_Refund (
    RefundID INT PRIMARY KEY,
    RefundDate DATE DEFAULT GETDATE(),
    Amount DECIMAL(10,2) CHECK (Amount > 0),
    SaleID INT,
    ManagerID INT,
    FOREIGN KEY (SaleID) REFERENCES tbl_Sale(SaleID),
    FOREIGN KEY (ManagerID) REFERENCES tbl_Manager(ManagerID)
);
CREATE TABLE tbl_Sale_Item (
    SaleID INT,
    ItemID INT,
	PRIMARY KEY (SaleID, ItemID),
    Quantity INT CHECK (Quantity > 0),
    UnitPrice DECIMAL(10,2),
    ProductID INT,
    FOREIGN KEY (SaleID) REFERENCES tbl_Sale(SaleID),
    FOREIGN KEY (ProductID) REFERENCES tbl_Product(ProductID)
);
CREATE TABLE tbl_Purchase_Item (
    ProductID INT,
    PurchaseID INT,
    PRIMARY KEY (ProductID,PurchaseID),
    FOREIGN KEY (ProductID) REFERENCES tbl_Product(ProductID),
    FOREIGN KEY (PurchaseID) REFERENCES tbl_Purchase(PurchaseID)
);

ALTER TABLE tbl_Customer
ADD CONSTRAINT UQ_CustomerPhone UNIQUE (CustomerPhone);

ALTER TABLE tbl_Product
ADD CONSTRAINT CHK_ProductPrice
CHECK (ProductPrice > 0);

CREATE INDEX idx_ProductName
ON tbl_Product(ProductName);

CREATE INDEX idx_SaleDate
ON tbl_Sale(SaleDate);

INSERT INTO tbl_Manager VALUES
(101,'Ahmed Hassan','ahmed@market.com'),
(102,'Mona Adel','mona@market.com'),
(103,'Karim Nabil','karim@market.com'),
(104,'Sara Ali','sara@market.com'),
(105,'Omar Tarek','omar@market.com'),
(106,'Laila Magdy','laila@market.com'),
(107,'Youssef Emad','youssef@market.com'),
(108,'Nour Salah','nour@market.com'),
(109,'Hany Samir','hany@market.com'),
(1010,'Mariam Fady','mariam@market.com'),
(1011,'Ali Mostafa','ali@market.com'),
(1012,'Reem Adel','reem@market.com'),
(1013,'Mahmoud Ashraf','mahmoud@market.com'),
(1014,'Nada Ibrahim','nada@market.com'),
(1015,'Salma Hossam','salma@market.com'),
(1016,'Tamer Adel','tamer@market.com'),
(1017,'Heba Khaled','heba@market.com'),
(1018,'Khaled Yassin','khaled@market.com'),
(1019,'Farah Nader','farah@market.com'),
(1020,'Amr Essam','amr@market.com');

INSERT INTO tbl_Supplier VALUES
(1,'Fresh Foods','freshfoods@mail.com'),
(2,'Daily Dairy','dairy@mail.com'),
(3,'Golden Bakery','bakery@mail.com'),
(4,'Pure Water','water@mail.com'),
(5,'Green Farm','green@mail.com'),
(6,'Snack House','snack@mail.com'),
(7,'Coffee Time','coffee@mail.com'),
(8,'Sweet Candy','candy@mail.com'),
(9,'Healthy Foods','healthy@mail.com'),
(10,'Ice Cream Co','icecream@mail.com'),
(11,'Fast Supply','fast@mail.com'),
(12,'Market Goods','goods@mail.com'),
(13,'Fruit Land','fruit@mail.com'),
(14,'Meat World','meat@mail.com'),
(15,'Frozen Food','frozen@mail.com'),
(16,'Juice Factory','juice@mail.com'),
(17,'Kitchen Supply','kitchen@mail.com'),
(18,'Organic Farm','organic@mail.com'),
(19,'Sea Foods','sea@mail.com'),
(20,'Rice Company','rice@mail.com');

INSERT INTO tbl_Customer VALUES
(1,'Ali Hassan','01010300001'),
(2,'Sara Ahmed','0101000002'),
(3,'Omar Khaled','0101000003'),
(4,'Mona Adel','0101000004'),
(5,'Hassan Samy','0101000005'),
(6,'Laila Nader','0101000006'),
(7,'Karim Essam','0101000007'),
(8,'Nour Tarek','0101000008'),
(9,'Heba Ali','0101000009'),
(10,'Youssef Emad','0101000010'),
(11,'Farah Magdy','0101000011'),
(12,'Salma Hossam','0101000012'),
(13,'Amr Mostafa','0101000013'),
(14,'Nada Fady','0101000014'),
(15,'Khaled Yassin','0101000015'),
(16,'Mariam Nabil','0101000016'),
(17,'Reem Ashraf','0101000017'),
(18,'Tamer Adel','0101000018'),
(19,'Hany Samir','0101000019'),
(20,'Mahmoud Ali','0101000020');

INSERT INTO tbl_Cashier VALUES
(1,'Omar Adel','omar@cashier.com',101),
(2,'Mona Tarek','mona@cashier.com',102),
(3,'Sara Samy','sara@cashier.com',103),
(4,'Ali Nader','ali@cashier.com',104),
(5,'Laila Hassan','laila@cashier.com',105),
(6,'Heba Ahmed','heba@cashier.com',106),
(7,'Karim Mostafa','karim@cashier.com',107),
(8,'Nour Essam','nour@cashier.com',108),
(9,'Amr Khaled','amr@cashier.com',109),
(10,'Farah Magdy','farah@cashier.com',1010),
(11,'Youssef Emad','youssef@cashier.com',1011),
(12,'Nada Ibrahim','nada@cashier.com',1012),
(13,'Salma Adel','salma@cashier.com',1013),
(14,'Tamer Fady','tamer@cashier.com',1014),
(15,'Reem Hossam','reem@cashier.com',1015),
(16,'Hany Ali','hany@cashier.com',1016),
(17,'Mahmoud Nabil','mahmoud@cashier.com',1017),
(18,'Mariam Ashraf','mariam@cashier.com',1018),
(19,'Khaled Samy','khaled@cashier.com',1019),
(20,'Ahmed Salah','ahmed@cashier.com',1020);

INSERT INTO tbl_Product VALUES
(1,'Milk',25,100,1),
(2,'Bread',5,200,3),
(3,'Rice',30,150,20),
(4,'Cheese',45,80,2),
(5,'Water',10,300,4),
(6,'Chocolate',20,120,8),
(7,'Coffee',60,70,7),
(8,'Ice Cream',35,90,10),
(9,'Apple Juice',25,110,16),
(10,'Chicken',120,50,14),
(11,'Fish',150,40,19),
(12,'Yogurt',15,130,2),
(13,'Butter',40,60,2),
(14,'Chips',12,170,6),
(15,'Candy',8,220,8),
(16,'Orange',18,140,13),
(17,'Banana',15,160,13),
(18,'Frozen Pizza',75,55,15),
(19,'Olive Oil',95,45,18),
(20,'Pasta',28,180,20);

INSERT INTO tbl_Sale VALUES
(1,'2025-05-01',150,1,1),
(2,'2025-05-02',200,2,2),
(3,'2025-05-03',120,3,3),
(4,'2025-05-04',300,4,4),
(5,'2025-05-05',250,5,5),
(6,'2025-05-06',400,6,6),
(7,'2025-05-07',175,7,7),
(8,'2025-05-08',220,8,8),
(9,'2025-05-09',350,9,9),
(10,'2025-05-10',180,10,10),
(11,'2025-05-11',275,11,11),
(12,'2025-05-12',320,12,12),
(13,'2025-05-13',290,13,13),
(14,'2025-05-14',310,14,14),
(15,'2025-05-15',450,15,15),
(16,'2025-05-16',500,16,16),
(17,'2025-05-17',600,17,17),
(18,'2025-05-18',700,18,18),
(19,'2025-05-19',800,19,19),
(20,'2025-05-20',900,20,20);

INSERT INTO tbl_Payment VALUES
(1,'Cash',150,1),
(2,'Card',200,2),
(3,'Online',120,3),
(4,'Cash',300,4),
(5,'Card',250,5),
(6,'Online',400,6),
(7,'Cash',175,7),
(8,'Card',220,8),
(9,'Online',350,9),
(10,'Cash',180,10),
(11,'Card',275,11),
(12,'Online',320,12),
(13,'Cash',290,13),
(14,'Card',310,14),
(15,'Online',450,15),
(16,'Cash',500,16),
(17,'Card',600,17),
(18,'Online',700,18),
(19,'Cash',800,19),
(20,'Card',900,20);

INSERT INTO tbl_Purchase VALUES
(1,'2025-04-01',1000,1,101),
(2,'2025-04-02',1200,2,102),
(3,'2025-04-03',1400,3,103),
(4,'2025-04-04',1600,4,104),
(5,'2025-04-05',1800,5,105),
(6,'2025-04-06',2000,6,106),
(7,'2025-04-07',2200,7,107),
(8,'2025-04-08',2400,8,108),
(9,'2025-04-09',2600,9,109),
(10,'2025-04-10',2800,10,1010),
(11,'2025-04-11',3000,11,1011),
(12,'2025-04-12',3200,12,1012),
(13,'2025-04-13',3400,13,1013),
(14,'2025-04-14',3600,14,1014),
(15,'2025-04-15',3800,15,1015),
(16,'2025-04-16',4000,16,1016),
(17,'2025-04-17',4200,17,1017),
(18,'2025-04-18',4400,18,1018),
(19,'2025-04-19',4600,19,1019),
(20,'2025-04-20',4800,20,1020);

INSERT INTO tbl_Refund VALUES
(1,'2025-05-02',20,1,101),
(2,'2025-05-03',15,2,102),
(3,'2025-05-04',25,3,103),
(4,'2025-05-05',30,4,104),
(5,'2025-05-06',18,5,105),
(6,'2025-05-07',22,6,106),
(7,'2025-05-08',35,7,107),
(8,'2025-05-09',40,8,108),
(9,'2025-05-10',12,9,109),
(10,'2025-05-11',28,10,1010),
(11,'2025-05-12',16,11,1011),
(12,'2025-05-13',24,12,1012),
(13,'2025-05-14',32,13,1013),
(14,'2025-05-15',26,14,1014),
(15,'2025-05-16',38,15,1015),
(16,'2025-05-17',45,16,1016),
(17,'2025-05-18',50,17,1017),
(18,'2025-05-19',60,18,1018),
(19,'2025-05-20',70,19,1019),
(20,'2025-05-21',80,20,1020);

INSERT INTO tbl_Sale_Item VALUES
(1,1,2,25,1),
(2,2,3,5,2),
(3,3,1,30,3),
(4,4,4,45,4),
(5,5,2,10,5),
(6,6,5,20,6),
(7,7,1,60,7),
(8,8,2,35,8),
(9,9,3,25,9),
(10,10,1,120,10),
(11,11,2,150,11),
(12,12,4,15,12),
(13,13,1,40,13),
(14,14,3,12,14),
(15,15,5,8,15),
(16,16,2,18,16),
(17,17,4,15,17),
(18,18,1,75,18),
(19,19,2,95,19),
(20,20,3,28,20);

INSERT INTO tbl_Purchase_Item VALUES
(1,1),
(2,2),
(3,3),
(4,4),
(5,5),
(6,6),
(7,7),
(8,8),
(9,9),
(10,10),
(11,11),
(12,12),
(13,13),
(14,14),
(15,15),
(16,16),
(17,17),
(18,18),
(19,19),
(20,20);

ALTER TABLE tbl_Customer
ADD CONSTRAINT UQ_CustomerPhone UNIQUE (CustomerPhone);

ALTER TABLE tbl_Product
ADD CONSTRAINT CHK_ProductPrice
CHECK (ProductPrice > 0);

CREATE INDEX idx_ProductName
ON tbl_Product(ProductName);

CREATE INDEX idx_SaleDate
ON tbl_Sale(SaleDate);

SELECT SaleDate, SUM(TotalAmount) AS DailyRevenue
FROM tbl_Sale
GROUP BY SaleDate
ORDER BY SaleDate;

SELECT TOP 5 p.ProductName, SUM(si.Quantity) AS TotalSold
FROM tbl_Sale_Item si
JOIN tbl_Product p ON si.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY TotalSold DESC;

SELECT c.CustomerName, SUM(s.TotalAmount) AS TotalSpent
FROM tbl_Sale s
JOIN tbl_Customer c ON s.CustomerID = c.CustomerID
GROUP BY c.CustomerName
ORDER BY TotalSpent DESC;

SELECT TOP 1 ca.CashierName, COUNT(s.SaleID) AS SalesCount
FROM tbl_Sale s
JOIN tbl_Cashier ca ON s.CashierID = ca.CashierID
GROUP BY ca.CashierName
ORDER BY SalesCount DESC;

SELECT ProductName, ProductStockQuantity
FROM tbl_Product
WHERE ProductStockQuantity < 60
ORDER BY ProductStockQuantity ASC;

SELECT TOP 1 PaymentMethod, COUNT(*) AS UsageCount
FROM tbl_Payment
GROUP BY PaymentMethod
ORDER BY UsageCount DESC;

SELECT m.ManagerName, COUNT(r.RefundID) AS RefundCount, SUM(r.Amount) AS TotalRefunded
FROM tbl_Refund r
JOIN tbl_Manager m ON r.ManagerID = m.ManagerID
GROUP BY m.ManagerName
ORDER BY TotalRefunded DESC;

SELECT p.ProductName
FROM tbl_Product p
WHERE p.ProductID NOT IN (SELECT DISTINCT ProductID FROM tbl_Sale_Item);

SELECT s.SupplierName, COUNT(p.ProductID) AS ProductCount
FROM tbl_Supplier s
JOIN tbl_Product p ON s.SupplierID = p.SupplierID
GROUP BY s.SupplierName
ORDER BY ProductCount DESC;

SELECT c.CustomerName, AVG(s.TotalAmount) AS AvgSpend
FROM tbl_Sale s
JOIN tbl_Customer c ON s.CustomerID = c.CustomerID
GROUP BY c.CustomerName
ORDER BY AvgSpend DESC;

SELECT s.SaleID, s.SaleDate, s.TotalAmount, r.Amount AS RefundAmount, r.RefundDate
FROM tbl_Sale s
JOIN tbl_Refund r ON s.SaleID = r.SaleID;

SELECT m.ManagerName, SUM(p.TotalAmount) AS TotalPurchased
FROM tbl_Purchase p
JOIN tbl_Manager m ON p.ManagerID = m.ManagerID
GROUP BY m.ManagerName
ORDER BY TotalPurchased DESC;

SELECT c.CustomerName, s.TotalAmount
FROM tbl_Sale s
JOIN tbl_Customer c ON s.CustomerID = c.CustomerID
WHERE s.TotalAmount > (SELECT AVG(TotalAmount) FROM tbl_Sale)
ORDER BY s.TotalAmount DESC;

SELECT p.ProductName, SUM(si.Quantity * si.UnitPrice) AS TotalRevenue
FROM tbl_Sale_Item si
JOIN tbl_Product p ON si.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY TotalRevenue DESC;

SELECT ca.CashierName, ca.CashierEmail
FROM tbl_Cashier ca
WHERE ca.ManagerID = 101;

SELECT
    (SELECT SUM(TotalAmount) FROM tbl_Purchase) AS TotalPurchaseCost,
    (SELECT SUM(TotalAmount) FROM tbl_Sale) AS TotalSalesRevenue,
    (SELECT SUM(TotalAmount) FROM tbl_Sale) - (SELECT SUM(TotalAmount) FROM tbl_Purchase) AS NetProfit;

SELECT p.ProductName
FROM tbl_Product p
JOIN tbl_Purchase_Item pi ON p.ProductID = pi.ProductID
WHERE p.ProductID NOT IN (SELECT DISTINCT ProductID FROM tbl_Sale_Item);

SELECT TOP 1 m.ManagerName, COUNT(r.RefundID) AS RefundsApproved
FROM tbl_Refund r
JOIN tbl_Manager m ON r.ManagerID = m.ManagerID
GROUP BY m.ManagerName
ORDER BY RefundsApproved DESC;

SELECT c.CustomerName, s.SaleDate, s.TotalAmount, pay.PaymentMethod
FROM tbl_Sale s
JOIN tbl_Customer c ON s.CustomerID = c.CustomerID
JOIN tbl_Payment pay ON s.SaleID = pay.SaleID
WHERE pay.PaymentMethod = 'Card';

SELECT si.SaleID, p.ProductName, si.UnitPrice AS PriceAtSale, p.ProductPrice AS CurrentPrice
FROM tbl_Sale_Item si
JOIN tbl_Product p ON si.ProductID = p.ProductID
WHERE si.UnitPrice <> p.ProductPrice;
