--question # 1
select s.CompanyName ,
	COUNT(p.ProductID)  as [No. of Products]
FROM Suppliers s
Inner Join Products p
on s.SupplierID = p.SupplierID
group BY s.CompanyName
Order by
count( p.ProductID ) DESC


--Question #2
SELECT s.CompanyName,
c.CategoryName ,
	count(p.ProductID) AS [No.of Products],
	Avg(p.UnitPrice) as AveragePrice,
	SUM( p.UnitsInStock ) as [Total Units in Stock]
from Suppliers s
INNER JOIN Products p ON s.SupplierID=p.SupplierID
inner join Categories c
on p.CategoryID = c.CategoryID
GROUP BY s.CompanyName ,
c.CategoryName

-- QUESTION # 3
select s.CompanyName as [Supplier Name]
FROM Suppliers s inner JOIN Products p on s.SupplierID  = p.SupplierID
Group By s.CompanyName
Having
count(*)>4



 --question #4
Select r.RegionDescription,
	COUNT(Distinct e.EmployeeID) As [No. of employees]
from Region r
Inner join Territories t
ON r.RegionID = t.RegionID
inner join EmployeeTerritories et on t.TerritoryID = et.TerritoryID
INNER JOIN Employees e
on et.EmployeeID=e.EmployeeID
group by r.RegionDescription
ORDER BY [No. of employees] asc

--Question# 5
select OrderID ,
	Sum((UnitPrice * Quantity) - Discount) AS [Total Amount]
FROM [Order Details]
Group by
OrderID


--question # 6
SELECT c.CategoryName as [Category Name],
	count( p.ProductID ) as [No of Products]
from Categories c
INNER join Products p ON c.CategoryID  =  p.CategoryID
group by c.CategoryName

 -- Question # 7
select c.ContactName,
s.CompanyName ,
	COUNT(distinct o.OrderID) as [No. of orders]
FROM Customers c
inner join Orders o
on c.CustomerID = o.CustomerID
Inner Join [Order Details] od ON o.OrderID=od.OrderID
inner join Products p
on od.ProductID = p.ProductID
INNER JOIN Suppliers s on p.SupplierID = s.SupplierID
GROUP BY c.ContactName,
s.CompanyName

--QUESTION #8
Select e.FirstName +  ' '  + e.LastName as EmployeeName,
YEAR(o.OrderDate) AS Year,
	Count(o.OrderID) as [No. of Orders]
from Employees e
Inner Join Orders o ON e.EmployeeID = o.EmployeeID
Group by e.FirstName,
e.LastName ,
year( o.OrderDate )
order BY EmployeeName, Year


--question  # 9
SELECT m.FirstName + ' ' + m.LastName as [Manager Name],
e.FirstName +  ' ' + e.LastName AS [Employee Name],
	count(o.OrderID) as [No. of orders]
from Employees e
INNER JOIN Employees m
on e.ReportsTo = m.EmployeeID
inner join Orders o On e.EmployeeID=o.EmployeeID
group by m.FirstName, m.LastName,
e.FirstName , e.LastName
Order By [No. of orders] DESC

-- Question # 10
select r.RegionDescription as [Region Name],
	Count(DISTINCT e.EmployeeID) AS [No. of employees]
FROM Region r
LEFT JOIN Territories t on r.RegionID = t.RegionID
left join EmployeeTerritories et
ON t.TerritoryID  = et.TerritoryID
Left Join Employees e on et.EmployeeID = e.EmployeeID
GROUP BY
r.RegionDescription

--question #11
Select e.FirstName + ' ' + e.LastName as [Employee Full Name] ,
c.ContactName AS [Customer Name]
from Employees e
CROSS JOIN Customers c
ORDER by e.EmployeeID



 --QUESTION # 12
select CustomerID ,
ContactName
from Customers
Order By Country,  ContactName

--Question # 13
SELECT COUNT(distinct e.EmployeeID) as [Number of Employees],
	count(Distinct c.CustomerID) AS Customers,
e.City as CityName
FROM Employees e
left join Customers c ON e.City = c.City
group by e.City
ORDER BY e.City

--question# 14
select SUM(x.EmpCount) as [Number of Employees],
	sum( x.CustCount ) As Customers,
x.City as CityName
FROM ( Select City, 1 as EmpCount, 0 AS CustCount from Employees
       UNION ALL
       select City,  0, 1
       FROM Customers ) x
Group By x.City
order by
x.City

 --Question #15
SELECT o.OrderID,
e.FirstName + ' ' +  e.LastName AS [Employee Full Name]
from Orders o
Inner Join Employees e on o.EmployeeID = e.EmployeeID
WHERE o.ShippedDate>o.RequiredDate


-- question # 16
select ProductID,
	SUM(Quantity) as TotalQuantity
from [Order Details]
GROUP by ProductID
Having
sum( Quantity ) < 200

--QUESTION # 17
Select CustomerID,
	COUNT(OrderID) AS [Total Number of Orders]
FROM Orders
where OrderDate > '1996-12-31'
Group BY CustomerID
HAVING count(OrderID)  >  15
