-- Lab 8: SQL Sub Queries. student. Subqueries only, no joins.

-- Q1
SELECT EmployeeID FROM Orders
WHERE OrderID = (SELECT MIN(OrderID) FROM Orders
                 WHERE OrderDate = (SELECT MIN(OrderDate) FROM Orders WHERE YEAR(OrderDate) = 1998));

-- Q2
SELECT EmployeeID FROM Employees
WHERE ReportsTo = (SELECT EmployeeID FROM Employees WHERE ReportsTo IS NULL);

-- Q3
SELECT DISTINCT EmployeeID FROM EmployeeTerritories
WHERE TerritoryID IN (SELECT TerritoryID FROM Territories
                      WHERE RegionID IN (SELECT RegionID FROM Region
                                         WHERE RTRIM(RegionDescription) IN ('Western', 'Eastern')));

-- Q4
SELECT ContactName FROM Customers WHERE Country = 'Germany'
UNION ALL
SELECT ContactName FROM Suppliers WHERE Country = 'Germany';

-- Q5
SELECT ProductName FROM Products
WHERE UnitPrice = (SELECT MIN(UnitPrice) FROM
                   (SELECT DISTINCT TOP 3 UnitPrice FROM Products ORDER BY UnitPrice DESC) AS T);

-- Q6
SELECT EmployeeID,
       CASE WHEN DATEDIFF(year, HireDate, GETDATE()) > 5 THEN 3
            WHEN DATEDIFF(year, HireDate, GETDATE()) >= 3 THEN 2
            ELSE 1 END AS SeniorityLevel
FROM Employees;

-- Q7
SELECT ProductName,
       CASE WHEN UnitPrice > 80 THEN 'Costly'
            WHEN UnitPrice >= 30 THEN 'Economical'
            ELSE 'Cheap' END AS Types
FROM Products;

-- Q8
SELECT ProductName,
       CASE WHEN N >= 50 THEN 'Customer favourite'
            WHEN N >= 30 THEN 'Trending'
            WHEN N >= 10 THEN 'on the rise'
            ELSE 'not popular' END AS Trend
FROM (SELECT ProductName,
             (SELECT COUNT(*) FROM [Order Details] D
              WHERE D.ProductID = P.ProductID
                AND D.OrderID IN (SELECT OrderID FROM Orders WHERE YEAR(OrderDate) = 1997)) AS N
      FROM Products P) AS T;

-- Q9
SELECT CustomerID, (SELECT COUNT(*) FROM Orders O WHERE O.CustomerID = C.CustomerID) AS OrderCount
FROM Customers C;

-- Q10
SELECT DISTINCT CustomerID FROM Orders
WHERE OrderID IN (SELECT OrderID FROM [Order Details]
                  WHERE ProductID IN (SELECT ProductID FROM Products
                                      WHERE UnitPrice > (SELECT AVG(UnitPrice) FROM Products)));

-- Q11
SELECT ContactName FROM Customers
WHERE CustomerID IN (SELECT CustomerID FROM Orders
    WHERE OrderID IN (SELECT OrderID FROM [Order Details]
        WHERE ProductID IN (SELECT ProductID FROM Products
            WHERE CategoryID = (SELECT CategoryID FROM Products WHERE ProductName = 'Chai'))));

-- Q12
SELECT ContactName, (SELECT COUNT(*) FROM Orders O WHERE O.CustomerID = C.CustomerID) AS NumberOfOrders
FROM Customers C
WHERE CustomerID = (SELECT TOP 1 CustomerID FROM Orders GROUP BY CustomerID ORDER BY COUNT(*) DESC);

-- Q13
SELECT ContactName FROM Customers
WHERE CustomerID IN (SELECT CustomerID FROM Orders
    WHERE OrderID IN (SELECT OrderID FROM [Order Details]
        WHERE ProductID IN (SELECT ProductID FROM Products
            WHERE UnitPrice = (SELECT MAX(UnitPrice) FROM Products))));

-- Q14
SELECT AVG(N * 1.0) AS AverageProductsPerOrder
FROM (SELECT COUNT(ProductID) AS N FROM [Order Details] GROUP BY OrderID) AS T;

-- Q15
SELECT CategoryName FROM Categories
WHERE CategoryID IN (SELECT CategoryID FROM Products GROUP BY CategoryID
                     HAVING AVG(UnitPrice) > (SELECT AVG(UnitPrice) FROM Products));

-- Q16
SELECT ProductName, UnitPrice FROM Products
WHERE UnitPrice = (SELECT MAX(UnitPrice) FROM Products
                   WHERE UnitPrice < (SELECT MAX(UnitPrice) FROM Products));

-- Q17
SELECT AVG(Amount) AS AverageOrderAmount
FROM (SELECT SUM(UnitPrice * Quantity * (1 - Discount)) AS Amount
      FROM [Order Details]
      WHERE OrderID IN (SELECT OrderID FROM Orders
                        WHERE CustomerID IN (SELECT CustomerID FROM Customers WHERE Country = 'France'))
      GROUP BY OrderID) AS T;
