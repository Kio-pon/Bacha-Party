-- Q1 
INSERT INTO Products (ProductName, CategoryID, UnitPrice)
VALUES ('Coca Cola',1,90)


-- question 2 
INSERT INTO Products (ProductName,CategoryID,UnitPrice) 
VALUES ('Fish' ,(select CategoryID from Categories where CategoryName = 'Seafood'), 50)

-- q3
UPDATE Products SET UnitPrice = UnitPrice*1.25  
WHERE CategoryID = ( select  CategoryID from Categories where  CategoryName = 'Confections' )

-- Question Number 4
INSERT INTO Categories (CategoryName) VALUES ('Drinks')

--Question # 5
INSERT INTO 
Products
 (ProductName, SupplierID, CategoryID, QuantityPerUnit, UnitPrice, UnitsInStock, UnitsOnOrder, ReorderLevel, Discontinued)

Select ProductName, SupplierID, 
(select CategoryID from Categories where CategoryName = 'Drinks')
, QuantityPerUnit, UnitPrice, UnitsInStock, UnitsOnOrder, ReorderLevel, Discontinued 
from Products

where CategoryID = (select CategoryID from Categories where CategoryName = 'Beverages')



-- Question 6
UPDATE Products 
SET  CategoryID = (select CategoryID from Categories where CategoryName = 'Drinks')
WHERE CategoryID = (select CategoryID from Categories where CategoryName = 'Beverages')

-- Question 7
-- 7A
delete from EmployeeTerritories
where EmployeeID = ( select EmployeeID from Employees where FirstName = 'Robert' and LastName = 'King');

-- 7B
insert into EmployeeTerritories(EmployeeID , TerritoryID) 
select 
( select EmployeeID from Employees where FirstName = 'Robert' and LastName = 'King') , TerritoryID
from EmployeeTerritories
where EmployeeID =( select EmployeeID from Employees where FirstName = 'Andrew' and LastName = 'Fuller')

-- 8

delete from Products 
where UnitsInStock < 5 and CategoryID = (select CategoryID from Categories where CategoryName = 'Seafood')

-- Que 9
delete from [Order Details]
where OrderID in (select OrderID from Orders where CustomerID = 'CHOPS')

delete from Orders  where CustomerID = 'CHOPS'

-- Sawal 10
delete from [Order Details]
where OrderID in (select OrderID from Orders where YEAR(ShippedDate) = 1998 AND MONTH(ShippedDate) = 4 )

delete from Orders  where YEAR(ShippedDate) = 1998 AND MONTH(ShippedDate) = 4 