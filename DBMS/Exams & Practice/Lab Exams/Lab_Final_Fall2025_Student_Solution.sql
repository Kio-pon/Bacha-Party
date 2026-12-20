SELECT concat(first_name, ' ', last_name) AS 'Full Name',
       dept_id AS 'Department ID',
       (CASE
            WHEN salary BETWEEN 0 AND 25000 THEN 'Low Salary'
            WHEN salary <= 75000 THEN 'Regular Salary'
            WHEN salary <= 150000 THEN 'High Salary'
            WHEN salary > 150000 THEN 'Executive Salary'
        END) AS 'Salary Status'
FROM worker
WHERE dept_id IS NOT NULL
ORDER BY joining_date DESC;


SELECT concat(first_name, ' ', last_name) AS 'Full Name',
       dept_id AS 'Department ID',
       (CASE
            WHEN datediff(YEAR, joining_date, getdate()) > 15 THEN 'Long Term Worker'
            WHEN datediff(YEAR, joining_date, getdate()) BETWEEN 5 AND 15 THEN 'Mid Term Worker'
            WHEN datediff(YEAR, joining_date, getdate()) < 5 THEN 'New Term Worker'
        END) AS 'Experience Level'
FROM worker
WHERE dept_id IS NOT NULL
ORDER BY joining_date DESC;


SELECT worker_ref_id AS 'Worker ID',
       (CASE
            WHEN datediff(YEAR, bonus_date, getdate()) <= 7 THEN 'Excellent'
            WHEN datediff(YEAR, bonus_date, getdate()) = 8 THEN 'Satisfactory'
            WHEN datediff(YEAR, bonus_date, getdate()) >= 8 THEN 'Poor'
        END) AS 'Perfomance Level'
FROM bonus
WHERE bonus_amount > 3000
ORDER BY bonus_date DESC;


SELECT dept_name AS 'DepartmentName',
       max(salary) AS 'Max Salary'
FROM department
INNER JOIN worker ON department.id = worker.dept_id
GROUP BY dept_name
SELECT year(bonus_date) AS 'Year',
       sum(bonus_amount) AS 'TotalBonus'
FROM bonus
GROUP BY year(bonus_date)
HAVING sum(bonus_amount) > 7500;


SELECT worker_id,
       last_name,
       count(designation_id)
FROM worker
INNER JOIN title ON worker.worker_id = title.worker_ref_id
GROUP BY worker_id,
         last_name;


SELECT worker_ref_id AS 'Worker ID',
       sum(bonus_amount) AS 'TotalBonus'
FROM bonus
GROUP BY worker_ref_id
HAVING count(worker_ref_id) > 1;


SELECT worker_id,
       first_name,
       last_name
FROM worker
LEFT JOIN bonus ON worker.worker_id = bonus.worker_ref_id
WHERE worker_ref_id IS NULL;


SELECT worker_id,
       first_name,
       last_name,
       (
            (SELECT max(salary)
             FROM worker) - salary) AS 'SALARY_DIFFERNCE'
FROM worker;


SELECT worker_id,
       salary
FROM worker;
