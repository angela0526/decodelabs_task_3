USE project3_sql;

-- Display all records --
SELECT * FROM sales_data;

-- Filter orders above 1000 --
SELECT *
FROM sales_data
WHERE TotalPrice > 1000;

-- Sort products by price --
SELECT Product, TotalPrice
FROM sales_data
ORDER BY TotalPrice ASC;

-- Total quantity sold by product --
SELECT Product,
SUM(Quantity) AS TotalSold
FROM sales_data
GROUP BY Product;

-- Orders by payment method --
SELECT PaymentMethod,
COUNT(*) AS TotalOrders
FROM sales_data
GROUP BY PaymentMethod;

-- Average order value by product --
SELECT Product,
ROUND(AVG(TotalPrice), 2) AS AverageOrderValue
FROM sales_data
GROUP BY Product;

-- Highest and lowest order value --
SELECT MAX(TotalPrice) AS MaxPrice,
MIN(TotalPrice) AS MinPrice
FROM sales_data;

-- Products with more than 500 units sold --
SELECT Product,
SUM(Quantity) AS TotalSold
FROM sales_data
GROUP BY Product
HAVING SUM(Quantity) > 500;