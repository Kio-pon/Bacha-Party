CREATE VIEW [product summary] AS
SELECT p.productname,
       s.companyname AS suppliername,
       c.categoryname,
       p.unitprice,
       count(od.orderid) AS nooforders,
       sum(od.quantity) AS totalqtysold
FROM products p
LEFT JOIN suppliers s ON p.supplierid = s.supplierid
LEFT JOIN categories c ON p.categoryid=c.categoryid
LEFT OUTER JOIN [order details] od ON p.productid = od.productid
GROUP BY p.productid,
         p.productname,
         s.companyname,
         c.categoryname,
         p.unitprice GO


SELECT *
FROM [product summary] GO


CREATE VIEW [employee summary] AS
SELECT e.firstname + ' ' + e.lastname AS employeename,
       m.firstname+' '+m.lastname AS managername,
       datediff(YEAR, e.birthdate, getdate()) AS age,
       datediff(YEAR, e.hiredate, getdate()) AS yearswithcompany,
       count(o.orderid) AS nooforders
FROM employees e
LEFT JOIN employees m ON e.reportsto = m.employeeid
LEFT OUTER JOIN orders o ON e.employeeid = o.employeeid
GROUP BY e.employeeid,
         e.firstname,
         e.lastname,
         m.firstname,
         m.lastname,
         e.birthdate,
         e.hiredate GO


SELECT *
FROM [employee summary] GO


CREATE PROCEDURE offerdiscount @productid int, @discount float AS BEGIN
UPDATE products
SET unitprice = unitprice - (unitprice*@discount/100)
WHERE productid = @productid
    UPDATE [order details]
    SET unitprice = unitprice - (unitprice * @discount / 100) WHERE productid = @productid
    AND orderid IN
        (SELECT orderid
         FROM orders
         WHERE shippeddate IS NULL) END GO

BEGIN TRANSACTION EXEC offerdiscount 1,
                                     10
ROLLBACK GO


CREATE PROCEDURE deleteemployee @e1 int AS BEGIN DECLARE @m1 int
SET @m1 =
    (SELECT reportsto
     FROM employees
     WHERE employeeid = @e1) IF @m1 IS NULL PRINT 'Top manager cannot be deleted' ELSE IF EXISTS
    (SELECT *
     FROM orders
     WHERE employeeid = @e1) PRINT 'Employee has worked on orders, cannot be deleted' ELSE BEGIN
DELETE
FROM employeeterritories
WHERE employeeid = @e1
    UPDATE employees
    SET reportsto = @m1 WHERE reportsto = @e1
    DELETE
    FROM employees WHERE employeeid = @e1 END END GO

BEGIN TRANSACTION EXEC deleteemployee 5
ROLLBACK GO


CREATE PROCEDURE copyorder @orderid int, @customerid nchar(5) AS BEGIN DECLARE @neworderid int
INSERT INTO orders (customerid, employeeid, orderdate, requireddate, shipvia, freight, shipname, shipaddress, shipcity, shipregion, shippostalcode, shipcountry)
SELECT @customerid,
       employeeid,
       getdate(),
       requireddate,
       shipvia,
       freight,
       shipname,
       shipaddress,
       shipcity,
       shipregion,
       shippostalcode,
       shipcountry
FROM orders
WHERE orderid = @orderid
    SET @neworderid =
        (SELECT max(orderid)
         FROM orders)
    INSERT INTO [order details] (orderid, productid, unitprice, quantity, discount)
SELECT @neworderid,
       productid,
       unitprice,
       quantity,
       discount
FROM [order details]
WHERE orderid = @orderid END GO

BEGIN TRANSACTION EXEC copyorder 10248,
                                 'ALFKI'
SELECT *
FROM orders
WHERE orderid =
        (SELECT max(orderid)
         FROM orders)
    SELECT *
    FROM [order details] WHERE orderid =
        (SELECT max(orderid)
         FROM orders)
    ROLLBACK GO
