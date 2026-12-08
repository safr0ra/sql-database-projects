CREATE OR REPLACE FORCE EDITIONABLE VIEW "CHILDLESSEMPLOYEES" ("EMP_ID", "FULL_NAME", "GENDER", "BIRTH_DATE", "EDUCATION", "DEPT_ID", "POSITION") AS 
  SELECT "EMP_ID","FULL_NAME","GENDER","BIRTH_DATE","EDUCATION","DEPT_ID","POSITION"
FROM Employees
WHERE emp_id NOT IN (
    SELECT emp_id
    FROM Children
);

CREATE OR REPLACE FORCE EDITIONABLE VIEW "DEPARTMENTEMPLOYEES" ("DEPT_ID", "DEPT_NAME", "EMP_ID", "FULL_NAME", "GENDER", "BIRTH_DATE", "EDUCATION", "POSITION") AS 
  SELECT Departments.dept_id,
       Departments.dept_name,
       Employees.emp_id,
       Employees.full_name,
       Employees.gender,
       Employees.birth_date,
       Employees.education,
       Employees.position
FROM Departments, Employees
WHERE Departments.dept_id = Employees.dept_id;

CREATE OR REPLACE FORCE EDITIONABLE VIEW "EDUCATIONLEVELS" ("EDUCATION", "MEN_COUNT", "WOMEN_COUNT") AS 
  SELECT education,
       SUM(CASE WHEN gender = 'М' THEN 1 ELSE 0 END) AS men_count,
       SUM(CASE WHEN gender = 'Ж' THEN 1 ELSE 0 END) AS women_count
FROM Employees
GROUP BY education;
