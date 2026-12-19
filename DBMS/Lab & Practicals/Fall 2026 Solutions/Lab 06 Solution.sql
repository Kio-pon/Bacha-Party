-- 1
-- select count(*) as CustomersWithNoFax from Customers where Fax is null


--2 
-- select count(*) as OrdersIn1997 from Orders where year(OrderDate) = 1997

--3
-- select count(*) as SalesRepCustomers from Customers where ContactTitle = 'Sales Representative'

--4
-- select sum(Quantity) as TotalProducts from [Order Details] where OrderID = 11070

--5
-- select count(*) as TotalCustomers from Customers where Country = 'UK' or Country = 'USA'
 
 --6
 -- select sum(UnitsInStock) as 'Total Units' from Products

 --7 
 -- select sum(UnitsInStock * UnitPrice) as 'Stock Worth' from Products
 
 --8
-- select count(*) as TotalEmployees from Employees where City = 'London'

--9
-- select count(*) as TotalEmployees from Employees where TitleOfCourtesy in ('Ms.', 'Mrs.')

--10
-- select O.OrderID, O.OrderDate, P.ProductName from Orders O inner join [Order Details] OD on O.OrderID = OD.OrderID inner join Products P on P.ProductID = OD.ProductID

--11
-- select O.OrderID, O.OrderDate, P.ProductName, C.CompanyName as CustomerName from Orders O inner join [Order Details] OD on O.OrderID = OD.OrderID inner join Products P on P.ProductID = OD.ProductID inner join Customers C on C.CustomerID = O.CustomerID

--12 
-- select O.OrderID, O.OrderDate, P.ProductName, Ca.CategoryName from Orders O inner join [Order Details] OD on O.OrderID = OD.OrderID inner join Products P on P.ProductID = OD.ProductID inner join Categories Ca on Ca.CategoryID = P.CategoryID where Ca.CategoryName = 'Seafood'

--13
-- select C.CompanyName as CustomerName from Customers C left outer join Orders O on C.CustomerID = O.CustomerID where O.OrderID is null

--14
-- select distinct O.OrderID from Orders O inner join [Order Details] OD on O.OrderID = OD.OrderID inner join Products P on P.ProductID = OD.ProductID inner join Categories Ca on Ca.CategoryID = P.CategoryID where Ca.CategoryName = 'Meat/Poultry' or Ca.CategoryName = 'Dairy Products'

--15
-- select E.FirstName + ' ' + E.LastName as EmployeeFullName, C.CompanyName as CustomerName from Employees E cross join Customers C
