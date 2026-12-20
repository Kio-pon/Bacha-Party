SELECT s.companyname AS companyname,
       count(p.productid) AS [no of products]
FROM suppliers s
INNER JOIN products p ON s.supplierid = p.supplierid
GROUP BY s.companyname
ORDER BY count(p.productid) DESC;


SELECT s.companyname AS companyname,
       c.categoryname AS categoryname,
       count(p.productid) AS [no.of products],
       avg(p.unitprice) AS averageprice,
       sum(p.unitsinstock) AS [total units in stock]
FROM suppliers s
INNER JOIN products p ON s.supplierid = p.supplierid
INNER JOIN categories c ON p.categoryid = c.categoryid
GROUP BY s.companyname,
         c.categoryname;


SELECT s.companyname AS [supplier name]
FROM suppliers s
INNER JOIN products p ON s.supplierid = p.supplierid
GROUP BY s.companyname
HAVING count(p.productid) > 4;


SELECT r.regiondescription AS regiondescription,
       count(e.employeeid) AS [no. of employees]
FROM region r
INNER JOIN territories t ON r.regionid = t.regionid
INNER JOIN employeeterritories et ON t.territoryid = et.territoryid
INNER JOIN employees e ON et.employeeid = e.employeeid
GROUP BY r.regiondescription
ORDER BY r.regiondescription ASC;


SELECT orderid,
       sum((unitprice * quantity) * (1 - discount)) AS [total amount]
FROM [order details]
GROUP BY orderid;


SELECT c.categoryname AS [category name],
       count(p.productid) AS [no of products]
FROM categories c
INNER JOIN products p ON c.categoryid = p.categoryid
GROUP BY c.categoryname;


SELECT c.contactname AS contactname,
       s.companyname AS companyname,
       count(o.orderid) AS [no. of orders]
FROM customers c
INNER JOIN orders o ON c.customerid = o.customerid
INNER JOIN [order details] od ON o.orderid = od.orderid
INNER JOIN products p ON od.productid = p.productid
INNER JOIN suppliers s ON p.supplierid = s.supplierid
GROUP BY c.contactname,
         s.companyname;


SELECT e.firstname + ' ' + e.lastname AS employeename,
       datepart(YEAR, o.orderdate) AS YEAR,
       count(o.orderid) AS [no. of orders]
FROM employees e
INNER JOIN orders o ON e.employeeid = o.employeeid
GROUP BY e.firstname + ' ' + e.lastname,
         datepart(YEAR, o.orderdate);


SELECT m.firstname + ' ' + m.lastname AS [manager name],
       e.firstname + ' ' + e.lastname AS [employee name],
       count(o.orderid) AS [no. of orders]
FROM employees e
INNER JOIN employees m ON e.reportsto = m.employeeid
INNER JOIN orders o ON e.employeeid = o.employeeid
GROUP BY m.firstname + ' ' + m.lastname,
         e.firstname + ' ' + e.lastname
ORDER BY count(o.orderid) DESC;


SELECT r.regiondescription AS [region name],
       count(DISTINCT e.employeeid) AS [no. of employees]
FROM region r
LEFT JOIN territories t ON r.regionid = t.regionid
LEFT JOIN employeeterritories et ON t.territoryid = et.territoryid
LEFT JOIN employees e ON et.employeeid = e.employeeid
GROUP BY r.regiondescription;


SELECT e.firstname + ' ' + e.lastname AS [employee full name],
       c.contactname AS [customer name]
FROM employees e
CROSS JOIN customers c
ORDER BY e.employeeid;


SELECT customerid,
       contactname
FROM customers
ORDER BY country,
         contactname;


SELECT count(DISTINCT e.employeeid) AS numberofemployees,

    (SELECT count(c.customerid)
     FROM customers c
     WHERE c.city = e.city) AS customers,
       e.city AS cityname
FROM employees e
GROUP BY e.city
ORDER BY e.city
SELECT city AS cityname,

    (SELECT count(*)
     FROM employees e
     WHERE e.city = c.city) AS [number of employees],

    (SELECT count(*)
     FROM customers cust
     WHERE cust.city = c.city) AS customers
FROM
    (SELECT city
     FROM employees
     UNION SELECT city
     FROM customers) c
ORDER BY cityname;


SELECT o.orderid,
       e.firstname + ' ' + e.lastname AS [employee full name]
FROM orders o
INNER JOIN employees e ON o.employeeid = e.employeeid
WHERE o.shippeddate > o.requireddate;


SELECT productid,
       sum(quantity) AS totalquantity
FROM [order details]
GROUP BY productid
HAVING sum(quantity) < 200;


SELECT customerid,
       count(orderid) AS [total number of orders]
FROM orders
WHERE orderdate > '1996-12-31'
GROUP BY customerid
HAVING count(orderid) > 15;
