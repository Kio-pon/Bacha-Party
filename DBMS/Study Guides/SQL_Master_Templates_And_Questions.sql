/* ============================================================================
   DBMS LAB FINAL MASTER SQL FILE (SQL SERVER / T-SQL)
   Covers EVERY topic studied in CS355/CE373 Labs 5-11, Lectures Weeks 6-9,
   Quiz 4, Homework 2 (Fall 2024), and TWO Past Lab Finals (20 Questions Total!).

   Target Schema: Lab_Data_DDL.sql (Fall 2025 & Fall 2026 Lab Final ERD)
   Tables:
     1. Department  (ID PK, DEPT_NAME)
     2. Designation (ID PK, TITLE)
     3. Worker      (WORKER_ID PK, FIRST_NAME, LAST_NAME, SALARY, JOINING_DATE, DEPT_ID FK->Department)
     4. Bonus       (WORKER_REF_ID FK->Worker [ON DELETE CASCADE], BONUS_AMOUNT, BONUS_DATE) -- NO PK!
     5. Title       (WORKER_REF_ID FK->Worker [ON DELETE CASCADE], AFFECTED_FROM, DESIGNATION_ID FK->Designation)

   HOW TO USE THIS FILE IN AN EXAM / QUIZ:
     1. Highlight ONLY the query you want in SSMS and press F5 (or Ctrl+E).
     2. Ctrl+F for keywords like:
        [FINAL Q], [FINAL2 Q], [PATTERN], [TEMPLATE], [IF-ELSE], [CASE],
        [SUBQUERY], [JOIN], [GROUP BY], [NTH], [DIVISION], [PROC], [VIEW],
        [WHILE], [DML], [DDL], [TRAP], [HW2 Q], [COMPLEX]
     3. Replace values marked with /*CHANGE*/ or <...> to fit your question.
     4. All UPDATE/DELETE/INSERT/EXEC tests use BEGIN TRANSACTION ... ROLLBACK
        so your base tables stay clean!
   ============================================================================ */


/* ============================================================================
   TOP SECTION: [FINAL Q] LAST SEM LAB FINAL EXAM QUESTIONS & SOLUTIONS (FALL 2025)
   Exact schema: Lab_Data_DDL.sql (10 Official Questions, Verified!)
   ============================================================================ */

-- [FINAL Q1] Bonus categories for 2017 (CASE WHEN + YEAR + CAST + ORDER BY)
-- List worker IDs, bonus categories and bonus dates of all workers who got
-- bonuses in 2017, decreasing order of worker IDs.
-- >5000 -> 'High Bonus', 1000..5000 -> 'Standard Bonus', else 'Average Bonus'.
-- Expected: 4 rows (IDs: 6, 5, 3, 1)
SELECT B.WORKER_REF_ID AS [Worker ID],
       CASE
           WHEN B.BONUS_AMOUNT > 5000                             THEN 'High Bonus'
           WHEN B.BONUS_AMOUNT >= 1000 AND B.BONUS_AMOUNT <= 5000 THEN 'Standard Bonus'
           ELSE 'Average Bonus'
       END AS [Bonus Category],
       CAST(B.BONUS_DATE AS date) AS [Bonus Date]
FROM Bonus AS B
WHERE YEAR(B.BONUS_DATE) = 2017
ORDER BY B.WORKER_REF_ID DESC;
GO

-- [FINAL Q2] Workers who received a bonus (COUNT DISTINCT)
-- Display the number of workers who have received a bonus.
-- Expected: 1 row -> 6
SELECT COUNT(DISTINCT WORKER_REF_ID) AS WorkersWithBonus
FROM Bonus;
GO

-- [FINAL Q3] Total bonus above 7000 (GROUP BY + HAVING)
-- List ID and total bonus of employees with > 7000 total bonus.
-- Expected: 2 rows -> (1, 17500), (3, 7500)
SELECT WORKER_REF_ID, SUM(BONUS_AMOUNT) AS TotalBonus
FROM Bonus
GROUP BY WORKER_REF_ID
HAVING SUM(BONUS_AMOUNT) > 7000;
GO

-- [FINAL Q4] Workers who share a joining date (Subquery GROUP BY HAVING + DATEDIFF)
-- Full name, joining date, years since joining, salary of workers sharing a
-- joining date with >= 1 other worker. Sort: years DESC, name ASC.
-- Expected: 8 rows (Workers 7 & 8 drop out)
SELECT W.FIRST_NAME + ' ' + W.LAST_NAME           AS WorkerName,
       CAST(W.JOINING_DATE AS date)               AS JoiningDate,
       DATEDIFF(YEAR, W.JOINING_DATE, GETDATE())  AS YearsSinceJoining,
       W.SALARY
FROM Worker AS W
WHERE CAST(W.JOINING_DATE AS date) IN (
    SELECT CAST(JOINING_DATE AS date)
    FROM Worker
    GROUP BY CAST(JOINING_DATE AS date)
    HAVING COUNT(*) > 1
)
ORDER BY YearsSinceJoining DESC, WorkerName ASC;
GO

-- [FINAL Q5] Each designation record with worker's top bonus (LEFT JOIN + MAX)
-- For every record in Title: title, worker ID, affected_from, max bonus ever.
-- Workers with no bonus must still appear. Sort MaxBonus DESC, AFFECTED_FROM ASC.
-- Expected: 12 rows (Workers 7 & 8 appear with NULL MaxBonus)
SELECT D.TITLE, T.WORKER_REF_ID, T.AFFECTED_FROM,
       MAX(B.BONUS_AMOUNT) AS MaxBonus
FROM Title AS T
INNER JOIN Designation AS D ON T.DESIGNATION_ID = D.ID
LEFT  JOIN Bonus       AS B ON B.WORKER_REF_ID  = T.WORKER_REF_ID
GROUP BY D.TITLE, T.WORKER_REF_ID, T.AFFECTED_FROM
ORDER BY MaxBonus DESC, T.AFFECTED_FROM ASC;
GO

-- [FINAL Q6] Current designation of each worker (Correlated MAX(AFFECTED_FROM))
-- Latest AFFECTED_FROM per worker. Show ID, WorkerName, CurrentTitle, AFFECTED_FROM.
-- Expected: 8 rows (Workers 1..8)
SELECT W.WORKER_ID,
       W.FIRST_NAME + ' ' + W.LAST_NAME AS WorkerName,
       D.TITLE                          AS CurrentTitle,
       T.AFFECTED_FROM
FROM Worker AS W
INNER JOIN Title       AS T ON T.WORKER_REF_ID  = W.WORKER_ID
INNER JOIN Designation AS D ON D.ID             = T.DESIGNATION_ID
WHERE T.AFFECTED_FROM = (
    SELECT MAX(T2.AFFECTED_FROM)
    FROM Title AS T2
    WHERE T2.WORKER_REF_ID = W.WORKER_ID
)
ORDER BY W.WORKER_ID;
GO

-- [FINAL Q7] Mid-year joiners and their designation (LEFT JOIN + ISNULL + MONTH/YEAR)
-- Joined in June or later (MONTH > 5) from 2014 onwards. 'No designation' if none.
-- Expected: 5 rows (Workers 2, 5, 6, 9, 10)
SELECT W.WORKER_ID, W.FIRST_NAME, W.JOINING_DATE,
       ISNULL(D.TITLE, 'No designation') AS First_designation
FROM Worker AS W
LEFT JOIN Title       AS T ON T.WORKER_REF_ID  = W.WORKER_ID
LEFT JOIN Designation AS D ON D.ID             = T.DESIGNATION_ID
WHERE MONTH(W.JOINING_DATE) > 5
  AND YEAR(W.JOINING_DATE) >= 2014;
GO

-- [FINAL Q8] Second-highest total bonus (Derived TOP 2 / OFFSET-FETCH)
-- Expected: 1 row -> (3, 'Zain') [total = 7500]
SELECT TOP 1 X.WORKER_REF_ID, W.LAST_NAME
FROM (
    SELECT TOP 2 WORKER_REF_ID, SUM(BONUS_AMOUNT) AS TotalBonus
    FROM Bonus
    GROUP BY WORKER_REF_ID
    ORDER BY SUM(BONUS_AMOUNT) DESC
) AS X
INNER JOIN Worker AS W ON W.WORKER_ID = X.WORKER_REF_ID
ORDER BY X.TotalBonus ASC;

--   Alternative with OFFSET-FETCH:
SELECT W.WORKER_ID, W.LAST_NAME
FROM Worker AS W
INNER JOIN Bonus AS B ON B.WORKER_REF_ID = W.WORKER_ID
GROUP BY W.WORKER_ID, W.LAST_NAME
ORDER BY SUM(B.BONUS_AMOUNT) DESC
OFFSET 1 ROWS FETCH NEXT 1 ROWS ONLY;
GO

-- [FINAL Q9] Departments with exactly one bonus in 2017 (JOIN + WHERE + GROUP BY + HAVING)
-- Expected: 2 rows -> Account, Admin
SELECT D.DEPT_NAME
FROM Department AS D
INNER JOIN Worker AS W ON D.ID = W.DEPT_ID
INNER JOIN Bonus  AS B ON B.WORKER_REF_ID = W.WORKER_ID
WHERE YEAR(B.BONUS_DATE) = 2017
GROUP BY D.DEPT_NAME
HAVING COUNT(*) = 1;
GO

-- [FINAL Q10] Transaction: 3% raise for Admin workers without a bonus, verify, rollback
-- Expected: Worker 8 salary 300000 -> 309000 before ROLLBACK
BEGIN TRANSACTION;

UPDATE Worker
SET SALARY = SALARY * 1.03
WHERE WORKER_ID IN (
    SELECT W.WORKER_ID
    FROM Worker AS W
    INNER JOIN Department AS D ON W.DEPT_ID = D.ID
    LEFT  JOIN Bonus      AS B ON B.WORKER_REF_ID = W.WORKER_ID
    WHERE B.WORKER_REF_ID IS NULL
      AND D.DEPT_NAME = 'Admin'
);

SELECT WORKER_ID, SALARY FROM Worker;

ROLLBACK TRANSACTION;
GO


/* ============================================================================
   TOP SECTION B: [FINAL2 Q] PAST LAB FINAL #2 (10 MORE OFFICIAL QUESTIONS)
   Exact schema: Lab_Data_DDL.sql (Total = 20 Past Lab Final Questions!)
   ============================================================================ */

-- [FINAL2 Q1] Salary Tier Status for Assigned Workers (CONCAT + CASE + IS NOT NULL + ORDER BY)
-- Full name, Dept ID, Salary Status ('Low' 0..25k, 'Regular' <=75k, 'High' <=150k, 'Executive' >150k)
-- for workers with a department, newest joiners first.
-- Expected: 8 rows (Workers 9 & 10 excluded because DEPT_ID IS NULL)
SELECT CONCAT(FIRST_NAME, ' ', LAST_NAME) AS [Full Name],
       DEPT_ID                            AS [Department ID],
       CASE
           WHEN SALARY BETWEEN 0 AND 25000 THEN 'Low Salary'
           WHEN SALARY <= 75000            THEN 'Regular Salary'
           WHEN SALARY <= 150000           THEN 'High Salary'
           WHEN SALARY > 150000            THEN 'Executive Salary'
       END AS [Salary Status]
FROM Worker
WHERE DEPT_ID IS NOT NULL
ORDER BY JOINING_DATE DESC;
GO

-- [FINAL2 Q2] Experience Level using DATEDIFF (CONCAT + CASE + DATEDIFF + ORDER BY)
-- Long Term (>15 yrs), Mid Term (5..15 yrs), New Term (<5 yrs) for workers with DEPT_ID.
-- Expected: 8 rows
SELECT CONCAT(FIRST_NAME, ' ', LAST_NAME) AS [Full Name],
       DEPT_ID                            AS [Department ID],
       CASE
           WHEN DATEDIFF(YEAR, JOINING_DATE, GETDATE()) > 15             THEN 'Long Term Worker'
           WHEN DATEDIFF(YEAR, JOINING_DATE, GETDATE()) BETWEEN 5 AND 15 THEN 'Mid Term Worker'
           WHEN DATEDIFF(YEAR, JOINING_DATE, GETDATE()) < 5              THEN 'New Term Worker'
       END AS [Experience Level]
FROM Worker
WHERE DEPT_ID IS NOT NULL
ORDER BY JOINING_DATE DESC;
GO

-- [FINAL2 Q3] Bonus Performance Level by Recency (CASE + DATEDIFF + WHERE + ORDER BY)
-- For bonuses > 3000: <=7 yrs -> 'Excellent', =8 yrs -> 'Satisfactory', >8 yrs -> 'Poor'.
-- Note: Original used >= 8 in 3rd branch; since = 8 matches first, >= 8 acts as > 8.
-- Expected: 9 rows (the two 3000 bonuses drop out)
SELECT WORKER_REF_ID AS [Worker ID],
       CASE
           WHEN DATEDIFF(YEAR, BONUS_DATE, GETDATE()) <= 7 THEN 'Excellent'
           WHEN DATEDIFF(YEAR, BONUS_DATE, GETDATE()) = 8  THEN 'Satisfactory'
           ELSE 'Poor'
       END AS [Performance Level]
FROM Bonus
WHERE BONUS_AMOUNT > 3000
ORDER BY BONUS_DATE DESC;
GO

-- [FINAL2 Q4] Highest Salary in Each Department (INNER JOIN + GROUP BY + MAX)
-- Note: INNER JOIN gives 3 rows (drops IT). Use LEFT JOIN if empty depts must appear!
-- Expected: 3 rows -> Account 200000, Admin 500000, HR 300000
SELECT D.DEPT_NAME AS DepartmentName, MAX(W.SALARY) AS [Max Salary]
FROM Department AS D
INNER JOIN Worker AS W ON D.ID = W.DEPT_ID
GROUP BY D.DEPT_NAME;
GO

-- [FINAL2 Q5] Years Where Total Bonus Awarded Exceeded 7500 (GROUP BY YEAR + HAVING SUM)
-- Expected: 2 rows -> (2016, 20000), (2017, 19500)  [2018 = 6500 drops out]
SELECT YEAR(BONUS_DATE) AS [Year], SUM(BONUS_AMOUNT) AS TotalBonus
FROM Bonus
GROUP BY YEAR(BONUS_DATE)
HAVING SUM(BONUS_AMOUNT) > 7500;
GO

-- [FINAL2 Q6] Number of Designations Held by Each Worker (INNER JOIN + COUNT + GROUP BY)
-- Note: INNER JOIN returns 8 rows (Workers 1..8). Use LEFT JOIN to include Workers 9 & 10 with 0.
-- Expected: 8 rows (Worker 3 = 3, Worker 4 = 3, others = 1)
SELECT W.WORKER_ID, W.LAST_NAME, COUNT(T.DESIGNATION_ID) AS TitleCount
FROM Worker AS W
INNER JOIN Title AS T ON W.WORKER_ID = T.WORKER_REF_ID
GROUP BY W.WORKER_ID, W.LAST_NAME;
GO

-- [FINAL2 Q7] Workers Who Received More Than 1 Bonus (GROUP BY + HAVING COUNT > 1)
-- Expected: 3 rows -> Worker 1 (17500), Worker 2 (6500), Worker 3 (7500)
SELECT WORKER_REF_ID AS [Worker ID], SUM(BONUS_AMOUNT) AS TotalBonus
FROM Bonus
GROUP BY WORKER_REF_ID
HAVING COUNT(WORKER_REF_ID) > 1;
GO

-- [FINAL2 Q8] Workers Who Never Received Any Bonus (LEFT JOIN Anti-Join)
-- Expected: 4 rows -> Workers 7, 8, 9, 10
SELECT W.WORKER_ID, W.FIRST_NAME, W.LAST_NAME
FROM Worker AS W
LEFT JOIN Bonus AS B ON W.WORKER_ID = B.WORKER_REF_ID
WHERE B.WORKER_REF_ID IS NULL;
GO

-- [FINAL2 Q9] Salary Difference From Highest Paid Worker (Scalar Subquery in SELECT Math)
-- Expected: 10 rows (Workers 4 & 5 have difference = 0)
SELECT WORKER_ID, FIRST_NAME, LAST_NAME,
       ((SELECT MAX(SALARY) FROM Worker) - SALARY) AS SALARY_DIFFERENCE
FROM Worker;
GO

-- [FINAL2 Q10] Transaction: 2% Raise for Workers Earning Below Average Salary, Verify, Rollback
-- Expected: Workers 1, 2, 6, 7, 9, 10 get 2% raise before ROLLBACK
BEGIN TRANSACTION;

UPDATE Worker
SET SALARY = SALARY * 1.02
WHERE SALARY < (SELECT AVG(SALARY) FROM Worker);

SELECT WORKER_ID, SALARY FROM Worker;

ROLLBACK TRANSACTION;
GO


/* ============================================================================
   [PATTERN] COMMON LAB FINAL PATTERNS (WHAT ALWAYS SHOWS UP ACROSS ALL 20 Qs!)
   Read this 30-second blueprint before touching a single query in the exam!
   ============================================================================
   1. CASE WHEN + DATEDIFF / YEAR / BETWEEN (ALWAYS 1 to 3 questions near Q1-Q3!)
      - Paper 1 Q1: Bonus tiers in 2017.   Paper 2 Q1-Q3: Salary tiers, Experience yrs, Bonus recency.
      - Rule: Put strictest/smallest upper bound FIRST! Use ELSE for catch-all.
      - Template: [2.1], [2.3]

   2. DATE FUNCTIONS + NULL-SAFE STRINGS (Almost every paper uses these!)
      - YEAR(dt), MONTH(dt), CAST(dt AS date), DATEDIFF(YEAR, dt, GETDATE())
      - CONCAT(FIRST_NAME, ' ', LAST_NAME) is NULL-safe; + turns NULL if either side is NULL!
      - ISNULL(col, 'No designation') / COALESCE(...)
      - Template: [1.3], [1.4], [1.5]

   3. GROUP BY + HAVING (ALWAYS 2 to 4 questions!)
      - Count distinct items:       SELECT COUNT(DISTINCT col) FROM ...          (Paper 1 Q2)
      - Group sum/count threshold:  GROUP BY col HAVING SUM(...) > X             (Paper 1 Q3, Paper 2 Q5, Q7)
      - Exact count in a year:      WHERE YEAR(dt)=Y GROUP BY ... HAVING COUNT(*)=1 (Paper 1 Q9)
      - Max/Count per parent:       GROUP BY parent_col                          (Paper 2 Q4, Q6)
      - Template: [4.1], [4.2], [4.3]

   4. LEFT JOIN + ANTI-JOIN ("WHO NEVER / HAS NO / EVEN IF NONE") (ALWAYS 2 to 3 questions!)
      - Keep unmatched rows:        LEFT JOIN Child ON ... + ISNULL(col, 'None') (Paper 1 Q5, Q7)
      - Find unmatched rows:        LEFT JOIN Child ON ... WHERE Child.FK IS NULL (Paper 2 Q8, Paper 1 Q10)
      - Template: [3.2], [3.3], [3.4]

   5. CORRELATED SUBQUERY ("CURRENT / LATEST / ABOVE OWN DEPT") (Harder question!)
      - Latest row per worker:      WHERE T.AFFECTED_FROM = (SELECT MAX(T2.AFFECTED_FROM) FROM Title T2 WHERE T2.WORKER_REF_ID = W.WORKER_ID) (Paper 1 Q6)
      - Above own dept avg:         WHERE W.SALARY > (SELECT AVG(W2.SALARY) FROM Worker W2 WHERE W2.DEPT_ID = W.DEPT_ID) (HW2 Q13)
      - Template: [5.4], [5.5]

   6. DUPLICATES / SHARED VALUES ("SAME JOINING DATE / SAME SALARY")
      - WHERE CAST(JOINING_DATE AS date) IN (SELECT CAST(JOINING_DATE AS date) FROM Worker GROUP BY CAST(JOINING_DATE AS date) HAVING COUNT(*) > 1) (Paper 1 Q4)
      - Template: [3.6], [FINAL Q4], [HW2 Q11]

   7. SCALAR SUBQUERY & NTH HIGHEST ("2ND HIGHEST / DIFFERENCE FROM MAX")
      - Arithmetic in SELECT:       ((SELECT MAX(SALARY) FROM Worker) - SALARY)  (Paper 2 Q9)
      - 2nd highest (unique sums):  TOP 2 derived + TOP 1 ASC  OR  OFFSET 1 ROWS FETCH NEXT 1 ROWS ONLY (Paper 1 Q8)
      - 2nd highest (with ties!):   WHERE col = (SELECT MAX(col) FROM T WHERE col < (SELECT MAX(col) FROM T)) (HW2 Q16)
      - Template: [5.8], [5.12]

   8. QUESTION 10 IS ALWAYS AN UPDATE + VERIFY SELECT (USE TRANSACTION!)
      - Paper 1 Q10: 3% raise for Admin workers with no bonus + BEGIN TRAN / SELECT / ROLLBACK
      - Paper 2 Q10: 2% raise for workers below AVG(SALARY) + SELECT WORKER_ID, SALARY
      - Template: [6.2], [8.4], [8.6]
   ============================================================================ */


/* ============================================================================
   PART 0: SCHEMA DATA MAP, EXECUTION ORDER & EXAM TRAPS
   ============================================================================
   CRITICAL DATA FACTS IN Lab_Data_DDL.sql (10 Workers, 4 Depts, 4 Desigs, 11 Bonuses, 12 Titles):
     - Workers 9 (Farid Baig, 45000) and 10 (Farina Naaz, 55000):
         DEPT_ID IS NULL, NO Title rows, NO Bonus rows!
     - Department 4 ('IT'):
         Has 0 Workers! (Watch out: INNER JOIN drops IT; LEFT JOIN keeps IT with 0)
     - Workers 7, 8, 9, 10:
         Have 0 Bonus rows!
     - Workers 3 (Malik Zain) & 4 (Amin Sorathi):
         Have MULTIPLE Title rows (promotions over time). Latest AFFECTED_FROM = current title.
     - JOINING_DATE has 09:00:00.000 time; BONUS_DATE & AFFECTED_FROM have 00:00:00.000.
         Use CAST(col AS date) when comparing dates ignoring time or formatting output!
     - Salary ties exist:
         500000 (Workers 4 & 5), 300000 (Workers 3 & 8). Watch out for TOP 1 dropping ties!

   SQL LOGICAL EXECUTION ORDER (memorize to avoid syntax errors!):
     1. FROM + JOIN       (tables combined; ON filters join matches)
     2. WHERE             (filters individual rows; NO aggregates, NO SELECT aliases!)
     3. GROUP BY          (forms groups)
     4. HAVING            (filters groups; CAN use aggregates, CANNOT use SELECT aliases!)
     5. SELECT            (computes expressions, CASE, aggregates, aliases)
     6. DISTINCT          (removes duplicate output rows)
     7. ORDER BY          (sorts output; CAN use SELECT aliases!)
     8. TOP / OFFSET-FETCH

   TOP 7 EXAM TRAPS [TRAP]:
     1. NOT IN (subquery) returns 0 ROWS if subquery has ANY NULL!
        -> Fix: add WHERE col IS NOT NULL inside subquery, OR use NOT EXISTS!
     2. LEFT JOIN + condition on right table in WHERE turns it into an INNER JOIN!
        -> Fix: put right-table filter inside ON (e.g. LEFT JOIN Bonus B ON ... AND YEAR(B.BONUS_DATE) = 2017)
     3. LEFT JOIN + COUNT(*) counts unmatched NULL rows as 1!
        -> Fix: use COUNT(right.column), e.g. COUNT(W.WORKER_ID), NOT COUNT(*)!
     4. Integer division: 5 / 2 = 2 in SQL Server!
        -> Fix: multiply by 1.0 -> SUM(x) * 1.0 / COUNT(*)
     5. Correlated subquery without table alias on outer column compares column to itself!
        -> Fix: alias outer table (W) and inner table (W2) and write W2.DEPT_ID = W.DEPT_ID
     6. ORDER BY inside a subquery / view / derived table is illegal UNLESS TOP or OFFSET is used!
     7. CASE evaluates top-to-bottom and stops at the FIRST true WHEN! Put strictest condition first!
   ============================================================================ */


/* ============================================================================
   PART 1: [TEMPLATE] DQL BASICS, FILTERING, STRINGS, DATES, NULLS, PAGINATION
   (Covers Lab 5, Week 6-7)
   ============================================================================ */

-- [1.1] Basic SELECT with WHERE, AND/OR/NOT, BETWEEN, IN, Alias, DISTINCT
SELECT DISTINCT
       W.WORKER_ID                          AS [Worker ID],
       W.FIRST_NAME + ' ' + W.LAST_NAME     AS [Full Name],
       W.SALARY                             AS [Monthly Salary],
       CAST(W.JOINING_DATE AS date)         AS [Joining Date]
FROM Worker AS W
WHERE (W.DEPT_ID IN (1, 2, 3) OR W.DEPT_ID IS NULL)   /*CHANGE*/
  AND W.SALARY BETWEEN 50000 AND 300000               /*CHANGE*/
  AND W.LAST_NAME <> 'Kumar'                          /*CHANGE*/
ORDER BY W.SALARY DESC, [Full Name] ASC;
GO

-- [1.2] LIKE Wildcard Search Patterns
--   'A%'    = starts with A
--   '%n'    = ends with n
--   '%ar%'  = contains 'ar' anywhere
--   '_a%'   = 2nd character is 'a' (_ = exactly 1 char)
--   '[A-M]%' = starts with A through M
--   '[^A]%' = does NOT start with A
SELECT WORKER_ID, FIRST_NAME, LAST_NAME
FROM Worker
WHERE FIRST_NAME LIKE 'A%'        /*CHANGE*/
   OR LAST_NAME  LIKE '%ik'       /*CHANGE*/
   OR FIRST_NAME LIKE '_a%';      /*CHANGE*/
GO

-- [1.3] NULL Handling: IS NULL, IS NOT NULL, ISNULL, COALESCE
SELECT W.WORKER_ID,
       W.FIRST_NAME + ' ' + W.LAST_NAME         AS WorkerName,
       ISNULL(D.DEPT_NAME, 'No Department')     AS DepartmentName,  /*CHANGE*/
       COALESCE(CAST(W.DEPT_ID AS varchar(10)), 'Unassigned') AS DeptCode
FROM Worker AS W
LEFT JOIN Department AS D ON D.ID = W.DEPT_ID
WHERE W.DEPT_ID IS NULL;   -- swap to IS NOT NULL to get assigned workers /*CHANGE*/
GO

-- [1.4] String Functions (CONCAT is NULL-safe; + returns NULL if either side is NULL!)
SELECT WORKER_ID,
       CONCAT(FIRST_NAME, ' ', LAST_NAME)       AS FullName_NullSafe,
       FIRST_NAME + ' ' + LAST_NAME             AS FullName_Plus,
       UPPER(FIRST_NAME)                        AS UpperFirst,
       LOWER(LAST_NAME)                         AS LowerLast,
       LEN(FIRST_NAME)                          AS NameLength,
       LEFT(FIRST_NAME, 3)                      AS First3Chars,
       RIGHT(LAST_NAME, 3)                      AS Last3Chars,
       SUBSTRING(FIRST_NAME, 1, 2)              AS Sub2,
       LTRIM(RTRIM(FIRST_NAME))                 AS Trimmed
FROM Worker;
GO

-- [1.5] Date & Time Functions (T-SQL)
--   YEAR(dt), MONTH(dt), DAY(dt), DATEPART(qq/dw/dy/week, dt)
--   DATEDIFF(unit, start_dt, end_dt)   -- counts boundary crossings!
--   DATEADD(unit, amount, dt)          -- adds days/months/years
--   GETDATE()                          -- current server datetime
SELECT WORKER_ID,
       FIRST_NAME,
       JOINING_DATE,
       CAST(JOINING_DATE AS date)                       AS JoinDateOnly,
       YEAR(JOINING_DATE)                               AS JoinYear,
       MONTH(JOINING_DATE)                              AS JoinMonth,
       DAY(JOINING_DATE)                                AS JoinDay,
       DATEPART(QUARTER, JOINING_DATE)                  AS JoinQuarter,
       DATEDIFF(YEAR, JOINING_DATE, GETDATE())          AS YearsOfService,
       DATEDIFF(MONTH, JOINING_DATE, GETDATE())         AS MonthsOfService,
       DATEADD(YEAR, 5, CAST(JOINING_DATE AS date))     AS FiveYearAnniversary
FROM Worker
WHERE YEAR(JOINING_DATE) >= 2014                        /*CHANGE*/
  AND MONTH(JOINING_DATE) >= 6;                         /*CHANGE*/
GO

-- [1.6] TOP N, TOP N WITH TIES, and OFFSET-FETCH Pagination
-- Top 3 highest paid (drops ties!)
SELECT TOP 3 WORKER_ID, FIRST_NAME, SALARY
FROM Worker
ORDER BY SALARY DESC;

-- Top 3 highest paid INCLUDING TIES (keeps tied rows at cutoff!)
SELECT TOP 3 WITH TIES WORKER_ID, FIRST_NAME, SALARY
FROM Worker
ORDER BY SALARY DESC;

-- Skip first 2 rows, take next 3 rows (ranks 3..5)
SELECT WORKER_ID, FIRST_NAME, SALARY
FROM Worker
ORDER BY SALARY DESC
OFFSET 2 ROWS FETCH NEXT 3 ROWS ONLY;
GO


/* ============================================================================
   PART 2: [TEMPLATE] [CASE] CONDITIONAL LOGIC (IF-ELSE INSIDE QUERIES)
   (Covers Lab 8, Week 9, Past Final Q1)
   ============================================================================ */

-- [2.1] Multi-Branch Searched CASE (Strictest / Highest condition FIRST!)
SELECT W.WORKER_ID,
       W.FIRST_NAME + ' ' + W.LAST_NAME AS WorkerName,
       W.SALARY,
       CASE
           WHEN W.SALARY >= 400000                    THEN 'Executive Tier'  /*CHANGE*/
           WHEN W.SALARY >= 150000 AND W.SALARY < 400000 THEN 'Senior Tier'  /*CHANGE*/
           WHEN W.SALARY >= 75000                     THEN 'Mid Tier'        /*CHANGE*/
           ELSE 'Entry Tier'                                                 /*CHANGE*/
       END AS SalaryTier
FROM Worker AS W
ORDER BY W.SALARY DESC;
GO

-- [2.2] Simple CASE (exact equality mapping on one column)
SELECT W.WORKER_ID, W.FIRST_NAME,
       CASE W.DEPT_ID
           WHEN 1 THEN 'Finance/Account'   /*CHANGE*/
           WHEN 2 THEN 'Administration'    /*CHANGE*/
           WHEN 3 THEN 'Human Resources'   /*CHANGE*/
           WHEN 4 THEN 'Information Tech'  /*CHANGE*/
           ELSE 'Unassigned'
       END AS DeptLabel
FROM Worker AS W;
GO

-- [2.3] Conditional Aggregation (CASE inside SUM / COUNT — PIVOT-style report!)
--   Count & Sum bonuses split by year or threshold in ONE query!
SELECT W.WORKER_ID,
       W.FIRST_NAME + ' ' + W.LAST_NAME AS WorkerName,
       COUNT(B.BONUS_AMOUNT)                                                    AS TotalBonusCount,
       SUM(CASE WHEN YEAR(B.BONUS_DATE) = 2016 THEN 1 ELSE 0 END)              AS Count_2016,
       SUM(CASE WHEN YEAR(B.BONUS_DATE) = 2017 THEN 1 ELSE 0 END)              AS Count_2017,
       SUM(CASE WHEN YEAR(B.BONUS_DATE) = 2018 THEN 1 ELSE 0 END)              AS Count_2018,
       SUM(CASE WHEN YEAR(B.BONUS_DATE) = 2017 THEN B.BONUS_AMOUNT ELSE 0 END) AS Sum_2017,
       ISNULL(SUM(B.BONUS_AMOUNT), 0)                                          AS TotalBonusAllYears
FROM Worker AS W
LEFT JOIN Bonus AS B ON B.WORKER_REF_ID = W.WORKER_ID
GROUP BY W.WORKER_ID, W.FIRST_NAME, W.LAST_NAME
ORDER BY W.WORKER_ID;
GO

-- [2.4] CASE with Correlated Subquery (compare against own dept avg or global avg)
SELECT W.WORKER_ID,
       W.FIRST_NAME,
       D.DEPT_NAME,
       W.SALARY,
       CASE
           WHEN W.DEPT_ID IS NULL THEN 'No Department'
           WHEN W.SALARY > (SELECT AVG(W2.SALARY) FROM Worker W2 WHERE W2.DEPT_ID = W.DEPT_ID)
                THEN 'Above Dept Average'
           WHEN W.SALARY = (SELECT AVG(W2.SALARY) FROM Worker W2 WHERE W2.DEPT_ID = W.DEPT_ID)
                THEN 'At Dept Average'
           ELSE 'Below Dept Average'
       END AS PayStatus
FROM Worker AS W
LEFT JOIN Department AS D ON D.ID = W.DEPT_ID;
GO

-- [2.5] CASE inside GROUP BY (group by computed bucket)
SELECT CASE
           WHEN SALARY >= 300000 THEN 'High (>=300k)'
           WHEN SALARY >= 100000 THEN 'Mid (100k-299k)'
           ELSE 'Low (<100k)'
       END AS Bracket,
       COUNT(*)    AS NumWorkers,
       AVG(SALARY) AS AvgSalary
FROM Worker
GROUP BY CASE
             WHEN SALARY >= 300000 THEN 'High (>=300k)'
             WHEN SALARY >= 100000 THEN 'Mid (100k-299k)'
             ELSE 'Low (<100k)'
         END;
GO

-- [2.6] CASE inside ORDER BY (custom sort priority, e.g., HR first, NULLs last)
SELECT W.WORKER_ID, W.FIRST_NAME, D.DEPT_NAME, W.SALARY
FROM Worker AS W
LEFT JOIN Department AS D ON D.ID = W.DEPT_ID
ORDER BY
    CASE
        WHEN D.DEPT_NAME = 'HR' THEN 1
        WHEN D.DEPT_NAME IS NULL THEN 3
        ELSE 2
    END ASC,
    W.SALARY DESC;
GO


/* ============================================================================
   PART 3: [TEMPLATE] [JOIN] ALL JOIN TYPES, ANTI-JOINS & SELF-JOINS
   (Covers Lab 6, Lab 7, HW2, Past Final)
   ============================================================================ */

-- [3.1] Full Multi-Table INNER JOIN (only workers WITH dept AND title)
SELECT W.WORKER_ID,
       W.FIRST_NAME + ' ' + W.LAST_NAME AS WorkerName,
       D.DEPT_NAME,
       Des.TITLE,
       CAST(T.AFFECTED_FROM AS date)    AS AffectedFrom
FROM Worker AS W
INNER JOIN Department  AS D   ON W.DEPT_ID        = D.ID
INNER JOIN Title       AS T   ON T.WORKER_REF_ID  = W.WORKER_ID
INNER JOIN Designation AS Des ON T.DESIGNATION_ID = Des.ID
ORDER BY W.WORKER_ID, T.AFFECTED_FROM;
GO

-- [3.2] Multi-Table LEFT JOIN (keeps workers 9 & 10 even without dept/title)
SELECT W.WORKER_ID,
       W.FIRST_NAME + ' ' + W.LAST_NAME         AS WorkerName,
       ISNULL(D.DEPT_NAME, 'No Department')     AS DeptName,
       ISNULL(Des.TITLE,   'No Designation')    AS DesignationTitle
FROM Worker AS W
LEFT JOIN Department  AS D   ON W.DEPT_ID        = D.ID
LEFT JOIN Title       AS T   ON T.WORKER_REF_ID  = W.WORKER_ID
LEFT JOIN Designation AS Des ON T.DESIGNATION_ID = Des.ID
ORDER BY W.WORKER_ID;
GO

-- [3.3] [TRAP] LEFT JOIN Filter in ON vs WHERE!
--   Goal: Show ALL workers and their 2017 bonuses (workers without 2017 bonus STILL appear as NULL/0).
--   WRONG: putting YEAR(B.BONUS_DATE) = 2017 in WHERE deletes workers with no 2017 bonus!
--   RIGHT: put it in the ON clause!
SELECT W.WORKER_ID,
       W.FIRST_NAME,
       ISNULL(SUM(B.BONUS_AMOUNT), 0) AS BonusIn2017
FROM Worker AS W
LEFT JOIN Bonus AS B
       ON B.WORKER_REF_ID = W.WORKER_ID
      AND YEAR(B.BONUS_DATE) = 2017     /*CHANGE: filter right table inside ON!*/
GROUP BY W.WORKER_ID, W.FIRST_NAME
ORDER BY W.WORKER_ID;
GO

-- [3.4] Anti-Join Pattern: LEFT JOIN ... WHERE Right.Key IS NULL
--   Find workers who NEVER received a bonus (or departments with NO workers)
SELECT W.WORKER_ID, W.FIRST_NAME, W.LAST_NAME
FROM Worker AS W
LEFT JOIN Bonus AS B ON B.WORKER_REF_ID = W.WORKER_ID
WHERE B.WORKER_REF_ID IS NULL;

SELECT D.ID, D.DEPT_NAME AS EmptyDepartments
FROM Department AS D
LEFT JOIN Worker AS W ON W.DEPT_ID = D.ID
WHERE W.WORKER_ID IS NULL;
GO

-- [3.5] RIGHT JOIN, FULL OUTER JOIN, CROSS JOIN
--   FULL OUTER JOIN: all workers and all departments, even unmatched on either side
SELECT W.WORKER_ID, W.FIRST_NAME, D.DEPT_NAME
FROM Worker AS W
FULL OUTER JOIN Department AS D ON W.DEPT_ID = D.ID;

--   CROSS JOIN: every Worker x Designation combination (10 x 4 = 40 rows)
SELECT W.FIRST_NAME, Des.TITLE
FROM Worker AS W
CROSS JOIN Designation AS Des
ORDER BY W.WORKER_ID, Des.ID;
GO

-- [3.6] Self-Join Patterns
--   (a) Unique pairs of workers in the SAME department (W1.WORKER_ID < W2.WORKER_ID avoids duplicates & self-pairs)
SELECT W1.FIRST_NAME + ' ' + W1.LAST_NAME AS Worker1,
       W2.FIRST_NAME + ' ' + W2.LAST_NAME AS Worker2,
       W1.DEPT_ID
FROM Worker AS W1
INNER JOIN Worker AS W2
        ON W1.DEPT_ID = W2.DEPT_ID
       AND W1.WORKER_ID < W2.WORKER_ID;

--   (b) Workers who earn the SAME salary as another worker (using DISTINCT + <>)
SELECT DISTINCT W1.WORKER_ID, W1.FIRST_NAME, W1.SALARY
FROM Worker AS W1
INNER JOIN Worker AS W2
        ON W1.SALARY = W2.SALARY
       AND W1.WORKER_ID <> W2.WORKER_ID
ORDER BY W1.SALARY DESC;
GO

-- [3.7] UNION ALL + Derived Table Multi-Source Count (Lab 7 Q14 pattern)
--   Counts rows from two unrelated tables grouped by a shared key (e.g., Year across Joining vs Bonus)
SELECT X.Yr,
       SUM(X.JoinedCount) AS WorkersJoined,
       SUM(X.BonusCount)  AS BonusesGiven
FROM (
    SELECT YEAR(JOINING_DATE) AS Yr, 1 AS JoinedCount, 0 AS BonusCount FROM Worker
    UNION ALL
    SELECT YEAR(BONUS_DATE)   AS Yr, 0 AS JoinedCount, 1 AS BonusCount FROM Bonus
) AS X
GROUP BY X.Yr
ORDER BY X.Yr;
GO


/* ============================================================================
   PART 4: [TEMPLATE] [GROUP BY] AGGREGATES & HAVING
   (Covers Lab 6, Lab 7, HW2, Past Final)
   ============================================================================ */

-- [4.1] Per-Department Summary Keeping Empty Departments ('IT' shows 0 workers!)
--   NOTE: COUNT(W.WORKER_ID) returns 0 for IT; COUNT(*) would wrongly return 1!
SELECT D.DEPT_NAME,
       COUNT(W.WORKER_ID)        AS NoOfWorkers,
       ISNULL(SUM(W.SALARY), 0)  AS TotalSalary,
       ISNULL(AVG(W.SALARY), 0)  AS AvgSalary,
       MAX(W.SALARY)             AS MaxSalary,
       MIN(W.SALARY)             AS MinSalary
FROM Department AS D
LEFT JOIN Worker AS W ON W.DEPT_ID = D.ID
GROUP BY D.ID, D.DEPT_NAME
ORDER BY NoOfWorkers DESC;
GO

-- [4.2] Multi-Column GROUP BY with WHERE (pre-group) and HAVING (post-group)
--   Workers who received more than 1 bonus in any single year (since 2016)
SELECT W.WORKER_ID,
       W.FIRST_NAME,
       YEAR(B.BONUS_DATE)  AS BonusYear,
       COUNT(*)            AS BonusCount,
       SUM(B.BONUS_AMOUNT) AS YearTotalBonus
FROM Worker AS W
INNER JOIN Bonus AS B ON B.WORKER_REF_ID = W.WORKER_ID
WHERE YEAR(B.BONUS_DATE) >= 2016    /*CHANGE: row-level filter before grouping*/
GROUP BY W.WORKER_ID, W.FIRST_NAME, YEAR(B.BONUS_DATE)
HAVING COUNT(*) > 1                 /*CHANGE: group-level filter after grouping*/
ORDER BY BonusYear ASC, BonusCount DESC;
GO

-- [4.3] COUNT(DISTINCT ...) inside SELECT and HAVING
--   Departments where at least 2 DISTINCT workers received bonuses
SELECT D.DEPT_NAME,
       COUNT(DISTINCT B.WORKER_REF_ID) AS DistinctBonusWorkers,
       COUNT(B.BONUS_AMOUNT)           AS TotalBonusPayments
FROM Department AS D
INNER JOIN Worker AS W ON W.DEPT_ID = D.ID
INNER JOIN Bonus  AS B ON B.WORKER_REF_ID = W.WORKER_ID
GROUP BY D.ID, D.DEPT_NAME
HAVING COUNT(DISTINCT B.WORKER_REF_ID) >= 2;  /*CHANGE*/
GO


/* ============================================================================
   PART 5: [TEMPLATE] [SUBQUERY] ALL SUBQUERY FORMS, CTEs, Nth HIGHEST, DIVISION
   (Covers Lab 8, Quiz 4, Week 9, Past Final)
   ============================================================================ */

-- [5.1] Scalar Subquery in WHERE (=, >, <, >=, <=)
--   Workers earning strictly above overall company average
SELECT WORKER_ID, FIRST_NAME, LAST_NAME, SALARY
FROM Worker
WHERE SALARY > (SELECT AVG(SALARY) FROM Worker);   /*CHANGE*/
GO

-- [5.2] Multi-Row Subquery: IN & Null-Safe NOT IN
--   Workers who belong to HR or Admin using IN (subqueries only, no join)
SELECT WORKER_ID, FIRST_NAME, LAST_NAME
FROM Worker
WHERE DEPT_ID IN (SELECT ID FROM Department WHERE DEPT_NAME IN ('HR', 'Admin'));  /*CHANGE*/

--   [TRAP] ALWAYS add "IS NOT NULL" inside NOT IN subqueries!
--   Workers whose DEPT_ID is NOT the HR/Admin IDs? Wait: NULL DEPT_ID fails IN/NOT IN!
--   Workers who NEVER got a bonus using NOT IN (WORKER_REF_ID IS NOT NULL safety!)
SELECT WORKER_ID, FIRST_NAME, LAST_NAME
FROM Worker
WHERE WORKER_ID NOT IN (SELECT WORKER_REF_ID FROM Bonus WHERE WORKER_REF_ID IS NOT NULL);
GO

-- [5.3] ANY / ALL Multi-Row Comparisons
--   > ALL (list) = greater than MAX(list)
--   > ANY (list) = greater than MIN(list)
--   < ALL (list) = smaller than MIN(list)
--   < ANY (list) = smaller than MAX(list)
--   Workers earning MORE than EVERY worker in HR:
SELECT WORKER_ID, FIRST_NAME, SALARY
FROM Worker
WHERE SALARY > ALL (
    SELECT SALARY FROM Worker
    WHERE DEPT_ID = (SELECT ID FROM Department WHERE DEPT_NAME = 'HR')  /*CHANGE*/
);
GO

-- [5.4] Correlated Subquery: Compare Row Against Its Own Group
--   Workers earning more than the average salary of THEIR OWN department
SELECT W.WORKER_ID, W.FIRST_NAME, W.LAST_NAME, W.DEPT_ID, W.SALARY
FROM Worker AS W
WHERE W.SALARY > (
    SELECT AVG(W2.SALARY)
    FROM Worker AS W2
    WHERE W2.DEPT_ID = W.DEPT_ID
);
GO

-- [5.5] Correlated Subquery: LATEST / FIRST Record Per Entity ("Current Designation")
--   Gets each worker's most recent Title (ignoring future titles <= GETDATE())
SELECT W.WORKER_ID,
       W.FIRST_NAME + ' ' + W.LAST_NAME AS WorkerName,
       Des.TITLE                        AS CurrentTitle,
       T.AFFECTED_FROM
FROM Worker AS W
INNER JOIN Title       AS T   ON T.WORKER_REF_ID  = W.WORKER_ID
INNER JOIN Designation AS Des ON T.DESIGNATION_ID = Des.ID
WHERE T.AFFECTED_FROM = (
    SELECT MAX(T2.AFFECTED_FROM)
    FROM Title AS T2
    WHERE T2.WORKER_REF_ID = W.WORKER_ID
      AND T2.AFFECTED_FROM <= GETDATE()
)
ORDER BY W.WORKER_ID;
GO

-- [5.6] EXISTS and NOT EXISTS (Best & Safest for "has at least one" / "never")
--   Departments that have at least one worker earning >= 300000
SELECT D.ID, D.DEPT_NAME
FROM Department AS D
WHERE EXISTS (
    SELECT 1 FROM Worker AS W
    WHERE W.DEPT_ID = D.ID AND W.SALARY >= 300000   /*CHANGE*/
);

--   Workers who have NEVER received any bonus (NULL-safe!)
SELECT W.WORKER_ID, W.FIRST_NAME, W.LAST_NAME
FROM Worker AS W
WHERE NOT EXISTS (
    SELECT 1 FROM Bonus AS B
    WHERE B.WORKER_REF_ID = W.WORKER_ID
);
GO

-- [5.7] [DIVISION] Relational Division ("FOR ALL / EVERY") via Double NOT EXISTS
--   Template: Find X such that there does NOT exist any Y that X does NOT have!
--   Example: Find workers who received a bonus in EVERY year that bonuses were awarded (2016, 2017, 2018)
SELECT W.WORKER_ID, W.FIRST_NAME, W.LAST_NAME
FROM Worker AS W
WHERE NOT EXISTS (
    SELECT DISTINCT YEAR(B_ALL.BONUS_DATE) AS BonusYr
    FROM Bonus AS B_ALL
    WHERE NOT EXISTS (
        SELECT 1
        FROM Bonus AS B_W
        WHERE B_W.WORKER_REF_ID = W.WORKER_ID
          AND YEAR(B_W.BONUS_DATE) = YEAR(B_ALL.BONUS_DATE)
    )
);
-- (Result on Lab_Data_DDL: Worker 1 Ahmed Bhagga — got bonuses in 2016, 2017, AND 2018!)
GO

-- [5.8] Correlated Scalar Subqueries & Arithmetic in SELECT List
--   Shows every worker with bonus count, total bonus, title count, AND gap from max salary!
SELECT W.WORKER_ID,
       W.FIRST_NAME,
       W.SALARY,
       ((SELECT MAX(SALARY) FROM Worker) - W.SALARY)                                        AS GapFromMaxSalary,
       (SELECT COUNT(*) FROM Bonus B WHERE B.WORKER_REF_ID = W.WORKER_ID)                   AS BonusCount,
       ISNULL((SELECT SUM(B.BONUS_AMOUNT) FROM Bonus B WHERE B.WORKER_REF_ID = W.WORKER_ID), 0) AS TotalBonus,
       (SELECT COUNT(*) FROM Title T WHERE T.WORKER_REF_ID = W.WORKER_ID)                   AS TitleHistoryCount
FROM Worker AS W
ORDER BY W.WORKER_ID;
GO

-- [5.9] Scalar Subquery in HAVING
--   Departments whose average salary is above the overall company average salary
SELECT D.DEPT_NAME, AVG(W.SALARY) AS DeptAvgSalary
FROM Department AS D
INNER JOIN Worker AS W ON W.DEPT_ID = D.ID
GROUP BY D.ID, D.DEPT_NAME
HAVING AVG(W.SALARY) > (SELECT AVG(SALARY) FROM Worker);
GO

-- [5.10] Derived Table in FROM (Aggregate of an Aggregate / Filter on Computed Alias)
--   Average total-bonus across workers who received at least one bonus
SELECT AVG(T.TotalBonus * 1.0) AS AvgTotalBonusPerRecipient,
       MAX(T.TotalBonus)       AS MaxTotalBonus
FROM (
    SELECT WORKER_REF_ID, SUM(BONUS_AMOUNT) AS TotalBonus
    FROM Bonus
    GROUP BY WORKER_REF_ID
) AS T;  -- alias AS T is MANDATORY in SQL Server!
GO

-- [5.11] [CTE] WITH Clause (Single & Chained Multiple CTEs — cleanest for complex problems!)
WITH WorkerTotals AS (
    SELECT WORKER_REF_ID,
           SUM(BONUS_AMOUNT) AS TotalBonus,
           COUNT(*)          AS BonusCount
    FROM Bonus
    GROUP BY WORKER_REF_ID
),
DeptSummary AS (
    SELECT D.ID AS DEPT_ID,
           D.DEPT_NAME,
           AVG(W.SALARY) AS AvgDeptSalary
    FROM Department AS D
    INNER JOIN Worker AS W ON W.DEPT_ID = D.ID
    GROUP BY D.ID, D.DEPT_NAME
)
SELECT W.WORKER_ID,
       W.FIRST_NAME + ' ' + W.LAST_NAME AS WorkerName,
       ISNULL(DS.DEPT_NAME, 'No Dept')  AS DeptName,
       W.SALARY,
       ISNULL(WT.TotalBonus, 0)         AS TotalBonus,
       ISNULL(WT.BonusCount, 0)         AS BonusCount
FROM Worker AS W
LEFT JOIN DeptSummary  AS DS ON DS.DEPT_ID = W.DEPT_ID
LEFT JOIN WorkerTotals AS WT ON WT.WORKER_REF_ID = W.WORKER_ID
ORDER BY TotalBonus DESC, W.SALARY DESC;
GO

-- [5.12] [NTH] Nth Highest / Lowest Value (4 Templates — Know When Ties Matter!)
--   Set N = 2 for 2nd highest (replace N-1 = 1, or TOP 2 / OFFSET 1)
--   (A) Tie-Safe Correlated Nth Highest (handles ties cleanly! N=2 -> COUNT(DISTINCT) = 1):
SELECT W.WORKER_ID, W.FIRST_NAME, W.LAST_NAME, W.SALARY
FROM Worker AS W
WHERE (SELECT COUNT(DISTINCT W2.SALARY) FROM Worker AS W2 WHERE W2.SALARY > W.SALARY) = 1;  /*CHANGE: N-1*/

--   (B) Tie-Safe 2nd Highest using nested MAX:
SELECT WORKER_ID, FIRST_NAME, LAST_NAME, SALARY
FROM Worker
WHERE SALARY = (SELECT MAX(SALARY) FROM Worker WHERE SALARY < (SELECT MAX(SALARY) FROM Worker));

--   (C) Tie-Safe Nth Highest using DISTINCT + TOP N (works for any N!):
SELECT WORKER_ID, FIRST_NAME, LAST_NAME, SALARY
FROM Worker
WHERE SALARY = (
    SELECT MIN(SALARY) FROM (SELECT DISTINCT TOP 2 SALARY FROM Worker ORDER BY SALARY DESC) AS T  /*CHANGE: N*/
);

--   (D) OFFSET-FETCH (best when ordering unique aggregates, e.g. 2nd highest total bonus):
SELECT WORKER_REF_ID, SUM(BONUS_AMOUNT) AS TotalBonus
FROM Bonus
GROUP BY WORKER_REF_ID
ORDER BY TotalBonus DESC
OFFSET 1 ROWS FETCH NEXT 1 ROWS ONLY;  /*CHANGE: OFFSET N-1 ROWS*/
GO

-- [5.13] Set Operators: UNION, UNION ALL, INTERSECT, EXCEPT
--   Workers who received a bonus in 2017 EXCEPT those who also received one in 2018
SELECT WORKER_REF_ID FROM Bonus WHERE YEAR(BONUS_DATE) = 2017
EXCEPT
SELECT WORKER_REF_ID FROM Bonus WHERE YEAR(BONUS_DATE) = 2018;

--   Workers who received a bonus in BOTH 2016 AND 2017
SELECT WORKER_REF_ID FROM Bonus WHERE YEAR(BONUS_DATE) = 2016
INTERSECT
SELECT WORKER_REF_ID FROM Bonus WHERE YEAR(BONUS_DATE) = 2017;
GO


/* ============================================================================
   PART 6: [TEMPLATE] [DML] INSERT, UPDATE, DELETE & TRANSACTIONS
   (Covers Lab 9, Week 8, Past Final Q10)
   ALL EXAMPLES WRAPPED IN BEGIN TRANSACTION ... ROLLBACK!
   ============================================================================ */

BEGIN TRANSACTION;

-- [6.1] INSERT single row, scalar subquery FK lookup, and INSERT INTO ... SELECT
INSERT INTO Department (DEPT_NAME) VALUES ('Research');

INSERT INTO Worker (FIRST_NAME, LAST_NAME, SALARY, JOINING_DATE, DEPT_ID)
VALUES ('Zara', 'Khan', 120000, GETDATE(), (SELECT ID FROM Department WHERE DEPT_NAME = 'Research'));

--   Check newly generated IDENTITY key:
SELECT SCOPE_IDENTITY() AS NewWorkerID;

--   INSERT INTO ... SELECT (copy rows or award bonus to everyone in a dept):
INSERT INTO Bonus (WORKER_REF_ID, BONUS_AMOUNT, BONUS_DATE)
SELECT WORKER_ID, 2500, GETDATE()
FROM Worker
WHERE DEPT_ID = (SELECT ID FROM Department WHERE DEPT_NAME = 'HR');

--   Explicit IDENTITY insert (ONLY if question tells you to force an ID!):
--   SET IDENTITY_INSERT Department ON;
--   INSERT INTO Department (ID, DEPT_NAME) VALUES (99, 'TempDept');
--   SET IDENTITY_INSERT Department OFF;

-- [6.2] UPDATE with Subquery, UPDATE with JOIN (FROM), and UPDATE with CASE
--   (a) UPDATE with WHERE IN (subquery)
UPDATE Worker
SET SALARY = SALARY * 1.10
WHERE DEPT_ID IN (SELECT ID FROM Department WHERE DEPT_NAME = 'Account');

--   (b) UPDATE using T-SQL FROM ... INNER JOIN
UPDATE W
SET W.SALARY = W.SALARY + 5000
FROM Worker AS W
INNER JOIN Department AS D ON D.ID = W.DEPT_ID
WHERE D.DEPT_NAME = 'HR';

--   (c) UPDATE with CASE WHEN (different raise % per condition in ONE query!)
UPDATE Worker
SET SALARY = CASE
                 WHEN SALARY < 100000 THEN SALARY * 1.15
                 WHEN SALARY <= 300000 THEN SALARY * 1.08
                 ELSE SALARY * 1.03
             END
WHERE DEPT_ID IS NOT NULL;

-- [6.3] DELETE with Subquery & Child-First Order
--   Note: Bonus & Title have ON DELETE CASCADE on WORKER_REF_ID in Lab_Data_DDL,
--   but if a schema does NOT have CASCADE, always delete child rows BEFORE parent rows!
DELETE FROM Bonus
WHERE WORKER_REF_ID IN (SELECT WORKER_ID FROM Worker WHERE DEPT_ID IS NULL);

DELETE FROM Title
WHERE WORKER_REF_ID IN (SELECT WORKER_ID FROM Worker WHERE DEPT_ID IS NULL);

DELETE FROM Worker
WHERE DEPT_ID IS NULL;

--   Verify changes before rolling back:
SELECT WORKER_ID, FIRST_NAME, SALARY, DEPT_ID FROM Worker;

ROLLBACK TRANSACTION;  -- Undoes everything above safely! (Use COMMIT TRANSACTION to save)
GO


/* ============================================================================
   PART 7: [TEMPLATE] [DDL] CREATE TABLE, ALTER TABLE, CONSTRAINTS, DROP, TRUNCATE
   (Covers Week 7, Lab 9)
   ============================================================================ */

-- [7.1] CREATE TABLE with all constraints (wrapped in transaction or temp demo)
BEGIN TRANSACTION;

CREATE TABLE Project (
    ProjectID    INT IDENTITY(1,1) PRIMARY KEY,
    ProjectName  VARCHAR(100) NOT NULL UNIQUE,
    Budget       DECIMAL(12,2) NOT NULL CHECK (Budget >= 0),
    Status       VARCHAR(20) NOT NULL DEFAULT 'Active' CHECK (Status IN ('Active', 'Completed', 'On Hold')),
    DeptID       INT NULL,
    LeadWorkerID INT NULL,
    CONSTRAINT FK_Project_Dept   FOREIGN KEY (DeptID)       REFERENCES Department(ID) ON DELETE SET NULL,
    CONSTRAINT FK_Project_Worker FOREIGN KEY (LeadWorkerID) REFERENCES Worker(WORKER_ID) ON DELETE CASCADE
);

--   Composite Primary Key Junction Table (M:N relationship)
CREATE TABLE WorkerProject (
    WorkerID   INT NOT NULL,
    ProjectID  INT NOT NULL,
    RoleName   VARCHAR(50) DEFAULT 'Member',
    AssignedAt DATE DEFAULT CAST(GETDATE() AS date),
    CONSTRAINT PK_WorkerProject PRIMARY KEY (WorkerID, ProjectID),
    CONSTRAINT FK_WP_Worker  FOREIGN KEY (WorkerID)  REFERENCES Worker(WORKER_ID) ON DELETE CASCADE,
    CONSTRAINT FK_WP_Project FOREIGN KEY (ProjectID) REFERENCES Project(ProjectID) ON DELETE CASCADE
);

-- [7.2] ALTER TABLE (ADD column, ALTER COLUMN, DROP COLUMN, ADD CONSTRAINT)
ALTER TABLE Project ADD StartDate DATE NULL;
ALTER TABLE Project ALTER COLUMN Status VARCHAR(30) NOT NULL;
ALTER TABLE Project ADD CONSTRAINT CK_Project_BudgetCap CHECK (Budget <= 10000000);
ALTER TABLE Project DROP COLUMN StartDate;

-- [7.3] TRUNCATE vs DELETE vs DROP
--   DELETE FROM tbl WHERE ...  -> logged row-by-row, can use WHERE, can ROLLBACK, keeps IDENTITY counter
--   TRUNCATE TABLE tbl         -> fast remove ALL rows (no WHERE), resets IDENTITY, fails if referenced by FK
--   DROP TABLE tbl             -> removes data AND table structure (works on ALL SQL Server versions!)
DROP TABLE WorkerProject;
DROP TABLE Project;

ROLLBACK TRANSACTION;
GO


/* ============================================================================
   PART 8A: [PROC] STORED PROCEDURES — ALL TEMPLATES & LAB 11 PATTERNS (T-SQL)
   (Covers Lab 11 + Every Stored Procedure Pattern: SELECT, INSERT, UPDATE,
    DELETE with IF/ELSE guards, COPY/CLONE, OUTPUT params, WHILE, TRY/CATCH)
   COMPATIBLE WITH ALL SQL SERVER VERSIONS (2008 / 2012 / 2014 / 2016+):
     - Uses CREATE PROCEDURE (to update an existing proc, change CREATE to ALTER,
       or run: IF OBJECT_ID('sp_Name', 'P') IS NOT NULL DROP PROCEDURE sp_Name;)
   ============================================================================ */

-- [8.1] [PROC] Basic SELECT Stored Procedure with Input Parameters + EXEC Forms
--   Pattern: Fetch rows filtered by 1 or 2 parameters (like Lab 11 sample: au_info)
CREATE PROCEDURE sp_GetWorkersByDeptAndMinSalary
    @DeptName  VARCHAR(50),
    @MinSalary INT = 0          -- optional default value if caller omits it
AS
BEGIN
    SET NOCOUNT ON;

    SELECT W.WORKER_ID,
           CONCAT(W.FIRST_NAME, ' ', W.LAST_NAME) AS WorkerName,
           D.DEPT_NAME,
           W.SALARY,
           CAST(W.JOINING_DATE AS date)           AS JoiningDate
    FROM Worker AS W
    INNER JOIN Department AS D ON D.ID = W.DEPT_ID
    WHERE D.DEPT_NAME = @DeptName
      AND W.SALARY   >= @MinSalary
    ORDER BY W.SALARY DESC;
END
GO
-- Three ways to call a Stored Procedure:
EXEC sp_GetWorkersByDeptAndMinSalary 'Admin', 100000;
EXECUTE sp_GetWorkersByDeptAndMinSalary @DeptName = 'HR', @MinSalary = 50000;
EXEC sp_GetWorkersByDeptAndMinSalary @MinSalary = 200000, @DeptName = 'Admin';
GO

-- [8.2] [PROC] [IF-ELSE] INSERT Stored Procedure with Validation Guards
--   Pattern: Check FK exists & no duplicate before inserting!
CREATE PROCEDURE sp_AddWorkerSafe
    @FirstName VARCHAR(50),
    @LastName  VARCHAR(25),
    @Salary    INT,
    @DeptName  VARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @DeptID INT = (SELECT ID FROM Department WHERE DEPT_NAME = @DeptName);

    IF @DeptID IS NULL
    BEGIN
        PRINT 'Error: Department does not exist.';
        RETURN;
    END
    ELSE IF @Salary <= 0
    BEGIN
        PRINT 'Error: Salary must be positive.';
        RETURN;
    END
    ELSE IF EXISTS (SELECT 1 FROM Worker WHERE FIRST_NAME = @FirstName AND LAST_NAME = @LastName)
    BEGIN
        PRINT 'Error: Worker with that full name already exists.';
        RETURN;
    END
    ELSE
    BEGIN
        INSERT INTO Worker (FIRST_NAME, LAST_NAME, SALARY, JOINING_DATE, DEPT_ID)
        VALUES (@FirstName, @LastName, @Salary, GETDATE(), @DeptID);

        PRINT 'Worker added. New ID = ' + CAST(SCOPE_IDENTITY() AS VARCHAR(10));
    END
END
GO
BEGIN TRANSACTION;
EXEC sp_AddWorkerSafe 'Ali', 'Raza', 120000, 'IT';
SELECT * FROM Worker WHERE FIRST_NAME = 'Ali';
ROLLBACK TRANSACTION;
GO

-- [8.3] [PROC] [IF-ELSE] UPDATE Stored Procedure (Modeled on Lab 11 Q3: OfferDiscount)
--   Pattern: Apply % raise to a department AND update/add bonus based on conditions
CREATE PROCEDURE sp_DeptRaiseAndBonus
    @DeptName     VARCHAR(50),
    @RaisePercent FLOAT,
    @BonusAmount  INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @DeptID INT = (SELECT ID FROM Department WHERE DEPT_NAME = @DeptName);

    IF @DeptID IS NULL
    BEGIN
        PRINT 'Department not found.';
        RETURN;
    END

    IF @RaisePercent <= 0
        PRINT 'Raise percentage must be > 0.';
    ELSE
    BEGIN
        -- Raise salaries in that department
        UPDATE Worker
        SET SALARY = CAST(SALARY * (1 + @RaisePercent / 100.0) AS INT)
        WHERE DEPT_ID = @DeptID;

        -- Also award bonus to workers in that department who never got one
        INSERT INTO Bonus (WORKER_REF_ID, BONUS_AMOUNT, BONUS_DATE)
        SELECT W.WORKER_ID, @BonusAmount, GETDATE()
        FROM Worker AS W
        LEFT JOIN Bonus AS B ON B.WORKER_REF_ID = W.WORKER_ID
        WHERE W.DEPT_ID = @DeptID
          AND B.WORKER_REF_ID IS NULL;
    END
END
GO
BEGIN TRANSACTION;
EXEC sp_DeptRaiseAndBonus 'Admin', 10, 2500;
SELECT WORKER_ID, FIRST_NAME, SALARY FROM Worker WHERE DEPT_ID = 2;
SELECT * FROM Bonus WHERE YEAR(BONUS_DATE) = YEAR(GETDATE());
ROLLBACK TRANSACTION;
GO

-- [8.4] [PROC] [IF-ELSE] DELETE Stored Procedure (Modeled on Lab 11 Q4: DeleteEmployee)
--   Pattern: Multi-branch IF / ELSE IF / ELSE checking rules before deleting!
CREATE PROCEDURE sp_DeleteWorkerSafe
    @WorkerID INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @CurrentTitle VARCHAR(50);

    IF NOT EXISTS (SELECT 1 FROM Worker WHERE WORKER_ID = @WorkerID)
    BEGIN
        PRINT 'Worker does not exist.';
        RETURN;
    END

    SELECT @CurrentTitle = Des.TITLE
    FROM Title AS T
    INNER JOIN Designation AS Des ON Des.ID = T.DESIGNATION_ID
    WHERE T.WORKER_REF_ID = @WorkerID
      AND T.AFFECTED_FROM = (SELECT MAX(T2.AFFECTED_FROM) FROM Title T2 WHERE T2.WORKER_REF_ID = @WorkerID);

    IF @CurrentTitle = 'Manager'
        PRINT 'Managers cannot be deleted directly.';
    ELSE IF EXISTS (SELECT 1 FROM Bonus WHERE WORKER_REF_ID = @WorkerID)
        PRINT 'Worker has bonus history, cannot be deleted.';
    ELSE
    BEGIN
        DELETE FROM Title  WHERE WORKER_REF_ID = @WorkerID;
        DELETE FROM Worker WHERE WORKER_ID     = @WorkerID;
        PRINT 'Worker deleted successfully.';
    END
END
GO
BEGIN TRANSACTION;
EXEC sp_DeleteWorkerSafe 1;  -- Manager + has bonuses -> blocked
EXEC sp_DeleteWorkerSafe 7;  -- Executive, no bonuses -> deleted!
SELECT WORKER_ID, FIRST_NAME FROM Worker;
ROLLBACK TRANSACTION;
GO

-- [8.5] [PROC] COPY / CLONE Stored Procedure (Modeled on Lab 11 Q5: CopyOrder)
--   Pattern: Copy parent row using INSERT INTO ... SELECT, grab new ID, copy child rows!
CREATE PROCEDURE sp_CloneWorkerWithTitle
    @SourceWorkerID INT,
    @NewFirstName   VARCHAR(50),
    @NewLastName    VARCHAR(25)
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM Worker WHERE WORKER_ID = @SourceWorkerID)
    BEGIN
        PRINT 'Source worker not found.';
        RETURN;
    END

    DECLARE @NewWorkerID INT;

    INSERT INTO Worker (FIRST_NAME, LAST_NAME, SALARY, JOINING_DATE, DEPT_ID)
    SELECT @NewFirstName, @NewLastName, SALARY, GETDATE(), DEPT_ID
    FROM Worker
    WHERE WORKER_ID = @SourceWorkerID;

    SET @NewWorkerID = SCOPE_IDENTITY();

    -- Copy all title records for the cloned worker
    INSERT INTO Title (WORKER_REF_ID, AFFECTED_FROM, DESIGNATION_ID)
    SELECT @NewWorkerID, GETDATE(), DESIGNATION_ID
    FROM Title
    WHERE WORKER_REF_ID = @SourceWorkerID;

    SELECT @NewWorkerID AS ClonedWorkerID;
END
GO
BEGIN TRANSACTION;
EXEC sp_CloneWorkerWithTitle 2, 'Zara', 'Malik';
SELECT * FROM Worker WHERE FIRST_NAME = 'Zara';
ROLLBACK TRANSACTION;
GO

-- [8.6] [PROC] [IF-ELSE] Stored Procedure with Default + OUTPUT Parameters
CREATE PROCEDURE sp_TemplateWorkerAction
    @WorkerID    INT,
    @PercentBump FLOAT = 5.0,                -- optional default parameter
    @NewSalary   INT OUTPUT                  -- OUTPUT parameter
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM Worker WHERE WORKER_ID = @WorkerID)
    BEGIN
        PRINT 'Worker not found.';
        SET @NewSalary = NULL;
        RETURN;
    END

    IF @PercentBump <= 0 OR @PercentBump > 50
    BEGIN
        PRINT 'Invalid raise percentage (must be between 0 and 50).';
        SELECT @NewSalary = SALARY FROM Worker WHERE WORKER_ID = @WorkerID;
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM Bonus WHERE WORKER_REF_ID = @WorkerID)
    BEGIN
        UPDATE Worker
        SET SALARY = CAST(SALARY * (1 + (@PercentBump / 2.0) / 100.0) AS INT)
        WHERE WORKER_ID = @WorkerID;
        PRINT 'Applied half bump (worker already has bonuses).';
    END
    ELSE
    BEGIN
        UPDATE Worker
        SET SALARY = CAST(SALARY * (1 + @PercentBump / 100.0) AS INT)
        WHERE WORKER_ID = @WorkerID;
        PRINT 'Applied full bump (no prior bonuses).';
    END

    SELECT @NewSalary = SALARY FROM Worker WHERE WORKER_ID = @WorkerID;
END
GO
BEGIN TRANSACTION;
DECLARE @OutSal INT;
EXEC sp_TemplateWorkerAction @WorkerID = 8, @PercentBump = 10.0, @NewSalary = @OutSal OUTPUT;
SELECT @OutSal AS UpdatedSalaryForWorker8;
ROLLBACK TRANSACTION;
GO

-- [8.7] [PROC] [WHILE] Stored Procedure with WHILE Loop + BREAK / CONTINUE
CREATE PROCEDURE sp_IncreaseSalariesWhileBelow
    @TargetAvg INT,
    @MaxCap    INT
AS
BEGIN
    SET NOCOUNT ON;

    WHILE (SELECT AVG(SALARY) FROM Worker) < @TargetAvg
    BEGIN
        UPDATE Worker SET SALARY = CAST(SALARY * 1.10 AS INT);

        IF (SELECT MAX(SALARY) FROM Worker) > @MaxCap
            BREAK;
        ELSE
            CONTINUE;
    END

    SELECT WORKER_ID, FIRST_NAME, SALARY FROM Worker;
END
GO
BEGIN TRANSACTION;
EXEC sp_IncreaseSalariesWhileBelow 250000, 700000;
ROLLBACK TRANSACTION;
GO

-- [8.8] [PROC] Stored Procedure with Transaction + TRY...CATCH + IF-ELSE (Atomic Rollback)
CREATE PROCEDURE sp_TransferAndRaiseSafe
    @WorkerID    INT,
    @NewDeptName VARCHAR(50),
    @RaisePct    FLOAT
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        BEGIN TRANSACTION;

        DECLARE @NewDeptID INT = (SELECT ID FROM Department WHERE DEPT_NAME = @NewDeptName);

        IF NOT EXISTS (SELECT 1 FROM Worker WHERE WORKER_ID = @WorkerID)
            THROW 50001, 'Worker ID not found.', 1;
        ELSE IF @NewDeptID IS NULL
            THROW 50002, 'Department name not found.', 1;
        ELSE IF @RaisePct < 0
            THROW 50003, 'Raise percentage cannot be negative.', 1;

        UPDATE Worker
        SET DEPT_ID = @NewDeptID,
            SALARY  = CAST(SALARY * (1 + @RaisePct / 100.0) AS INT)
        WHERE WORKER_ID = @WorkerID;

        COMMIT TRANSACTION;
        PRINT 'Transfer and raise committed successfully.';
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;
        PRINT 'Rolled back due to error: ' + ERROR_MESSAGE();
    END CATCH
END
GO

-- [LAB 11 NORTHWIND REFERENCE] Exact Lab 11 Views & Stored Procedures (for Northwind DB only)
-- Uncomment if running on Northwind instead of Lab_Data_DDL:
/*
CREATE VIEW [Product Summary] AS
SELECT p.ProductName, s.CompanyName AS SupplierName, c.CategoryName, p.UnitPrice,
       COUNT(od.OrderID) AS NoOfOrders, SUM(od.Quantity) AS TotalQtySold
FROM Products p
LEFT JOIN Suppliers s ON p.SupplierID = s.SupplierID
LEFT JOIN Categories c ON p.CategoryID = c.CategoryID
LEFT OUTER JOIN [Order Details] od ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName, s.CompanyName, c.CategoryName, p.UnitPrice;

CREATE VIEW [Employee Summary] AS
SELECT e.FirstName + ' ' + e.LastName AS EmployeeName,
       m.FirstName + ' ' + m.LastName AS ManagerName,
       DATEDIFF(YEAR, e.BirthDate, GETDATE()) AS Age,
       DATEDIFF(YEAR, e.HireDate, GETDATE()) AS YearsWithCompany,
       COUNT(o.OrderID) AS NoOfOrders
FROM Employees e
LEFT JOIN Employees m ON e.ReportsTo = m.EmployeeID
LEFT OUTER JOIN Orders o ON e.EmployeeID = o.EmployeeID
GROUP BY e.EmployeeID, e.FirstName, e.LastName, m.FirstName, m.LastName, e.BirthDate, e.HireDate;

CREATE PROCEDURE OfferDiscount @ProductID INT, @Discount FLOAT AS
BEGIN
    UPDATE Products SET UnitPrice = UnitPrice - (UnitPrice * @Discount / 100) WHERE ProductID = @ProductID;
    UPDATE [Order Details] SET UnitPrice = UnitPrice - (UnitPrice * @Discount / 100)
    WHERE ProductID = @ProductID AND OrderID IN (SELECT OrderID FROM Orders WHERE ShippedDate IS NULL);
END;

CREATE PROCEDURE DeleteEmployee @e1 INT AS
BEGIN
    DECLARE @m1 INT = (SELECT ReportsTo FROM Employees WHERE EmployeeID = @e1);
    IF @m1 IS NULL PRINT 'Top manager cannot be deleted';
    ELSE IF EXISTS (SELECT 1 FROM Orders WHERE EmployeeID = @e1) PRINT 'Employee has orders, cannot be deleted';
    ELSE BEGIN
        DELETE FROM EmployeeTerritories WHERE EmployeeID = @e1;
        UPDATE Employees SET ReportsTo = @m1 WHERE ReportsTo = @e1;
        DELETE FROM Employees WHERE EmployeeID = @e1;
    END
END;

CREATE PROCEDURE CopyOrder @OrderID INT, @CustomerID NCHAR(5) AS
BEGIN
    DECLARE @NewOrderID INT;
    INSERT INTO Orders (CustomerID, EmployeeID, OrderDate, RequiredDate, ShipVia, Freight,
                        ShipName, ShipAddress, ShipCity, ShipRegion, ShipPostalCode, ShipCountry)
    SELECT @CustomerID, EmployeeID, GETDATE(), RequiredDate, ShipVia, Freight,
           ShipName, ShipAddress, ShipCity, ShipRegion, ShipPostalCode, ShipCountry
    FROM Orders WHERE OrderID = @OrderID;
    SET @NewOrderID = SCOPE_IDENTITY();
    INSERT INTO [Order Details] (OrderID, ProductID, UnitPrice, Quantity, Discount)
    SELECT @NewOrderID, ProductID, UnitPrice, Quantity, Discount FROM [Order Details] WHERE OrderID = @OrderID;
END;
*/


/* ============================================================================
   PART 8B: [VIEW] VIEWS — ALL TEMPLATES & LAB 11 PATTERNS (T-SQL)
   RULES FOR VIEWS IN SQL SERVER:
     - Views CANNOT contain ORDER BY unless paired with TOP! (Put ORDER BY on SELECT * FROM vw_Name)
     - Every computed / aggregate column inside a View MUST have an alias!
     - Compatible with all SQL Server versions (2008/2012/2014+): uses CREATE VIEW / ALTER VIEW.
   ============================================================================ */

-- [8.9] [VIEW] Worker Summary View (Lab 11 Q2 style — LEFT JOIN + GROUP BY + DATEDIFF)
CREATE VIEW vw_WorkerSummary AS
SELECT W.WORKER_ID,
       CONCAT(W.FIRST_NAME, ' ', W.LAST_NAME)    AS WorkerName,
       ISNULL(D.DEPT_NAME, 'No Department')      AS DepartmentName,
       W.SALARY,
       DATEDIFF(YEAR, W.JOINING_DATE, GETDATE()) AS YearsWithCompany,
       COUNT(B.BONUS_AMOUNT)                     AS TotalBonuses,
       ISNULL(SUM(B.BONUS_AMOUNT), 0)            AS TotalBonusAmount
FROM Worker AS W
LEFT JOIN Department AS D ON D.ID = W.DEPT_ID
LEFT JOIN Bonus      AS B ON B.WORKER_REF_ID = W.WORKER_ID
GROUP BY W.WORKER_ID, W.FIRST_NAME, W.LAST_NAME, D.DEPT_NAME, W.SALARY, W.JOINING_DATE;
GO
-- Query & filter the View like a normal table:
SELECT * FROM vw_WorkerSummary ORDER BY TotalBonusAmount DESC;
SELECT * FROM vw_WorkerSummary WHERE DepartmentName = 'Admin';
GO

-- [8.10] [VIEW] Department Summary View (Lab 11 Q1 style — keeps empty dept 'IT' with 0!)
CREATE VIEW vw_DepartmentSummary AS
SELECT D.ID                                       AS DeptID,
       D.DEPT_NAME                                AS DeptName,
       COUNT(DISTINCT W.WORKER_ID)                AS NoOfWorkers,
       ISNULL(SUM(W.SALARY), 0)                   AS TotalSalary,
       ISNULL(AVG(W.SALARY), 0)                   AS AvgSalary,
       ISNULL(MAX(W.SALARY), 0)                   AS MaxSalary
FROM Department AS D
LEFT JOIN Worker AS W ON W.DEPT_ID = D.ID
GROUP BY D.ID, D.DEPT_NAME;
GO
SELECT * FROM vw_DepartmentSummary ORDER BY NoOfWorkers DESC;
GO

-- [8.11] [VIEW] Current Designation + CASE Tier View (Correlated Subquery inside a View!)
CREATE VIEW vw_WorkerCurrentProfile AS
SELECT W.WORKER_ID,
       CONCAT(W.FIRST_NAME, ' ', W.LAST_NAME)     AS WorkerName,
       ISNULL(D.DEPT_NAME, 'Unassigned')          AS DeptName,
       ISNULL(Des.TITLE, 'No Designation')        AS CurrentTitle,
       W.SALARY,
       CASE
           WHEN W.SALARY >= 300000 THEN 'High'
           WHEN W.SALARY >= 100000 THEN 'Mid'
           ELSE 'Entry'
       END                                        AS SalaryTier
FROM Worker AS W
LEFT JOIN Department AS D ON D.ID = W.DEPT_ID
LEFT JOIN Title      AS T ON T.WORKER_REF_ID = W.WORKER_ID
                         AND T.AFFECTED_FROM = (
                             SELECT MAX(T2.AFFECTED_FROM)
                             FROM Title AS T2
                             WHERE T2.WORKER_REF_ID = W.WORKER_ID
                               AND T2.AFFECTED_FROM <= GETDATE()
                         )
LEFT JOIN Designation AS Des ON Des.ID = T.DESIGNATION_ID;
GO
SELECT * FROM vw_WorkerCurrentProfile ORDER BY WORKER_ID;
GO

-- [8.12] [VIEW] Simple Filtered View + ALTER VIEW + DROP VIEW Template
CREATE VIEW vw_AboveAvgWorkers AS
SELECT WORKER_ID, FIRST_NAME, LAST_NAME, SALARY, DEPT_ID
FROM Worker
WHERE SALARY > (SELECT AVG(SALARY) FROM Worker);
GO
-- Modify an existing view:
ALTER VIEW vw_AboveAvgWorkers AS
SELECT WORKER_ID, CONCAT(FIRST_NAME, ' ', LAST_NAME) AS FullName, SALARY, DEPT_ID
FROM Worker
WHERE SALARY > (SELECT AVG(SALARY) FROM Worker);
GO
SELECT * FROM vw_AboveAvgWorkers ORDER BY SALARY DESC;
-- Drop view if no longer needed:
DROP VIEW vw_AboveAvgWorkers;
GO


/* ============================================================================
   PART 8C: [IF-ELSE] [WHILE] [TEMP] STANDALONE PROCEDURAL BLOCKS
   ============================================================================ */

-- [8.13] [IF-ELSE] Standalone T-SQL Variables + IF / ELSE IF / ELSE Block
--   Use this template whenever a question asks for conditional logic outside a query!
BEGIN TRANSACTION;

DECLARE @TargetWorkerID INT = 8;        /*CHANGE*/
DECLARE @BonusAmt       INT = 4000;     /*CHANGE*/
DECLARE @DeptName       VARCHAR(50);
DECLARE @PriorBonusSum  INT;

IF NOT EXISTS (SELECT 1 FROM Worker WHERE WORKER_ID = @TargetWorkerID)
BEGIN
    PRINT 'Error: Worker does not exist.';
END
ELSE
BEGIN
    SELECT @DeptName = D.DEPT_NAME
    FROM Worker W
    LEFT JOIN Department D ON D.ID = W.DEPT_ID
    WHERE W.WORKER_ID = @TargetWorkerID;

    SELECT @PriorBonusSum = ISNULL(SUM(BONUS_AMOUNT), 0)
    FROM Bonus
    WHERE WORKER_REF_ID = @TargetWorkerID;

    IF @DeptName IS NULL
    BEGIN
        PRINT 'Blocked: Worker has no assigned department.';
    END
    ELSE IF @PriorBonusSum >= 10000
    BEGIN
        PRINT 'Blocked: Worker already reached 10000 bonus cap.';
    END
    ELSE
    BEGIN
        INSERT INTO Bonus (WORKER_REF_ID, BONUS_AMOUNT, BONUS_DATE)
        VALUES (@TargetWorkerID, @BonusAmt, GETDATE());
        PRINT 'Success: Bonus awarded to ' + @DeptName + ' worker.';
    END
END

SELECT * FROM Bonus WHERE WORKER_REF_ID = @TargetWorkerID;
ROLLBACK TRANSACTION;
GO

-- [8.14] [WHILE] Standalone WHILE Loop with BREAK / CONTINUE
--   Give 10% raise repeatedly while AVG(SALARY) < 250000, but STOP if MAX(SALARY) > 700000
BEGIN TRANSACTION;

WHILE (SELECT AVG(SALARY) FROM Worker) < 250000   /*CHANGE*/
BEGIN
    UPDATE Worker SET SALARY = CAST(SALARY * 1.10 AS INT);

    IF (SELECT MAX(SALARY) FROM Worker) > 700000  /*CHANGE*/
        BREAK;
    ELSE
        CONTINUE;
END

SELECT WORKER_ID, FIRST_NAME, SALARY FROM Worker;
ROLLBACK TRANSACTION;
GO

-- [8.15] Temporary Table (#TempTable) Pattern
SELECT W.WORKER_ID, W.FIRST_NAME, ISNULL(SUM(B.BONUS_AMOUNT), 0) AS TotalBonus
INTO #WorkerBonuses
FROM Worker AS W
LEFT JOIN Bonus AS B ON B.WORKER_REF_ID = W.WORKER_ID
GROUP BY W.WORKER_ID, W.FIRST_NAME;

SELECT * FROM #WorkerBonuses WHERE TotalBonus > 5000;
DROP TABLE #WorkerBonuses;
GO


/* ============================================================================
   PART 9: [HW2 Q] ALL 17 ACTUAL HOMEWORK 2 QUESTIONS ON THIS EXACT SCHEMA
   (From Course Files practiceSQL.pdf — Verified against Lab_Data_DDL.sql!)
   ============================================================================ */

-- [HW2 Q1] Number of employees in each department (Output: Dept Name, No Of Workers; 3 rows)
SELECT D.DEPT_NAME AS [Dept Name], COUNT(W.WORKER_ID) AS [No Of Workers]
FROM Department AS D
INNER JOIN Worker AS W ON W.DEPT_ID = D.ID
GROUP BY D.DEPT_NAME;
GO

-- [HW2 Q2] Employment history of 'Malik Zain', newest first, ignoring future designations (3 rows)
SELECT W.FIRST_NAME       AS [First Name],
       W.LAST_NAME        AS [Last Name],
       Des.TITLE          AS [Title],
       T.AFFECTED_FROM    AS [Affected From]
FROM Worker AS W
INNER JOIN Title       AS T   ON T.WORKER_REF_ID  = W.WORKER_ID
INNER JOIN Designation AS Des ON T.DESIGNATION_ID = Des.ID
WHERE W.FIRST_NAME = 'Malik'
  AND W.LAST_NAME  = 'Zain'
  AND T.AFFECTED_FROM <= GETDATE()
ORDER BY T.AFFECTED_FROM DESC;
GO

-- [HW2 Q3] Total salary of all workers in department 'Admin' (1 row -> 1380000)
SELECT D.DEPT_NAME AS [Dept Name], SUM(W.SALARY) AS [Salary]
FROM Department AS D
INNER JOIN Worker AS W ON W.DEPT_ID = D.ID
WHERE D.DEPT_NAME = 'Admin'
GROUP BY D.DEPT_NAME;
GO

-- [HW2 Q4] All workers with salary & dept name; 'No Department' if NULL (10 rows)
SELECT W.FIRST_NAME                       AS [First Name],
       W.LAST_NAME                        AS [Last Name],
       W.SALARY                           AS [Salary],
       ISNULL(D.DEPT_NAME, 'No Department') AS [Dept Name]
FROM Worker AS W
LEFT JOIN Department AS D ON D.ID = W.DEPT_ID;
GO

-- [HW2 Q5] All workers with joining date (without time) and years of service (10 rows)
SELECT FIRST_NAME                                AS [First Name],
       LAST_NAME                                 AS [Last Name],
       CAST(JOINING_DATE AS date)                AS [Joining Date],
       DATEDIFF(YEAR, JOINING_DATE, GETDATE())   AS [Years]
FROM Worker;
GO

-- [HW2 Q6] All records of Worker entity (10 rows)
SELECT WORKER_ID    AS [Worker ID],
       FIRST_NAME   AS [First Name],
       LAST_NAME    AS [Last Name],
       SALARY       AS [Salary],
       JOINING_DATE AS [Joining Date],
       DEPT_ID      AS [Dept ID]
FROM Worker;
GO

-- [HW2 Q7] Workers with NO designation AND NO department (2 rows -> Workers 9 & 10)
SELECT W.WORKER_ID  AS [Worker ID],
       W.FIRST_NAME AS [First Name],
       W.LAST_NAME  AS [Last Name],
       W.JOINING_DATE AS [Joining Date]
FROM Worker AS W
LEFT JOIN Title AS T ON T.WORKER_REF_ID = W.WORKER_ID
WHERE W.DEPT_ID IS NULL
  AND T.WORKER_REF_ID IS NULL;
GO

-- [HW2 Q8] Department names with highest salary of the department (3 rows)
SELECT D.DEPT_NAME AS [Dept Name], MAX(W.SALARY) AS [Salary]
FROM Department AS D
INNER JOIN Worker AS W ON W.DEPT_ID = D.ID
GROUP BY D.DEPT_NAME;
GO

-- [HW2 Q9] All workers with their current designation ordered by First Name (8 rows)
SELECT W.FIRST_NAME AS [First Name],
       W.LAST_NAME  AS [Last Name],
       Des.TITLE    AS [Title],
       T.AFFECTED_FROM AS [Affected From]
FROM Worker AS W
INNER JOIN Title       AS T   ON T.WORKER_REF_ID  = W.WORKER_ID
INNER JOIN Designation AS Des ON T.DESIGNATION_ID = Des.ID
WHERE T.AFFECTED_FROM = (
    SELECT MAX(T2.AFFECTED_FROM)
    FROM Title AS T2
    WHERE T2.WORKER_REF_ID = W.WORKER_ID
      AND T2.AFFECTED_FROM <= GETDATE()
)
ORDER BY W.FIRST_NAME ASC;
GO

-- [HW2 Q10] Departments with NO workers assigned (1 row -> 'IT')
SELECT D.DEPT_NAME AS [Dept Name]
FROM Department AS D
LEFT JOIN Worker AS W ON W.DEPT_ID = D.ID
WHERE W.WORKER_ID IS NULL;
GO

-- [HW2 Q11] Workers joined on same date (ignoring time), newest first (8 rows)
SELECT W.FIRST_NAME                 AS [First Name],
       W.LAST_NAME                  AS [Last Name],
       CAST(W.JOINING_DATE AS date) AS [Joining Date]
FROM Worker AS W
WHERE CAST(W.JOINING_DATE AS date) IN (
    SELECT CAST(JOINING_DATE AS date)
    FROM Worker
    GROUP BY CAST(JOINING_DATE AS date)
    HAVING COUNT(*) > 1
)
ORDER BY [Joining Date] DESC, W.FIRST_NAME ASC;
GO

-- [HW2 Q12] Workers who never got any bonuses, sorted by name (4 rows -> Workers 7,8,9,10)
SELECT W.FIRST_NAME   AS [First Name],
       W.LAST_NAME    AS [Last Name],
       W.JOINING_DATE AS [Joining Date]
FROM Worker AS W
WHERE NOT EXISTS (
    SELECT 1 FROM Bonus AS B WHERE B.WORKER_REF_ID = W.WORKER_ID
)
ORDER BY W.FIRST_NAME ASC, W.LAST_NAME ASC;
GO

-- [HW2 Q13] Workers earning more than average salary of their department (4 rows -> Workers 3, 4, 5, 6)
SELECT W.FIRST_NAME AS [First Name],
       W.LAST_NAME  AS [Last Name],
       D.DEPT_NAME  AS [Department],
       W.SALARY     AS [Salary]
FROM Worker AS W
INNER JOIN Department AS D ON D.ID = W.DEPT_ID
WHERE W.SALARY > (
    SELECT AVG(W2.SALARY)
    FROM Worker AS W2
    WHERE W2.DEPT_ID = W.DEPT_ID
);
GO

-- [HW2 Q14] All workers with total bonus (0 if none), decreasing total bonus (10 rows)
SELECT W.FIRST_NAME                     AS [First Name],
       W.LAST_NAME                      AS [Last Name],
       ISNULL(SUM(B.BONUS_AMOUNT), 0)   AS [Bonus Total]
FROM Worker AS W
LEFT JOIN Bonus AS B ON B.WORKER_REF_ID = W.WORKER_ID
GROUP BY W.WORKER_ID, W.FIRST_NAME, W.LAST_NAME
ORDER BY [Bonus Total] DESC, W.WORKER_ID ASC;
GO

-- [HW2 Q15] Workers who received > 1 bonus in a single year (2 rows -> Ahmed 2016: 2, Niha 2016: 2)
SELECT W.FIRST_NAME       AS [First Name],
       D.DEPT_NAME        AS [Department],
       YEAR(B.BONUS_DATE) AS [Year],
       COUNT(*)           AS [No Of Bonuses]
FROM Worker AS W
INNER JOIN Department AS D ON D.ID = W.DEPT_ID
INNER JOIN Bonus      AS B ON B.WORKER_REF_ID = W.WORKER_ID
GROUP BY W.WORKER_ID, W.FIRST_NAME, D.DEPT_NAME, YEAR(B.BONUS_DATE)
HAVING COUNT(*) > 1;
GO

-- [HW2 Q16] Workers earning the second-highest salary in the organization (2 rows -> Malik Zain & Garib Chauhan, 300000)
SELECT W.FIRST_NAME AS [First Name],
       W.LAST_NAME  AS [Last Name],
       D.DEPT_NAME  AS [Dept Name],
       W.SALARY     AS [Salary]
FROM Worker AS W
LEFT JOIN Department AS D ON D.ID = W.DEPT_ID
WHERE W.SALARY = (
    SELECT MAX(SALARY)
    FROM Worker
    WHERE SALARY < (SELECT MAX(SALARY) FROM Worker)
);
GO

-- [HW2 Q17] Workers with bonuses in 2017 but NOT in 2018, with total bonus across all years (3 rows -> Workers 3, 5, 6)
SELECT W.FIRST_NAME       AS [First Name],
       W.LAST_NAME        AS [Last Name],
       D.DEPT_NAME        AS [Dept Name],
       SUM(B.BONUS_AMOUNT) AS [Total Bonus Amount]
FROM Worker AS W
INNER JOIN Department AS D ON D.ID = W.DEPT_ID
INNER JOIN Bonus      AS B ON B.WORKER_REF_ID = W.WORKER_ID
WHERE W.WORKER_ID IN (SELECT WORKER_REF_ID FROM Bonus WHERE YEAR(BONUS_DATE) = 2017)
  AND W.WORKER_ID NOT IN (SELECT WORKER_REF_ID FROM Bonus WHERE YEAR(BONUS_DATE) = 2018 AND WORKER_REF_ID IS NOT NULL)
GROUP BY W.WORKER_ID, W.FIRST_NAME, W.LAST_NAME, D.DEPT_NAME;
GO


/* ============================================================================
   PART 10: [COMPLEX] HARD EXAM-LEVEL IF-ELSE, CASE, SUBQUERY & PROC QUESTIONS
   Designed on Lab_Data_DDL.sql to mirror toughest Lab Final / Viva questions!
   ============================================================================ */

-- [COMPLEX C1] Nested CASE + Correlated Current Title + Bonus Category + Dept Avg Comparison
-- Question: List EVERY worker (including those with no dept/title/bonus) with:
--   FullName, DeptName ('Unassigned' if none), CurrentTitle ('None' if none),
--   Salary, TotalBonus, TotalCompensation (Salary + TotalBonus),
--   BonusStatus:
--     'Top Earner Bonus'    if TotalBonus >= 10000
--     'Regular Bonus'       if TotalBonus > 0 AND < 10000
--     'Eligible - No Bonus' if TotalBonus = 0 AND DEPT_ID IS NOT NULL
--     'Ineligible'          if TotalBonus = 0 AND DEPT_ID IS NULL
-- Expected: 10 rows
SELECT W.WORKER_ID,
       W.FIRST_NAME + ' ' + W.LAST_NAME                 AS FullName,
       ISNULL(D.DEPT_NAME, 'Unassigned')                AS DeptName,
       ISNULL(Des.TITLE, 'None')                        AS CurrentTitle,
       W.SALARY,
       ISNULL(B_Agg.TotalBonus, 0)                      AS TotalBonus,
       W.SALARY + ISNULL(B_Agg.TotalBonus, 0)           AS TotalCompensation,
       CASE
           WHEN ISNULL(B_Agg.TotalBonus, 0) >= 10000    THEN 'Top Earner Bonus'
           WHEN ISNULL(B_Agg.TotalBonus, 0) > 0         THEN 'Regular Bonus'
           WHEN W.DEPT_ID IS NOT NULL                   THEN 'Eligible - No Bonus'
           ELSE 'Ineligible'
       END AS BonusStatus
FROM Worker AS W
LEFT JOIN Department AS D ON D.ID = W.DEPT_ID
LEFT JOIN (
    SELECT T1.WORKER_REF_ID, T1.DESIGNATION_ID
    FROM Title AS T1
    WHERE T1.AFFECTED_FROM = (
        SELECT MAX(T2.AFFECTED_FROM) FROM Title AS T2 WHERE T2.WORKER_REF_ID = T1.WORKER_REF_ID
    )
) AS CurTitle ON CurTitle.WORKER_REF_ID = W.WORKER_ID
LEFT JOIN Designation AS Des ON Des.ID = CurTitle.DESIGNATION_ID
LEFT JOIN (
    SELECT WORKER_REF_ID, SUM(BONUS_AMOUNT) AS TotalBonus
    FROM Bonus
    GROUP BY WORKER_REF_ID
) AS B_Agg ON B_Agg.WORKER_REF_ID = W.WORKER_ID
ORDER BY TotalCompensation DESC, W.WORKER_ID ASC;
GO

-- [COMPLEX C2] [IF-ELSE] Stored Procedure: sp_AwardConditionalBonus
-- Question: Write a stored procedure sp_AwardConditionalBonus(@WorkerID, @RequestedAmount) that:
--   1. If worker does not exist -> print 'Worker not found'
--   2. If worker has no department -> print 'Cannot award bonus: no department'
--   3. If worker is currently a 'Manager' -> reduce bonus by 20% (managers get 80%)
--   4. Else if worker has never received a bonus before -> add +1000 starter bonus!
--   5. Else -> insert @RequestedAmount as-is
--   6. However, if total bonus (including new) would exceed 20000 -> reject with message!
CREATE PROCEDURE sp_AwardConditionalBonus
    @WorkerID        INT,
    @RequestedAmount INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM Worker WHERE WORKER_ID = @WorkerID)
    BEGIN
        PRINT 'Worker not found.';
        RETURN;
    END

    IF (SELECT DEPT_ID FROM Worker WHERE WORKER_ID = @WorkerID) IS NULL
    BEGIN
        PRINT 'Cannot award bonus: worker has no department.';
        RETURN;
    END

    DECLARE @CurrentTitle VARCHAR(50);
    DECLARE @PriorTotal   INT;
    DECLARE @FinalBonus   INT;

    SELECT @CurrentTitle = Des.TITLE
    FROM Title AS T
    INNER JOIN Designation AS Des ON Des.ID = T.DESIGNATION_ID
    WHERE T.WORKER_REF_ID = @WorkerID
      AND T.AFFECTED_FROM = (SELECT MAX(T2.AFFECTED_FROM) FROM Title T2 WHERE T2.WORKER_REF_ID = @WorkerID);

    SELECT @PriorTotal = ISNULL(SUM(BONUS_AMOUNT), 0)
    FROM Bonus
    WHERE WORKER_REF_ID = @WorkerID;

    IF @CurrentTitle = 'Manager'
        SET @FinalBonus = CAST(@RequestedAmount * 0.80 AS INT);
    ELSE IF @PriorTotal = 0
        SET @FinalBonus = @RequestedAmount + 1000;
    ELSE
        SET @FinalBonus = @RequestedAmount;

    IF (@PriorTotal + @FinalBonus) > 20000
    BEGIN
        PRINT 'Rejected: Total bonus would exceed 20000 cap.';
        RETURN;
    END

    INSERT INTO Bonus (WORKER_REF_ID, BONUS_AMOUNT, BONUS_DATE)
    VALUES (@WorkerID, @FinalBonus, GETDATE());

    PRINT 'Awarded bonus: ' + CAST(@FinalBonus AS VARCHAR(20));
END
GO

BEGIN TRANSACTION;
EXEC sp_AwardConditionalBonus 9, 3000;   -- No dept -> blocked
EXEC sp_AwardConditionalBonus 1, 5000;   -- Prior 17500 + 5000 > 20000 -> rejected
EXEC sp_AwardConditionalBonus 5, 5000;   -- Manager -> 80% = 4000
EXEC sp_AwardConditionalBonus 8, 3000;   -- No prior bonus -> +1000 = 4000
SELECT * FROM Bonus WHERE WORKER_REF_ID IN (5, 8);
ROLLBACK TRANSACTION;
GO

-- [COMPLEX C3] [IF-ELSE] Stored Procedure: sp_PromoteOrReassignWorker
-- Question: Write a stored procedure sp_PromoteOrReassignWorker(@WorkerID, @NewTitleName, @NewDeptName) that:
--   1. Validates @WorkerID, @NewTitleName (exists in Designation), and @NewDeptName (exists in Department).
--   2. If worker's CURRENT title already equals @NewTitleName -> print 'Already holds title', do NOT insert Title.
--   3. Else -> insert new Title row with GETDATE(), and give a 10% salary raise!
--   4. If worker's DEPT_ID differs from @NewDeptName's ID -> update DEPT_ID too.
CREATE PROCEDURE sp_PromoteOrReassignWorker
    @WorkerID     INT,
    @NewTitleName VARCHAR(50),
    @NewDeptName  VARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @DesigID      INT = (SELECT ID FROM Designation WHERE TITLE = @NewTitleName);
    DECLARE @NewDeptID    INT = (SELECT ID FROM Department WHERE DEPT_NAME = @NewDeptName);
    DECLARE @CurDeptID    INT;
    DECLARE @CurDesigID   INT;

    IF NOT EXISTS (SELECT 1 FROM Worker WHERE WORKER_ID = @WorkerID)
    BEGIN
        PRINT 'Error: Worker does not exist.';
        RETURN;
    END
    IF @DesigID IS NULL OR @NewDeptID IS NULL
    BEGIN
        PRINT 'Error: Invalid Designation or Department name.';
        RETURN;
    END

    SELECT @CurDeptID = DEPT_ID FROM Worker WHERE WORKER_ID = @WorkerID;

    SELECT @CurDesigID = T.DESIGNATION_ID
    FROM Title AS T
    WHERE T.WORKER_REF_ID = @WorkerID
      AND T.AFFECTED_FROM = (SELECT MAX(T2.AFFECTED_FROM) FROM Title T2 WHERE T2.WORKER_REF_ID = @WorkerID);

    IF @CurDesigID = @DesigID
    BEGIN
        PRINT 'Worker already holds title ' + @NewTitleName + '. No promotion applied.';
    END
    ELSE
    BEGIN
        INSERT INTO Title (WORKER_REF_ID, AFFECTED_FROM, DESIGNATION_ID)
        VALUES (@WorkerID, GETDATE(), @DesigID);

        UPDATE Worker SET SALARY = CAST(SALARY * 1.10 AS INT) WHERE WORKER_ID = @WorkerID;
        PRINT 'Promoted to ' + @NewTitleName + ' with 10% raise.';
    END

    IF @CurDeptID IS NULL OR @CurDeptID <> @NewDeptID
    BEGIN
        UPDATE Worker SET DEPT_ID = @NewDeptID WHERE WORKER_ID = @WorkerID;
        PRINT 'Transferred to department ' + @NewDeptName + '.';
    END
END
GO

BEGIN TRANSACTION;
EXEC sp_PromoteOrReassignWorker 9, 'Executive', 'IT';  -- Assigns title + dept + 10% raise
EXEC sp_PromoteOrReassignWorker 5, 'Manager', 'Admin'; -- Already Manager in Admin -> no change
SELECT W.WORKER_ID, W.SALARY, W.DEPT_ID, T.DESIGNATION_ID, T.AFFECTED_FROM
FROM Worker W LEFT JOIN Title T ON T.WORKER_REF_ID = W.WORKER_ID
WHERE W.WORKER_ID IN (5, 9);
ROLLBACK TRANSACTION;
GO

-- [COMPLEX C4] [IF-ELSE] Stored Procedure: sp_SafeDeleteDepartment
-- Question: Delete a department ONLY if it has no workers; if it has workers,
--   if @ReassignToDeptID IS NOT NULL move workers first, else block deletion!
CREATE PROCEDURE sp_SafeDeleteDepartment
    @DeptID               INT,
    @ReassignToDeptID     INT = NULL
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM Department WHERE ID = @DeptID)
    BEGIN
        PRINT 'Department not found.';
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM Worker WHERE DEPT_ID = @DeptID)
    BEGIN
        IF @ReassignToDeptID IS NULL OR NOT EXISTS (SELECT 1 FROM Department WHERE ID = @ReassignToDeptID) OR @ReassignToDeptID = @DeptID
        BEGIN
            PRINT 'Cannot delete: Department still has workers and no valid target department provided.';
            RETURN;
        END
        ELSE
        BEGIN
            UPDATE Worker SET DEPT_ID = @ReassignToDeptID WHERE DEPT_ID = @DeptID;
            DELETE FROM Department WHERE ID = @DeptID;
            PRINT 'Workers reassigned and department deleted.';
        END
    END
    ELSE
    BEGIN
        DELETE FROM Department WHERE ID = @DeptID;
        PRINT 'Empty department deleted.';
    END
END
GO

BEGIN TRANSACTION;
EXEC sp_SafeDeleteDepartment 4;       -- IT is empty -> deleted
EXEC sp_SafeDeleteDepartment 3;       -- HR has workers, no target -> blocked
EXEC sp_SafeDeleteDepartment 3, 1;    -- HR workers moved to Account (1), HR deleted
SELECT * FROM Department;
SELECT WORKER_ID, DEPT_ID FROM Worker;
ROLLBACK TRANSACTION;
GO

-- [COMPLEX C5] [WHILE] Stored Procedure: sp_BoostLowSalariesUntilAvg
-- Question: While the average salary of a given department is below @TargetAvg,
--   increase salaries of workers in that dept who earn below @TargetAvg by 5%,
--   but stop immediately if anyone in that dept exceeds @HardCap!
CREATE PROCEDURE sp_BoostLowSalariesUntilAvg
    @DeptName  VARCHAR(50),
    @TargetAvg INT,
    @HardCap   INT
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @DeptID INT = (SELECT ID FROM Department WHERE DEPT_NAME = @DeptName);

    IF @DeptID IS NULL
    BEGIN
        PRINT 'Department not found.';
        RETURN;
    END

    WHILE (SELECT AVG(SALARY) FROM Worker WHERE DEPT_ID = @DeptID) < @TargetAvg
    BEGIN
        IF (SELECT MAX(SALARY) FROM Worker WHERE DEPT_ID = @DeptID) > @HardCap
        BEGIN
            PRINT 'Hard cap reached. Stopping loop.';
            BREAK;
        END

        UPDATE Worker
        SET SALARY = CAST(SALARY * 1.05 AS INT)
        WHERE DEPT_ID = @DeptID AND SALARY < @TargetAvg;

        -- Safety break if no worker is below TargetAvg (avoids infinite loop!)
        IF @@ROWCOUNT = 0 BREAK;
    END

    SELECT WORKER_ID, FIRST_NAME, SALARY FROM Worker WHERE DEPT_ID = @DeptID;
END
GO

BEGIN TRANSACTION;
EXEC sp_BoostLowSalariesUntilAvg 'Account', 180000, 300000;
ROLLBACK TRANSACTION;
GO

-- [COMPLEX C6] Multi-CTE + Promotion Count + Bonus Years Filter
-- Question: List workers who have been promoted (more than 1 Title row) AND
--   received a bonus in 2016 AND 2017, showing their First Title, Current Title,
--   and Total Bonus across all years.
-- Expected: 1 row -> Worker 3 (Malik Zain: Lead -> Asst. Manager, TotalBonus 7500)
WITH TitleBounds AS (
    SELECT WORKER_REF_ID,
           MIN(AFFECTED_FROM) AS FirstDate,
           MAX(AFFECTED_FROM) AS LatestDate,
           COUNT(*)           AS TitleCount
    FROM Title
    GROUP BY WORKER_REF_ID
    HAVING COUNT(*) > 1
),
BonusSummary AS (
    SELECT WORKER_REF_ID,
           SUM(BONUS_AMOUNT) AS TotalBonus,
           SUM(CASE WHEN YEAR(BONUS_DATE) = 2016 THEN 1 ELSE 0 END) AS Had2016,
           SUM(CASE WHEN YEAR(BONUS_DATE) = 2017 THEN 1 ELSE 0 END) AS Had2017
    FROM Bonus
    GROUP BY WORKER_REF_ID
)
SELECT W.WORKER_ID,
       W.FIRST_NAME + ' ' + W.LAST_NAME AS WorkerName,
       D_First.TITLE                    AS FirstTitle,
       D_Curr.TITLE                     AS CurrentTitle,
       TB.TitleCount,
       BS.TotalBonus
FROM Worker AS W
INNER JOIN TitleBounds  AS TB      ON TB.WORKER_REF_ID  = W.WORKER_ID
INNER JOIN BonusSummary AS BS      ON BS.WORKER_REF_ID  = W.WORKER_ID
INNER JOIN Title        AS T_First ON T_First.WORKER_REF_ID = W.WORKER_ID AND T_First.AFFECTED_FROM = TB.FirstDate
INNER JOIN Designation  AS D_First ON D_First.ID = T_First.DESIGNATION_ID
INNER JOIN Title        AS T_Curr  ON T_Curr.WORKER_REF_ID  = W.WORKER_ID AND T_Curr.AFFECTED_FROM  = TB.LatestDate
INNER JOIN Designation  AS D_Curr  ON D_Curr.ID  = T_Curr.DESIGNATION_ID
WHERE BS.Had2016 > 0 AND BS.Had2017 > 0;
GO

-- [COMPLEX C7] Conditional UPDATE with CASE + LEFT JOIN inside Transaction
-- Question: Inside a transaction, give:
--   - 10% raise to workers with NO bonus ever
--   - 5% raise to workers whose total bonus < 7000
--   - 2% raise to workers whose total bonus >= 7000
--   ONLY apply raises to workers assigned to a department (DEPT_ID IS NOT NULL).
--   Show WorkerID, Old-vs-New comparison, and Rollback.
BEGIN TRANSACTION;

UPDATE W
SET W.SALARY = CASE
                   WHEN ISNULL(B_Agg.TotalBonus, 0) = 0     THEN CAST(W.SALARY * 1.10 AS INT)
                   WHEN B_Agg.TotalBonus < 7000             THEN CAST(W.SALARY * 1.05 AS INT)
                   ELSE CAST(W.SALARY * 1.02 AS INT)
               END
FROM Worker AS W
LEFT JOIN (
    SELECT WORKER_REF_ID, SUM(BONUS_AMOUNT) AS TotalBonus
    FROM Bonus
    GROUP BY WORKER_REF_ID
) AS B_Agg ON B_Agg.WORKER_REF_ID = W.WORKER_ID
WHERE W.DEPT_ID IS NOT NULL;

SELECT WORKER_ID, FIRST_NAME, SALARY, DEPT_ID FROM Worker;

ROLLBACK TRANSACTION;
GO
