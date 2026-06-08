select max(unitprice) as largestprice from product;
select count(unitprice) from product;
select sum(unitprice) as totalunitprice from product ;
select avg(unitprice) from product;
SELECT AVG(unitPrice) FROM Product WHERE productID = "1"
SELECT * from customer where contactname like 'a%' ;
SELECT * FROM Customer where contactName LIKE '%_a';
SELECT * FROM Customer WHERE contactName LIKE '%or%';
SELECT * FROM Customer WHERE Contactname LIKE '_r%';
SELECT * FROM Customer WHERE Contactname LIKE 'a__%';
SELECT * FROM Customer WHERE ContactName LIKE 'a%o';
SELECT * FROM Customer WHERE ContactName NOT LIKE 'a%';
SELECT * FROM Customer WHERE City LIKE 'ber%';
SELECT * FROM Customer WHERE City LIKE 'L_n_on';
SELECT * FROM Customer WHERE Country IN ('Germany', 'France', '_UK');
SELECT * FROM Product WHERE unitPrice BETWEEN 10 AND 20;
SELECT * FROM Product WHERE unitPrice NOT BETWEEN 10 AND 20;
SELECT * FROM Product WHERE unitPrice BETWEEN 10 AND 20 AND productID IN (1, 2, 3);
SELECT * FROM Product WHERE unitPrice NOT BETWEEN 10 AND 20;
SELECT * FROM Product WHERE unitPrice BETWEEN 10 AND 20 AND productID IN (1, 2, 3);
SELECT product AS ID, productName AS Customer FROM Customer;
 select unitsonorder.productID, Customer.productName, unitsonOrder.OrderDate
FROM Orders
INNER JOIN Customer ON Orders.productID=Customer.productID;
select product AS ID, productName AS Customer FROM Customer;
SELECT * FROM Customer
WHERE City LIKE 'ber%';
SELECT * FROM Customer
WHERE City LIKE '%es%';
SELECT * FROM Customer
WHERE City LIKE '_ondon';
SELECT * FROM Customer
WHERE City LIKE 'L_n_on';
SELECT * FROM Customer
WHERE Country IN ('Germany', 'France', 'UK');
SELECT * FROM Customer
WHERE Country NOT IN ('Germany', 'France', 'UK');
SELECT * FROM Customer
WHERE PRODUCTID IN (SELECT PRODUCTID FROM Orders);
SELECT * FROM Product
WHERE unitPrice BETWEEN 10 AND 20;
SELECT * FROM Product
WHERE unitPrice NOT BETWEEN 10 AND 20;
SELECT * FROM Product
WHERE unitPrice BETWEEN 10 AND 20
AND productid IN (1, 2, 3);
SELECT * FROM Product
WHERE ProductName BETWEEN 'Carnarvon Tigers' AND 'Mozzarella di Giovanni'
ORDER BY ProductName;
SELECT * FROM Product
WHERE ProductName BETWEEN "Carnarvon Tigers" AND "Chef Anton's Cajun Seasoning"
ORDER BY ProductName;
SELECT * FROM Product
WHERE ProductName NOT BETWEEN 'Carnarvon Tigers' AND 'Mozzarella di Giovanni'
ORDER BY ProductName;
SELECT productid AS ID, productname AS Customer
FROM product;
SELECT productname AS Customer, productname AS "Contact Person"
FROM product;
SELECT productname, CONCAT_WS(', ', Address, PostalCode, City, Country) AS Address
FROM Customer
SELECT o.productid, o.OrderDate, c productname
FROM Customer AS c, Orders AS o
WHERE c.productname='Around the Horn' AND c.productid=o.productid;
SELECT Orders.OrderID, Orders.OrderDate, Customers.CustomerName
FROM Customers, Orders
WHERE Customers.productname='Around the Horn' AND Customers.CustomerID=Orders.CustomerID;
select Orders.productid, Customer.productname, Orders.OrderDate
from Orders
inner join Customer on Orders.productid=Customer.productid;
SELECT Product.ProductID, Product.ProductName, Categories.ProductName
FROM Product
INNER JOIN Categories ON Product.categoryID = Categories.CategoryID;
SELECT Orders.OrderID, Customers.CustomerName, Shippers.ShipperName
FROM Orders
INNER JOIN Customers ON Orders.CustomerID = Customers.CustomerID
INNER JOIN Shippers ON Orders.ShipperID = Shippers.ShipperID;
SELECT Orders.OrderID, .CustomerName, Shippers.ShipperName
FROM Orders
INNER JOIN Customers ON Orders.CustomerID = Customers.CustomerID
INNER JOIN Shippers ON Orders.ShipperID = Shippers.ShipperID;
 SELECT Product.ProductID, Product.ProductName, Categories.CategoryName
FROM Product
INNER JOIN Categories ON Product.CategoryID = Categories.CategoryID;
SELECT Product.ProductID, Product.ProductName, Categories.CategoryName
FROM Product
INNER JOIN Categories ON Product.CategoryID = Categories.CategoryID;











