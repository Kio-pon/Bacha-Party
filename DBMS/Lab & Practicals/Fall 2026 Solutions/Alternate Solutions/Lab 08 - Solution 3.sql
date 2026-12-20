SELECT employeeid
FROM orders
WHERE orderid =
        (SELECT min(orderid)
         FROM orders
         WHERE orderdate =
                 (SELECT min(orderdate)
                  FROM orders
                  WHERE year(orderdate) = 1998));


SELECT employeeid
FROM employees
WHERE reportsto =
        (SELECT employeeid
         FROM employees
         WHERE reportsto IS NULL);


SELECT DISTINCT employeeid
FROM employeeterritories
WHERE territoryid IN
        (SELECT territoryid
         FROM territories
         WHERE regionid IN
                 (SELECT regionid
                  FROM region
                  WHERE rtrim(regiondescription) IN ('Western',
                                                     'Eastern')));


SELECT contactname
FROM customers
WHERE country = 'Germany'
UNION ALL
SELECT contactname
FROM suppliers
WHERE country = 'Germany';


SELECT productname
FROM products
WHERE unitprice =
        (SELECT min(unitprice)
         FROM
             (SELECT DISTINCT top 3 unitprice
              FROM products
              ORDER BY unitprice DESC) AS t);


SELECT employeeid,
       CASE
           WHEN datediff(YEAR, hiredate, getdate()) > 5 THEN 3
           WHEN datediff(YEAR, hiredate, getdate()) >= 3 THEN 2
           ELSE 1
       END AS senioritylevel
FROM employees;


SELECT productname,
       CASE
           WHEN unitprice > 80 THEN 'Costly'
           WHEN unitprice >= 30 THEN 'Economical'
           ELSE 'Cheap'
       END AS types
FROM products;


SELECT productname,
       CASE
           WHEN n >= 50 THEN 'Customer favourite'
           WHEN n >= 30 THEN 'Trending'
           WHEN n >= 10 THEN 'on the rise'
           ELSE 'not popular'
       END AS trend
FROM
    (SELECT productname,

         (SELECT count(*)
          FROM [order details] d
          WHERE d.productid = p.productid
              AND d.orderid IN
                  (SELECT orderid
                   FROM orders
                   WHERE year(orderdate) = 1997)) AS n
     FROM products p) AS t;


SELECT customerid,

    (SELECT count(*)
     FROM orders o
     WHERE o.customerid = c.customerid) AS ordercount
FROM customers c;


SELECT DISTINCT customerid
FROM orders
WHERE orderid IN
        (SELECT orderid
         FROM [order details]
         WHERE productid IN
                 (SELECT productid
                  FROM products
                  WHERE unitprice >
                          (SELECT avg(unitprice)
                           FROM products)));


SELECT contactname
FROM customers
WHERE customerid IN
        (SELECT customerid
         FROM orders
         WHERE orderid IN
                 (SELECT orderid
                  FROM [order details]
                  WHERE productid IN
                          (SELECT productid
                           FROM products
                           WHERE categoryid =
                                   (SELECT categoryid
                                    FROM products
                                    WHERE productname = 'Chai'))));


SELECT contactname,

    (SELECT count(*)
     FROM orders o
     WHERE o.customerid = c.customerid) AS numberoforders
FROM customers c
WHERE customerid =
        (SELECT top 1 customerid
         FROM orders
         GROUP BY customerid
         ORDER BY count(*) DESC);


SELECT contactname
FROM customers
WHERE customerid IN
        (SELECT customerid
         FROM orders
         WHERE orderid IN
                 (SELECT orderid
                  FROM [order details]
                  WHERE productid IN
                          (SELECT productid
                           FROM products
                           WHERE unitprice =
                                   (SELECT max(unitprice)
                                    FROM products))));


SELECT avg(n * 1.0) AS averageproductsperorder
FROM
    (SELECT count(productid) AS n
     FROM [order details]
     GROUP BY orderid) AS t;


SELECT categoryname
FROM categories
WHERE categoryid IN
        (SELECT categoryid
         FROM products
         GROUP BY categoryid
         HAVING avg(unitprice) >
             (SELECT avg(unitprice)
              FROM products));


SELECT productname,
       unitprice
FROM products
WHERE unitprice =
        (SELECT max(unitprice)
         FROM products
         WHERE unitprice <
                 (SELECT max(unitprice)
                  FROM products));


SELECT avg(amount) AS averageorderamount
FROM
    (SELECT sum(unitprice * quantity * (1 - discount)) AS amount
     FROM [order details]
     WHERE orderid IN
             (SELECT orderid
              FROM orders
              WHERE customerid IN
                      (SELECT customerid
                       FROM customers
                       WHERE country = 'France'))
     GROUP BY orderid) AS t;
