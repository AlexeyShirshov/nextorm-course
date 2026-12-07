-- Run against the AdventureWorks 2022 demo database. Read-only.
SELECT DB_NAME() AS DatabaseName;
SELECT 'Customer' AS Entity, COUNT_BIG(*) AS RowCount FROM Sales.Customer
UNION ALL
SELECT 'SalesOrderHeader', COUNT_BIG(*) FROM Sales.SalesOrderHeader
UNION ALL
SELECT 'SalesOrderDetail', COUNT_BIG(*) FROM Sales.SalesOrderDetail
UNION ALL
SELECT 'Product', COUNT_BIG(*) FROM Production.Product;

-- 1:N: a customer with multiple orders.
SELECT TOP (5) CustomerID, COUNT(*) AS OrderCount
FROM Sales.SalesOrderHeader
GROUP BY CustomerID
HAVING COUNT(*) > 1
ORDER BY OrderCount DESC, CustomerID;

-- M:N: one order has multiple distinct products; a product may appear in many orders.
SELECT TOP (5) SalesOrderID, COUNT(DISTINCT ProductID) AS ProductCount
FROM Sales.SalesOrderDetail
GROUP BY SalesOrderID
HAVING COUNT(DISTINCT ProductID) > 1
ORDER BY ProductCount DESC, SalesOrderID;

SELECT TOP (5) ProductID, COUNT(DISTINCT SalesOrderID) AS OrderCount
FROM Sales.SalesOrderDetail
GROUP BY ProductID
HAVING COUNT(DISTINCT SalesOrderID) > 1
ORDER BY OrderCount DESC, ProductID;

-- Inspect the junction payload for an order with at least two distinct products.
WITH ExampleOrder AS (
    SELECT TOP (1) SalesOrderID
    FROM Sales.SalesOrderDetail
    GROUP BY SalesOrderID
    HAVING COUNT(DISTINCT ProductID) > 1
    ORDER BY SalesOrderID
)
SELECT h.SalesOrderID, h.CustomerID, d.SalesOrderDetailID,
       p.ProductID, p.Name, d.OrderQty, d.UnitPrice, d.UnitPriceDiscount
FROM ExampleOrder e
JOIN Sales.SalesOrderHeader h ON h.SalesOrderID = e.SalesOrderID
JOIN Sales.SalesOrderDetail d ON d.SalesOrderID = h.SalesOrderID
JOIN Production.Product p ON p.ProductID = d.ProductID
ORDER BY d.SalesOrderDetailID;
