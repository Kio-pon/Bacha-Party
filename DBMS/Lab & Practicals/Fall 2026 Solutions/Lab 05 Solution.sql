-- 1
-- SELECT * from Customers


--2 
-- select OrderID ,  OrderDate , ShipCity, ShipCountry from orders

--3
-- select OrderID ,  OrderDate , ShipCity, ShipCountry from Orders where ShipCountry = 'France'

--4
-- select * from Orders where ShipCountry = 'France' or ShipCountry = 'Brazil'

--5
--select OrderID ,  OrderDate , Freight, ShipCountry from Orders where (ShipCountry = 'France' or ShipCountry = 'Sweden' ) and Freight > 40
 
 --6
 --select TitleOFCourtesy +  ' '  + FirstName + ' ' + LastName as EmployeeFullName , Title as EmployeeTitle from Employees

 --7 
 -- select OrderId, OrderDate, ShipName, ShipAddress, ShipCity, ShipCountry from orders where ShipAddress like '%box%'
 
 --8
--select  OrderId, CustomerID  from Orders where CustomerID like 'C%S'

--9
--select TitleOFCourtesy +  ' '  + FirstName + ' ' + LastName as EmployeeName from Employees where DATEDIFF(year, HireDate, GETDATE()) > 10 

--10
-- select * , DATEDIFF( day, OrderDate, ShippedDate ) as processing_Time from Orders

--11

--select * from Customers where Fax is null

--12 
--select * from Products  where QuantityPerUnit like '%box%' 