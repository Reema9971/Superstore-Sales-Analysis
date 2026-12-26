USE superstore_project;
SELECT * FROM superstore_sales;

#total revenue?
SELECT
    SUM(sales) AS total_sales
FROM superstore_sales;

#Which subcategory generates the highest profit?
SELECT
    `Sub-Category`,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore_sales
GROUP BY `Sub-Category`
ORDER BY total_profit DESC;

#which product generates the most sales
SELECT
    `Product Name`,
    SUM(Sales) AS total_sales
FROM superstore_sales
GROUP BY `Product Name`
ORDER BY total_sales DESC
LIMIT 10;

#Which region generates the highest profit?
SELECT
    Region,
    SUM(Profit) AS total_profit
FROM superstore_sales
GROUP BY Region
ORDER BY total_profit DESC;

#Which month has the highest sales?
SELECT
    DATE_FORMAT(
        STR_TO_DATE(`Order Date`, '%m-%d-%Y'),
        '%Y-%m'
    ) AS sales_month,
    SUM(Sales) AS total_sales
FROM superstore_sales
WHERE STR_TO_DATE(`Order Date`, '%m-%d-%Y') IS NOT NULL
GROUP BY sales_month
ORDER BY total_sales DESC
LIMIT 1;

#Who are our most valuable customers?
SELECT
    `Customer ID`,
    `Customer Name`,
    SUM(Sales) AS total_spending
FROM superstore_sales
GROUP BY `Customer ID`, `Customer Name`
ORDER BY total_spending DESC
LIMIT 10;

#Which products are making losses?
SELECT
    `Product Name`,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit
FROM superstore_sales
GROUP BY `Product Name`
HAVING SUM(Profit) < 0
ORDER BY total_profit ASC;

#Which product categories are most profitable?
SELECT
    Category,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit
FROM superstore_sales
GROUP BY Category
ORDER BY total_profit DESC;

#How much discount is affecting profit?
SELECT
    Discount,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit
FROM superstore_sales
GROUP BY Discount
ORDER BY Discount;

#Which region has the lowest profit?
SELECT
    Region,
    SUM(Profit) AS total_profit
FROM superstore_sales
GROUP BY Region
ORDER BY total_profit ASC;

-- Analysis: Loss-making Sub-Categories
SELECT
    `Sub-Category`,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore_sales
GROUP BY `Sub-Category`
HAVING SUM(Profit) < 0
ORDER BY Total_Profit ASC;

SELECT
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM superstore_sales;