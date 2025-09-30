
-- Task 6: Subqueries and Nested Queries 

-- 1. Scalar Subquery in SELECT
-- Show each employee with the highest salary in their department
SELECT 
    Emp_Name,
    Department,
    Salary,
    (SELECT MAX(Salary) 
     FROM EMPLOYEE_DATA e2 
     WHERE e2.Department = e1.Department) AS MaxDeptSalary
FROM EMPLOYEE_DATA e1;

-- 2. Subquery in WHERE with IN
-- Find employees who work in departments where average salary > 60000
SELECT Emp_Name, Department, Salary
FROM EMPLOYEE_DATA
WHERE Department IN (
    SELECT Department 
    FROM EMPLOYEE_DATA
    GROUP BY Department
    HAVING AVG(Salary) > 60000
);

-- 3. EXISTS Subquery
-- Get employees who have at least one colleague in the same department
SELECT Emp_Name, Department
FROM EMPLOYEE_DATA e1
WHERE EXISTS (
    SELECT 1
    FROM EMPLOYEE_DATA e2
    WHERE e1.Department = e2.Department 
      AND e1.Emp_ID <> e2.Emp_ID
);

-- 4. Correlated Subquery
-- Find employees earning above average salary of their department
SELECT Emp_Name, Department, Salary
FROM EMPLOYEE_DATA e1
WHERE Salary > (
    SELECT AVG(Salary)
    FROM EMPLOYEE_DATA e2
    WHERE e1.Department = e2.Department
);

-- 5. Subquery in FROM (Derived Table)
-- Get department wise average salary using derived table
SELECT Department, Avg_Salary
FROM (
    SELECT Department, AVG(Salary) AS Avg_Salary
    FROM EMPLOYEE_DATA
    GROUP BY Department
) AS DeptAvg;

