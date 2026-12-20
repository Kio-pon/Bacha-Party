SELECT *
FROM customers
SELECT orderid,
       orderdate,
       shipcity,
       shipcountry
FROM orders
SELECT orderid,
       orderdate,
       customerid
FROM orders
WHERE shipcountry = 'France';


SELECT orderid,
       orderdate,
       customerid
FROM orders
WHERE shipcountry = 'France'
    OR shipcountry = 'Brazil';


SELECT orderid,
       orderdate,
       freight,
       shipcountry
FROM orders
WHERE (shipcountry = 'France'
       OR shipcountry = 'Sweden')
    AND freight > 40;


SELECT titleofcourtesy + ' ' + firstname + ' ' + lastname AS employeefullname,
       title
FROM employees
SELECT orderid,
       orderdate,
       shipname,
       shipaddress,
       shipcity,
       shipcountry
FROM orders
WHERE shipaddress like '%box%' ;


SELECT orderid,
       customerid
FROM orders
WHERE (customerid like 'C%'
       AND customerid like '%S');


SELECT firstname + ' ' + lastname AS employeename
FROM employees
WHERE (datepart(YEAR, getdate()) - datepart(YEAR, hiredate) > 10);


SELECT orderid,
       (datepart(DAY, shippeddate) - datepart(DAY, orderdate)) AS shiptime
FROM orders
SELECT customerid
FROM customers
WHERE fax IS NULL;


SELECT productid,
       productname
FROM products
WHERE (quantityperunit like '%box%');
