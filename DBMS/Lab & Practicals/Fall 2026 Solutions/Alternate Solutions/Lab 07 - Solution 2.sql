SELECT count(*) AS no_fax
FROM customers
WHERE fax IS NULL;


SELECT count(*) AS order_1997
FROM orders
WHERE datepart(YEAR, orderdate) = 1997;


SELECT count(*) AS sales_rep
FROM customers
WHERE contacttitle = 'Sales Representative';


SELECT sum(quantity) AS order_11070
FROM [order details]
WHERE orderid = 11070;


SELECT count(*) AS uk_usa_customers
FROM customers
WHERE (country = 'UK'
       OR country = 'USA');


SELECT sum(unitsinstock) AS unit_sum_of_all
FROM products;


SELECT sum(unitsinstock*unitprice) AS worth
FROM products;


SELECT count(*) AS london_residents
FROM employees
WHERE city = 'London';


SELECT count(*) AS female_employee
FROM employees
WHERE ((titleofcourtesy like 'Ms.'
        OR titleofcourtesy = 'Mrs.'
        OR titleofcourtesy = 'Miss.')
       AND title != 'Doctor');


SELECT orders.orderdate,
       [order details].orderid,
       products.productname
FROM orders
INNER JOIN [order details] ON orders.orderid = [order details].orderid
INNER JOIN products ON [order details].productid = products.productid;


SELECT orders.orderdate,
       [order details].orderid,
       products.productname,
       customers.contactname
FROM orders
INNER JOIN [order details] ON orders.orderid = [order details].orderid
INNER JOIN products ON [order details].productid = products.productid
INNER JOIN customers ON orders.customerid = customers.customerid;


SELECT orders.orderid,
       orders.orderdate,
       products.productname,
       categories.categoryname
FROM orders
INNER JOIN [order details] ON orders.orderid = [order details].orderid
INNER JOIN products ON [order details].productid = products.productid
INNER JOIN categories ON products.categoryid = categories.categoryid
WHERE categories.categoryname = 'Seafood';


SELECT customers.contactname
FROM customers
LEFT JOIN orders ON customers.customerid = orders.customerid
WHERE orders.orderid IS NULL;


SELECT DISTINCT [order details].orderid
FROM [order details]
INNER JOIN products ON [order details].productid = products.productid
INNER JOIN categories ON products.categoryid = categories.categoryid
WHERE categoryname IN ('Meat/Poultry',
                       'Dairy Products');


SELECT employees.firstname + ' ' + employees.lastname AS employeefullname,
       customers.contactname
FROM employees
CROSS JOIN customers
