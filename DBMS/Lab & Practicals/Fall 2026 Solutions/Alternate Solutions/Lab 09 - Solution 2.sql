INSERT INTO products (productname, categoryid, unitprice)
VALUES ('Coca Cola', 1, 90);


SELECT *
FROM products
INSERT INTO products (productname, categoryid, unitprice)
VALUES ('Fish', (SELECT categoryid FROM categories WHERE categoryname = 'Seafood'), 50) SELECT * FROM products UPDATE products SET unitprice = unitprice + (unitprice * 0.25) WHERE categoryid IN (SELECT categoryid FROM categories WHERE categoryname = 'Confections') SELECT * FROM products INSERT INTO categories (categoryname) VALUES ('Drinks') SELECT * FROM categories BEGIN TRANSACTION UPDATE categories SET description = (SELECT description FROM categories WHERE categoryname = 'Beverages') WHERE categoryname = 'Drinks' SELECT * FROM categories INSERT INTO products (productname, supplierid, categoryid, quantityperunit, unitprice, unitsinstock, unitsonorder, reorderlevel, discontinued) SELECT productname, supplierid,

                                                                                                                                                                                                                                                                                                                                             (SELECT categoryid FROM categories WHERE categoryname = 'Drinks'), quantityperunit,
                                                                                                                                                                                                                                                                                                                                                                                                                unitprice,
                                                                                                                                                                                                                                                                                                                                                                                                                unitsinstock,
                                                                                                                                                                                                                                                                                                                                                                                                                unitsonorder,
                                                                                                                                                                                                                                                                                                                                                                                                                reorderlevel,
                                                                                                                                                                                                                                                                                                                                                                                                                discontinued
FROM products
WHERE categoryid =
        (SELECT categoryid
         FROM categories
         WHERE categoryname = 'Beverages')
    SELECT *
    FROM products WHERE categoryid =
        (SELECT categoryid
         FROM categories
         WHERE categoryname = 'Drinks');


ROLLBACK TRANSACTION BEGIN TRANSACTION
UPDATE products
SET categoryid =
    (SELECT categoryid
     FROM categories
     WHERE categoryname = 'Drinks')
WHERE categoryid =
        (SELECT categoryid
         FROM categories
         WHERE categoryname = 'Beverages')
    SELECT *
    FROM products
    ROLLBACK TRANSACTION BEGIN TRANSACTION
    DELETE
    FROM employeeterritories WHERE employeeid =
        (SELECT employeeid
         FROM employees
         WHERE (firstname + lastname) = 'RobertKing')
    SELECT *
    FROM employeeterritories
    INSERT INTO employeeterritories (employeeid, territoryid)
SELECT
    (SELECT employeeid
     FROM employees
     WHERE (firstname + lastname) = 'RobertKing'), territoryid
FROM employeeterritories
WHERE employeeid =
        (SELECT employeeid
         FROM employees
         WHERE (firstname + lastname) = 'AndrewFuller')
    SELECT *
    FROM employeeterritories WHERE employeeid =
        (SELECT employeeid
         FROM employees
         WHERE (firstname + lastname) = 'RobertKing')
    SELECT *
    FROM employeeterritories
    ROLLBACK TRANSACTION BEGIN TRANSACTION
    DELETE
    FROM products WHERE categoryid =
        (SELECT categoryid
         FROM categories
         WHERE categoryname = 'Seafood')
    AND unitsinstock < 5;


SELECT *
FROM products
ROLLBACK TRANSACTION BEGIN TRANSACTION
DELETE
FROM [order details]
WHERE orderid IN
        (SELECT orderid
         FROM orders
         WHERE customerid= 'CHOPS')
    DELETE
    FROM orders WHERE customerid = 'CHOPS';


SELECT *
FROM orders
WHERE customerid = 'CHOPS'
    ROLLBACK TRANSACTION BEGIN TRANSACTION
    DELETE
    FROM [order details] WHERE orderid IN
        (SELECT orderid
         FROM orders
         WHERE shippeddate BETWEEN '1998-04-01' AND '1998-04-30')
    DELETE
    FROM orders WHERE shippeddate BETWEEN '1998-04-01' AND '1998-04-30';


SELECT *
FROM orders
WHERE shippeddate BETWEEN '1998-04-01' AND '1998-04-30';


ROLLBACK TRANSACTION
