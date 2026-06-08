SELECT SUM(OrderAmount) AS TotalRevenue FROM Orders 
WHERE PaymentStatus = 'Paid';
SELECT CustomerName, OrderAmount FROM Orders 
WHERE OrderAmount > 100.00;
SELECT ProductCategory, COUNT(*) AS TotalOrders 
FROM Orders 
GROUP BY ProductCategory 
ORDER BY TotalOrders DESC 
LIMIT 1;
SELECT CustomerName, PaymentStatus FROM Orders 
WHERE PaymentStatus != 'Paid';
SELECT MAX(OrderAmount) AS HighestOrder, 
       MIN(OrderAmount) AS LowestOrder 
FROM Orders;
SELECT ProductCategory, AVG(OrderAmount) AS AverageSpend FROM Orders 
GROUP BY ProductCategory;
UPDATE Orders 
SET OrderAmount = OrderAmount * 0.90 
WHERE PaymentStatus = 'Pending';
SELECT ProductCategory, SUM(OrderAmount) AS TotalSales FROM Orders
GROUP BY ProductCategory
HAVING SUM(OrderAmount) > 500.00;
SELECT PaymentStatus, COUNT(*) AS OrderCount FROM Orders 
GROUP BY PaymentStatus;
SELECT CustomerName FROM Orders 
WHERE CustomerName LIKE '%a%';
SELECT CustomerName, OrderAmount FROM Orders 
WHERE LENGTH(CustomerName) = 4;
SELECT CustomerName, OrderAmount,
       CASE 
           WHEN OrderAmount >= 100.00 THEN 'High Value'
           ELSE 'Low Value'
       END AS ValueTier
FROM Orders;
SELECT CustomerName, OrderAmount FROM Orders 
ORDER BY OrderAmount DESC LIMIT 1 OFFSET 1;
SELECT CustomerName, ProductCategory, PaymentStatus FROM Orders 
WHERE ProductCategory = 'Clothing' OR PaymentStatus = 'Paid';
SELECT CustomerName, ROUND(OrderAmount, 0) AS RoundedAmount FROM Orders;
SELECT SUM(OrderAmount) AS ActiveRevenue 
FROM Orders WHERE PaymentStatus != 'Cancelled';
UPDATE Orders 
SET PaymentStatus = 'Paid' 
WHERE CustomerName = 'B';
SELECT CustomerName, UPPER(ProductCategory) AS UpperCategory 
FROM Orders 
WHERE ProductCategory = 'Electronics';
SELECT CustomerName, OrderAmount 
FROM Orders 
WHERE OrderAmount LIKE '%.00' = FALSE;
SELECT SUM(OrderAmount) AS UnrealizedRevenue 
FROM Orders 
WHERE PaymentStatus IN ('Pending', 'Cancelled');
SELECT CustomerName, SUBSTRING(CustomerName, 1, 2) AS ShortName 
FROM Orders;
SELECT CustomerName, ProductCategory 
FROM Orders 
WHERE ProductCategory IN ('Clothing', 'Home Decor');
SELECT * FROM Orders ORDER BY OrderAmount ASC;
SELECT CustomerName FROM Orders WHERE CustomerName LIKE '%a';
SELECT * FROM Orders WHERE PaymentStatus = 'Paid' AND OrderAmount < 100.00;
SELECT * FROM Orders WHERE CustomerName = 'Charlie';
SELECT COUNT(*) AS ElectronicsCount FROM Orders WHERE ProductCategory = 'Electronics';
SELECT (MAX(OrderAmount) - MIN(OrderAmount)) AS PriceGap FROM Orders;
SELECT SUM(OrderAmount * 1.20) AS RevenueWithTax FROM Orders WHERE PaymentStatus = 'Paid';
SELECT AVG(OrderAmount) AS AvgActiveOrder FROM Orders WHERE PaymentStatus != 'Cancelled';
SELECT COUNT(*) AS MediumOrders FROM Orders WHERE OrderAmount BETWEEN 50.00 AND 500.00;
SELECT MAX(LENGTH(CustomerName)) AS LongestNameLength FROM Orders;
SELECT DISTINCT LOWER(ProductCategory) AS LowerCategory FROM Orders;
SELECT ProductCategory, COUNT(*) AS TotalOrders FROM Orders GROUP BY ProductCategory;
SELECT ProductCategory FROM Orders GROUP BY ProductCategory HAVING AVG(OrderAmount) > 500.00;
SELECT REPLACE(ProductCategory, ' ', '-') AS CleanedCategory FROM Orders WHERE ProductCategory = 'Home Decor';
SELECT CustomerName, CASE WHEN OrderAmount >= 1000.00 THEN 'Bulk' ELSE 'Standard' END AS OrderType FROM Orders;
UPDATE Orders SET ProductCategory = 'Apparel' WHERE ProductCategory = 'Clothing';
DELETE FROM Orders WHERE PaymentStatus = 'Cancelled';
SELECT CustomerName FROM Orders WHERE CustomerName NOT LIKE 'A%';
SELECT DISTINCT SUBSTRING(PaymentStatus, -2) AS StatusEnd FROM Orders;

SELECT CustomerName, OrderAmount, (OrderAmount + 5.50) AS TotalWithShipping 
FROM Orders;






