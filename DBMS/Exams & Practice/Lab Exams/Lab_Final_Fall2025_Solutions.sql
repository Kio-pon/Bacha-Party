-- Lab Final (Fall 2025) solutions, T-SQL. Run Lab_Data_DDL.sql first.

-- Q1. Bonus categories for 2017
-- List worker IDs, bonus categories and bonus dates of all workers who got bonuses in the year 2017, in the decreasing order of their worker IDs. For bonus category, the following conditions apply: If bonus amount is above 5000, then the bonus category will be 'High Bonus'. If bonus amount is >= 1000 and <= 5000, then the bonus category will be 'Standard Bonus'. For all other amounts, it is considered as 'Average Bonus'.
SELECT B.WORKER_REF_ID AS [Worker ID],
       CASE
           WHEN B.BONUS_AMOUNT > 5000                      THEN 'High Bonus'
           WHEN B.BONUS_AMOUNT >= 1000 AND B.BONUS_AMOUNT <= 5000 THEN 'Standard Bonus'
           ELSE 'Average Bonus'
       END AS [Bonus Category],
       CAST(B.BONUS_DATE AS date) AS [Bonus Date]
FROM Bonus AS B
WHERE YEAR(B.BONUS_DATE) = 2017
ORDER BY B.WORKER_REF_ID DESC;
GO

-- Q2. Workers who received a bonus
-- Display the number of workers who have received a bonus.
SELECT COUNT(DISTINCT WORKER_REF_ID) AS WorkersWithBonus
FROM Bonus;
GO

-- Q3. Total bonus above 7000
-- List the ID and total bonus of all the employees who have received more than 7000 as total bonus during their employment with the company.
SELECT WORKER_REF_ID, SUM(BONUS_AMOUNT) AS TotalBonus
FROM Bonus
GROUP BY WORKER_REF_ID
HAVING SUM(BONUS_AMOUNT) > 7000;
GO

-- Q4. Workers who share a joining date
-- List full name, joining date, number of years since joining, and salary of all workers who share the same joining date with at least one other worker in the organization. Sort the results in the decreasing order of their years since joining and alphabetically by name (for same years since joining).
SELECT W.FIRST_NAME + ' ' + W.LAST_NAME           AS WorkerName,
       CAST(W.JOINING_DATE AS date)              AS JoiningDate,
       DATEDIFF(YEAR, W.JOINING_DATE, GETDATE()) AS YearsSinceJoining,
       W.SALARY
FROM Worker AS W
WHERE W.JOINING_DATE IN (SELECT JOINING_DATE
                         FROM Worker
                         GROUP BY JOINING_DATE
                         HAVING COUNT(*) > 1)
ORDER BY YearsSinceJoining DESC, WorkerName ASC;
GO

-- Q5. Each designation with the worker's top bonus
-- For every designation record in Title, show the designation title, the worker ID, the date it took effect and the highest bonus that worker has ever received (MaxBonus). Workers with no bonus must still appear. Sort by MaxBonus, largest first, then by AFFECTED_FROM.
SELECT D.TITLE, T.WORKER_REF_ID, T.AFFECTED_FROM,
       MAX(B.BONUS_AMOUNT) AS MaxBonus
FROM Title AS T
INNER JOIN Designation AS D ON T.DESIGNATION_ID = D.ID
LEFT  JOIN Bonus       AS B ON B.WORKER_REF_ID = T.WORKER_REF_ID
GROUP BY D.TITLE, T.WORKER_REF_ID, T.AFFECTED_FROM
ORDER BY MaxBonus DESC, T.AFFECTED_FROM;
GO

-- Q6. Current designation of each worker
-- A worker's current designation is the one with the latest AFFECTED_FROM date. Show each worker's ID, full name (WorkerName), current designation title (CurrentTitle) and the date it took effect. Sort by worker ID.
SELECT W.WORKER_ID,
       W.FIRST_NAME + ' ' + W.LAST_NAME AS WorkerName,
       D.TITLE                          AS CurrentTitle,
       T.AFFECTED_FROM
FROM Worker AS W
INNER JOIN Title       AS T ON T.WORKER_REF_ID = W.WORKER_ID
INNER JOIN Designation AS D ON D.ID = T.DESIGNATION_ID
WHERE T.AFFECTED_FROM = (SELECT MAX(T2.AFFECTED_FROM)
                         FROM Title AS T2
                         WHERE T2.WORKER_REF_ID = W.WORKER_ID)
ORDER BY W.WORKER_ID;
GO

-- Q7. Mid-year joiners and their designation
-- Show the ID, first name, joining date and designation of each worker who joined in June or later in any year from 2014 onwards. Show 'No designation' for workers who have no title.
SELECT W.WORKER_ID, W.FIRST_NAME, W.JOINING_DATE,
       ISNULL(D.TITLE, 'No designation') AS First_designation
FROM Worker AS W
LEFT JOIN Title       AS T ON T.WORKER_REF_ID = W.WORKER_ID
LEFT JOIN Designation AS D ON D.ID = T.DESIGNATION_ID
WHERE MONTH(W.JOINING_DATE) > 5
  AND YEAR(W.JOINING_DATE) >= 2014;
GO

-- Q8. Second-highest total bonus
-- Find the worker with the second-highest total bonus. Show the worker ID and last name.
SELECT TOP 1 X.WORKER_REF_ID, W.LAST_NAME
FROM (SELECT TOP 2 WORKER_REF_ID, SUM(BONUS_AMOUNT) AS TotalBonus
      FROM Bonus
      GROUP BY WORKER_REF_ID
      ORDER BY SUM(BONUS_AMOUNT) DESC) AS X
INNER JOIN Worker AS W ON W.WORKER_ID = X.WORKER_REF_ID
ORDER BY X.TotalBonus ASC;

-- Same answer with OFFSET-FETCH
SELECT W.WORKER_ID, W.LAST_NAME
FROM Worker AS W
INNER JOIN Bonus AS B ON B.WORKER_REF_ID = W.WORKER_ID
GROUP BY W.WORKER_ID, W.LAST_NAME
ORDER BY SUM(B.BONUS_AMOUNT) DESC
OFFSET 1 ROWS FETCH NEXT 1 ROWS ONLY;
GO

-- Q9. Departments with exactly one bonus in 2017
-- List the names of departments that paid exactly one bonus in 2017.
SELECT D.DEPT_NAME
FROM Department AS D
INNER JOIN Worker AS W ON D.ID = W.DEPT_ID
INNER JOIN Bonus  AS B ON B.WORKER_REF_ID = W.WORKER_ID
WHERE YEAR(B.BONUS_DATE) = 2017
GROUP BY D.DEPT_NAME
HAVING COUNT(*) = 1;
GO

-- Q10. Raise for Admin workers without a bonus
-- Inside a transaction, give a 3% raise to every worker in the Admin department who has never received a bonus. Show all worker IDs and salaries to check the change, then roll the transaction back.
BEGIN TRANSACTION;

UPDATE Worker
SET SALARY = SALARY * 1.03
WHERE WORKER_ID IN (SELECT W.WORKER_ID
                    FROM Worker AS W
                    INNER JOIN Department AS D ON W.DEPT_ID = D.ID
                    LEFT  JOIN Bonus      AS B ON B.WORKER_REF_ID = W.WORKER_ID
                    WHERE B.WORKER_REF_ID IS NULL
                      AND D.DEPT_NAME = 'Admin');

SELECT WORKER_ID, SALARY FROM Worker;

ROLLBACK TRANSACTION;
GO
