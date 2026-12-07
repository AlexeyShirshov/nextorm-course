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

-- Optional 1:1: inspect Employee's FK to Person and the unique key on Employee.
SELECT fk.name AS ForeignKeyName, pc.name AS EmployeeColumn, rc.name AS PersonColumn
FROM sys.foreign_keys fk
JOIN sys.foreign_key_columns fkc ON fkc.constraint_object_id = fk.object_id
JOIN sys.columns pc ON pc.object_id = fkc.parent_object_id AND pc.column_id = fkc.parent_column_id
JOIN sys.columns rc ON rc.object_id = fkc.referenced_object_id AND rc.column_id = fkc.referenced_column_id
WHERE fk.parent_object_id = OBJECT_ID(N'HumanResources.Employee')
  AND fk.referenced_object_id = OBJECT_ID(N'Person.Person');

SELECT i.name AS KeyName, c.name AS KeyColumn, ic.key_ordinal
FROM sys.indexes i
JOIN sys.index_columns ic ON ic.object_id = i.object_id AND ic.index_id = i.index_id
JOIN sys.columns c ON c.object_id = ic.object_id AND c.column_id = ic.column_id
WHERE i.object_id = OBJECT_ID(N'HumanResources.Employee') AND i.is_primary_key = 1
  AND ic.key_ordinal > 0
ORDER BY ic.key_ordinal;

-- Find a parent with a matching employee and another without.
SELECT TOP (1) p.BusinessEntityID, p.FirstName, p.LastName, e.JobTitle
FROM Person.Person p
JOIN HumanResources.Employee e ON e.BusinessEntityID = p.BusinessEntityID
ORDER BY p.BusinessEntityID;

SELECT TOP (1) p.BusinessEntityID, p.FirstName, p.LastName
FROM Person.Person p
WHERE NOT EXISTS (
    SELECT 1 FROM HumanResources.Employee e WHERE e.BusinessEntityID = p.BusinessEntityID
)
ORDER BY p.BusinessEntityID;

-- Find a customer without orders for the optional/empty collection case.
SELECT TOP (5) c.CustomerID
FROM Sales.Customer c
WHERE NOT EXISTS (SELECT 1 FROM Sales.SalesOrderHeader h WHERE h.CustomerID = c.CustomerID)
ORDER BY c.CustomerID;
