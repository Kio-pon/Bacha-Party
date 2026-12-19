-- Lab 11 student

-- Q1
create view [Product Summary]
AS
SELECT p.ProductName, s.CompanyName as SupplierName, c.CategoryName ,p.UnitPrice,
       COUNT(od.OrderID) AS NoOfOrders , sum(od.Quantity) as TotalQtySold
from Products p
left join Suppliers s on p.SupplierID = s.SupplierID
LEFT JOIN Categories c ON p.CategoryID=c.CategoryID
left outer join [Order Details] od on p.ProductID = od.ProductID
group by p.ProductID, p.ProductName, s.CompanyName,c.CategoryName, p.UnitPrice

GO
select * from [Product Summary]
GO


-- question 2
CREATE VIEW [Employee Summary] AS
select e.FirstName + ' ' + e.LastName AS EmployeeName,
       m.FirstName+' '+m.LastName as ManagerName,
       DATEDIFF(year, e.BirthDate, GETDATE()) AS Age ,
       datediff(YEAR, e.HireDate, getdate()) as YearsWithCompany,
       count(o.OrderID) AS NoOfOrders
FROM Employees e
left join Employees m ON e.ReportsTo = m.EmployeeID
LEFT OUTER JOIN Orders o on e.EmployeeID = o.EmployeeID
GROUP BY e.EmployeeID, e.FirstName, e.LastName, m.FirstName, m.LastName, e.BirthDate,e.HireDate
GO

SELECT * FROM [Employee Summary]

GO


--Question # 3
create procedure OfferDiscount
@ProductID int, @Discount float
as
begin
    -- reduce price of product
    UPDATE Products
    SET UnitPrice = UnitPrice - (UnitPrice*@Discount/100)
    where ProductID = @ProductID

    -- orders not shipped yet
    update [Order Details]
    set UnitPrice = UnitPrice - (UnitPrice * @Discount / 100)
    WHERE ProductID = @ProductID
    and OrderID IN (select OrderID from Orders where ShippedDate is null)
end
GO

begin transaction
EXEC OfferDiscount 1, 10
rollback

GO


-- Que 4
create procedure DeleteEmployee
@e1 int
AS
begin
    declare @m1 int
    set @m1 = (select ReportsTo from Employees where EmployeeID = @e1)

    IF @m1 is null
        print 'Top manager cannot be deleted'
    else if exists (select * from Orders where EmployeeID = @e1)
        PRINT 'Employee has worked on orders, cannot be deleted'
    ELSE
    begin
        -- remove from territories
        delete from EmployeeTerritories where EmployeeID = @e1

        -- subordinates go to manager of e1
        UPDATE Employees SET ReportsTo = @m1
        where ReportsTo = @e1

        -- delete employee
        delete from Employees  where EmployeeID = @e1
    end
END
GO

begin transaction
exec DeleteEmployee 5
ROLLBACK

GO


-- Sawal 5
CREATE PROCEDURE CopyOrder
@OrderID int, @CustomerID nchar(5)
as
BEGIN
    declare @NewOrderID int

    insert into Orders (CustomerID, EmployeeID, OrderDate, RequiredDate, ShipVia, Freight,
                        ShipName, ShipAddress, ShipCity, ShipRegion, ShipPostalCode, ShipCountry)
    select @CustomerID, EmployeeID, GETDATE(), RequiredDate, ShipVia, Freight,
           ShipName, ShipAddress,ShipCity, ShipRegion, ShipPostalCode, ShipCountry
    from Orders
    WHERE OrderID = @OrderID

    set @NewOrderID = (select max(OrderID) from Orders)

    -- copy products of the order
    INSERT INTO [Order Details] (OrderID, ProductID, UnitPrice, Quantity, Discount)
    select @NewOrderID , ProductID, UnitPrice, Quantity, Discount
    from [Order Details]
    where OrderID = @OrderID
end
GO

begin transaction
EXEC CopyOrder 10248, 'ALFKI'
select * from Orders where OrderID = (select max(OrderID) from Orders)
select * from [Order Details] where OrderID = (select max(OrderID) from Orders)
rollback

GO
