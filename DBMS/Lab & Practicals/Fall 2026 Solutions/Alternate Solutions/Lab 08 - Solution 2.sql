SELECT top 1 employeeid
FROM orders
WHERE year(orderdate) = 1998
ORDER BY orderdate
SELECT employeeid
FROM employees
WHERE reportsto =
        (SELECT top 1 employeeid
         FROM employees
         WHERE (reportsto IS NULL))
    SELECT DISTINCT employeeid
    FROM employeeterritories WHERE territoryid IN
        (SELECT territoryid
         FROM territories
         WHERE regionid IN
                 (SELECT regionid
                  FROM region
                  WHERE regiondescription IN ('Western',
                                              'Eastern')))
    SELECT DISTINCT contactname
    FROM (
              (SELECT contactname
               FROM suppliers
               WHERE country = 'Germany')
          UNION ALL
              (SELECT contactname
               FROM customers
               WHERE country = 'Germany')) AS germanypeople;


SELECT productname
FROM products
WHERE unitprice =
        (SELECT max(unitprice)
         FROM products
         WHERE unitprice <
                 (SELECT max(unitprice)
                  FROM products
                  WHERE unitprice <
                          (SELECT max(unitprice)
                           FROM products)));


SELECT employeeid,
       3 AS senioritylevel
FROM employees
WHERE datediff(YEAR, hiredate, getdate()) > 5
UNION ALL
SELECT employeeid,
       2 AS senioritylevel
FROM employees
WHERE datediff(YEAR, hiredate, getdate()) BETWEEN 3 AND 5
UNION ALL
SELECT employeeid,
       1 AS senioritylevel
FROM employees
WHERE datediff(YEAR, hiredate, getdate()) < 3;


SELECT productname,
       CASE
           WHEN unitprice > 80 THEN 'Costly'
           WHEN unitprice BETWEEN 30 AND 80 THEN 'Economical'
           ELSE 'Cheap'
       END AS types
FROM products;


SELECT p.productname,
       CASE
           WHEN
                    (SELECT count(*)
                     FROM [order details] od
                     WHERE od.productid = p.productid
                         AND od.orderid IN
                             (SELECT orderid
                              FROM orders
                              WHERE year(orderdate) = 1997)) >= 50 THEN 'Customer favourite'
           WHEN
                    (SELECT count(*)
                     FROM [order details] od
                     WHERE od.productid = p.productid
                         AND od.orderid IN
                             (SELECT orderid
                              FROM orders
                              WHERE year(orderdate) = 1997)) BETWEEN 30 AND 49 THEN 'Trending'
           WHEN
                    (SELECT count(*)
                     FROM [order details] od
                     WHERE od.productid = p.productid
                         AND od.orderid IN
                             (SELECT orderid
                              FROM orders
                              WHERE year(orderdate) = 1997)) BETWEEN 10 AND 29 THEN 'on the rise'
           ELSE 'not popular'
       END AS trend
FROM products p;


SELECT customerid,

    (SELECT count(*)
     FROM orders o
     WHERE o.customerid = c.customerid) AS ordercount
FROM customers c;


SELECT DISTINCT customerid
FROM orders
WHERE orderid IN
        (SELECT DISTINCT orderid
         FROM [order details]
         WHERE productid IN
                 (SELECT productid
                  FROM products
                  WHERE unitprice >
                          (SELECT avg(unitprice)
                           FROM products)));


SELECT DISTINCT c.contactname
FROM customers c
WHERE c.customerid IN
        (SELECT o.customerid
         FROM orders o
         WHERE o.orderid IN
                 (SELECT od.orderid
                  FROM [order details] od
                  WHERE od.productid IN
                          (SELECT p.productid
                           FROM products p
                           WHERE p.categoryid =
                                   (SELECT categoryid
                                    FROM products
                                    WHERE productname = 'Chai'))));


SELECT top 1 c.contactname,

    (SELECT count(*)
     FROM orders o
     WHERE o.customerid = c.customerid) AS numberoforders
FROM customers c
ORDER BY numberoforders DESC;


SELECT DISTINCT contactname
FROM customers
WHERE customerid IN
        (SELECT o.customerid
         FROM orders o
         WHERE o.orderid IN
                 (SELECT o.orderid
                  FROM [order details] o
                  WHERE o.productid IN
                          (SELECT productid
                           FROM products
                           WHERE unitprice =
                                   (SELECT max(unitprice)
                                    FROM products))))
    SELECT avg(productcount) AS averageproductsperorder
    FROM
        (SELECT count(productid) AS productcount
         FROM [order details]
         GROUP BY orderid) AS orderproducts;


SELECT categoryname
FROM categories
WHERE categoryid IN
        (SELECT categoryid
         FROM products
         GROUP BY categoryid
         HAVING avg(unitprice) >
             (SELECT avg(unitprice)
              FROM products))
    SELECT top 1 productname,
               unitprice
    FROM products WHERE unitprice <
        (SELECT max(unitprice)
         FROM products)
ORDER BY unitprice DESC;


SELECT avg(ordercount) AS averageorderamount
FROM
    (SELECT count(orderid) AS ordercount
     FROM orders
     WHERE customerid IN
             (SELECT customerid
              FROM customers
              WHERE country = 'France')
     GROUP BY customerid) AS customerorders;
