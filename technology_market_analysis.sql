-- Technology Market Analysis
-- Dataset: Global Electronics Retailers
-- Database: Technology_Market_Analysis.db
-- SQL dialect: SQLite
--
-- This script contains the exploratory and sales-analysis queries used
-- for the project. Run each section separately in DB Browser for SQLite.

-- 1. Inspect the Sales table structure
PRAGMA table_info("Sales");

-- 2. Count records in each imported table
SELECT 'Customers' AS Table_Name, COUNT(*) AS Records FROM "Customers"
UNION ALL
SELECT 'Data_Dictionary', COUNT(*) FROM "Data_Dictionary"
UNION ALL
SELECT 'Exchange_Rates', COUNT(*) FROM "Exchange_Rates"
UNION ALL
SELECT 'Products', COUNT(*) FROM "Products"
UNION ALL
SELECT 'Sales', COUNT(*) FROM "Sales"
UNION ALL
SELECT 'Stores', COUNT(*) FROM "Stores";

-- 3. Sales date range (dates are stored as text in D/M/YYYY format)
SELECT
    MIN("Order Date") AS Earliest_Stored_Order_Date,
    MAX("Order Date") AS Latest_Stored_Order_Date
FROM "Sales";

-- 4. Total sales transactions and units sold
SELECT
    COUNT(*) AS Total_Transactions,
    SUM("Quantity") AS Total_Units_Sold
FROM "Sales";

-- 5. Transactions by currency
SELECT
    "Currency Code",
    COUNT(*) AS Transactions
FROM "Sales"
GROUP BY "Currency Code"
ORDER BY Transactions DESC;

-- 6. Inspect the Products table structure
PRAGMA table_info("Products");

-- 7. Number of products in each category
SELECT
    "Category",
    COUNT(*) AS Product_Count
FROM "Products"
GROUP BY "Category"
ORDER BY Product_Count DESC;

-- 8. Number of products by brand
SELECT
    "Brand",
    COUNT(*) AS Product_Count
FROM "Products"
GROUP BY "Brand"
ORDER BY Product_Count DESC;

-- 9. Join Sales to Products to analyse units sold by category
SELECT
    p."Category",
    SUM(s."Quantity") AS Units_Sold
FROM "Sales" AS s
JOIN "Products" AS p
    ON s."ProductKey" = p."ProductKey"
GROUP BY p."Category"
ORDER BY Units_Sold DESC;

-- 10. Units sold by brand
SELECT
    p."Brand",
    SUM(s."Quantity") AS Units_Sold
FROM "Sales" AS s
JOIN "Products" AS p
    ON s."ProductKey" = p."ProductKey"
GROUP BY p."Brand"
ORDER BY Units_Sold DESC;

-- 11. Daily sales volume
-- Order Date is stored as text, so this groups by the original date value.
SELECT
    "Order Date",
    COUNT(*) AS Transactions,
    SUM("Quantity") AS Units_Sold
FROM "Sales"
GROUP BY "Order Date"
ORDER BY "Order Date"
LIMIT 10;

-- 12. Sales totals by product category and brand
SELECT
    p."Category",
    p."Brand",
    SUM(s."Quantity") AS Units_Sold,
    COUNT(*) AS Transactions
FROM "Sales" AS s
JOIN "Products" AS p
    ON s."ProductKey" = p."ProductKey"
GROUP BY p."Category", p."Brand"
ORDER BY Units_Sold DESC;
