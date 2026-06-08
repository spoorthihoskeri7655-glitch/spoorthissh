SELECT * FROM sales_wallmart;
SELECT DISTINCT City FROM sales_wallmart;
SELECT DISTINCT `Product line` FROM sales_wallmart;
SELECT * FROM sales_wallmart WHERE `Customer type` = 'Member';
SELECT * FROM sales_wallmart WHERE Gender = 'Female';
SELECT `Invoice ID`, Branch, Total FROM sales_wallmart;
SELECT SUM(Total) AS total_revenue FROM sales_wallmart;
SELECT AVG(`Unit price`) AS avg_unit_price FROM sales_wallmart;
SELECT MAX(`Tax 5%`) AS max_tax FROM sales_wallmart;
SELECT MIN(Total) AS min_total FROM sales_wallmart;
SELECT COUNT(`Invoice ID`) AS total_transactions FROM sales_wallmart;
SELECT Branch, SUM(Total) AS branch_revenue 
FROM sales_wallmart 
GROUP BY Branch;
SELECT City, SUM(Quantity) AS total_quantity 
FROM sales_wallmart 
GROUP BY City 
ORDER BY total_quantity DESC;
SELECT `Product line`, AVG(`gross margin percentage`) AS avg_margin 
FROM sales_wallmart 
GROUP BY `Product line`;
SELECT `Customer type`, COUNT(*) AS transaction_count 
FROM sales_wallmart 
GROUP BY `Customer type`;
SELECT Gender, SUM(Total) AS total_sales 
FROM sales_wallmart 
GROUP BY Gender;
SELECT Gender, SUM(Total) AS total_sales 
FROM sales_wallmart 
GROUP BY Gender;
SELECT * FROM sales_wallmart WHERE Total > 500;
SELECT * FROM sales_wallmart WHERE `Unit price` > 50 AND Quantity > 5;
SELECT * FROM sales_wallmart WHERE Branch IN ('A', 'C');
SELECT * FROM sales_wallmart WHERE City LIKE 'M%';
SELECT * FROM sales_wallmart ORDER BY Total DESC LIMIT 5;
SELECT `Product line`, SUM(Quantity) AS total_sold 
FROM sales_wallmart 
GROUP BY `Product line` 
HAVING total_sold > 1000;
SELECT `Product line`, SUM(Total) AS total_revenue 
FROM sales_wallmart 
GROUP BY `Product line` 
ORDER BY total_revenue DESC 
LIMIT 1;
SELECT `Invoice ID`, (Total - `Tax 5%`) AS net_sales FROM sales_wallmart;
SELECT `Customer type`, AVG(`Unit price`) AS avg_price 
FROM sales_wallmart 
GROUP BY `Customer type`;
SELECT Branch, AVG(Total) AS avg_total 
FROM sales_wallmart 
GROUP BY Branch 
HAVING avg_total > 300;
SELECT SUM(`Tax 5%`) AS total_tax_b FROM sales_wallmart WHERE Branch = 'B';
SELECT * FROM sales_wallmart ORDER BY Quantity DESC LIMIT 1;
SELECT SUM(Quantity) AS total_items_sold FROM sales_wallmart;
SELECT City, Gender, SUM(Total) AS total_revenue 
FROM sales_wallmart 
GROUP BY City, Gender 
ORDER BY total_revenue DESC LIMIT 1;
SELECT Gender, AVG(Quantity) AS avg_qty 
FROM sales_wallmart 
GROUP BY Gender;
SELECT `Product line`, COUNT(*) AS total_purchases 
FROM sales_wallmart 
WHERE `Customer type` = 'Member'
GROUP BY `Product line` 
ORDER BY total_purchases DESC LIMIT 1;
SELECT `Product line`, SUM(Quantity) AS total_items 
FROM sales_wallmart 
WHERE `Customer type` = 'Normal'
GROUP BY `Product line`
ORDER BY total_items DESC;
SELECT AVG(Total) AS average_invoice_value FROM sales_wallmart;
SELECT SUM(Total) AS premium_sales_revenue 
FROM sales_wallmart 
WHERE `Unit price` > 90;
SELECT * FROM sales_wallmart 
WHERE Quantity > 5 
ORDER BY `Tax 5%` ASC LIMIT 1;
SELECT AVG(`gross margin percentage`) AS store_avg_margin_pct FROM sales_wallmart;
SELECT `Invoice ID`, Total FROM sales_wallmart 
WHERE City = 'Yangon' 
ORDER BY Total DESC LIMIT 3;
SELECT `Invoice ID`, `Tax 5%`, (Total - `Tax 5%`) * 0.05 AS calculated_tax 
FROM sales_wallmart;
SELECT Branch, SUM(Quantity) AS total_items 
FROM sales_wallmart 
GROUP BY Branch 
ORDER BY total_items ASC LIMIT 1;
SELECT * FROM sales_wallmart WHERE Quantity = 10;
SELECT AVG(`Unit price`) AS avg_price_c FROM sales_wallmart WHERE Branch = 'C';
SELECT `Product line`, MAX(`Unit price`) AS max_price 
FROM sales_wallmart 
GROUP BY `Product line` 
HAVING max_price > 95;
SELECT Branch, `Product line`, SUM(Quantity) AS total_qty, SUM(Total) AS total_rev 
FROM sales_wallmart 
GROUP BY Branch, `Product line`
ORDER BY Branch, total_rev DESC;
SELECT (MAX(Quantity) - MIN(Quantity)) AS quantity_spread FROM sales_wallmart;
SELECT `Invoice ID`, Total,
       CASE WHEN Total > 400 THEN 'High Spend' ELSE 'Low Spend' END AS spend_category
FROM sales_wallmart;
SELECT * FROM sales_wallmart WHERE LENGTH(`Invoice ID`) != LENGTH(TRIM(`Invoice ID`));
SELECT `Product line`, SUM(Total) AS sales 
FROM sales_wallmart 
GROUP BY `Product line` 
ORDER BY sales DESC;
SELECT Branch 
FROM sales_wallmart 
GROUP BY Branch 
HAVING SUM(CASE WHEN Gender = 'Female' THEN Total ELSE 0 END) > 
       SUM(CASE WHEN Gender = 'Male' THEN Total ELSE 0 END);
SELECT * FROM sales_wallmart LIMIT 10 OFFSET 5;
SELECT * FROM sales_wallmart WHERE `Unit price` <= 0 OR Total <= 0;
SELECT COUNT(DISTINCT `Invoice ID`) AS unique_orders_b 
FROM sales_wallmart 
WHERE Branch = 'B';
SELECT * FROM sales_wallmart 
WHERE `Product line` = 'Electronic accessories' AND Total < 100;
SELECT MAX(Quantity) AS max_bought 
FROM sales_wallmart 
WHERE `Customer type` = 'Normal' AND Gender = 'Male';
SELECT City, AVG(`Tax 5%`) AS avg_tax 
FROM sales_wallmart 
GROUP BY City 
HAVING avg_tax > 15;
SELECT `Customer type`, SUM(Quantity) AS items_moved 
FROM sales_wallmart 
GROUP BY `Customer type`;
SELECT Branch, City, SUM(Total) AS Revenue 
FROM sales_wallmart 
GROUP BY Branch, City 
ORDER BY City ASC;
SELECT COUNT(*) AS female_count_branch_a 
FROM sales_wallmart 
WHERE Branch = 'A' AND Gender = 'Female';
SELECT `Customer type`, Gender, AVG(Total) AS avg_spend 
FROM sales_wallmart 
GROUP BY `Customer type`, Gender;





