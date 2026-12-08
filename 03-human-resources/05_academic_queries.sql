-- Контрольная работа № 2. Вариант C. Фрагмент БД отдела кадров.

-- № 1. Создание и заполнение таблиц (отношений).




-- Проверка данных
SELECT * FROM Departments;










-- Проверка данных
SELECT * FROM Employees;





-- Проверка данных
SELECT * FROM Children ORDER BY child_id;




-- № 2. Выборка данных.

-- Сотрудники, имеющие детей в возрасте от 3 до 12 лет включительно
SELECT Employees.full_name,
       Children.child_name,
       TRUNC(MONTHS_BETWEEN(SYSDATE, Children.birth_date) / 12) AS child_age
FROM Employees, Children
WHERE Employees.emp_id = Children.emp_id
AND TRUNC(MONTHS_BETWEEN(SYSDATE, Children.birth_date) / 12)
    BETWEEN 3 AND 12
ORDER BY Employees.full_name, Children.child_name;



-- Отделы, в которых нет сотрудников
SELECT dept_id, dept_name
FROM Departments
WHERE dept_id NOT IN 
(
    SELECT dept_id
    FROM Employees
)
ORDER BY dept_id;



-- Количество сотрудников с разными уровнями образования
SELECT education,
       COUNT(*) AS employee_count
FROM Employees
GROUP BY education;





-- № 3. Работа с представлениями.

--Отделы и сотрудники 
CREATE OR REPLACE VIEW DepartmentEmployees AS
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



-- Проверка данных
SELECT *
FROM DepartmentEmployees
ORDER BY emp_id;



-- Бездетные сотрудники
CREATE OR REPLACE VIEW ChildlessEmployees AS
SELECT *
FROM Employees
WHERE emp_id NOT IN (
    SELECT emp_id
    FROM Children
);



-- Проверка данных
SELECT *
FROM ChildlessEmployees
ORDER BY emp_id;



-- Образовательный уровень сотрудников
CREATE OR REPLACE VIEW EducationLevels AS
SELECT education,
       SUM(CASE WHEN gender = 'М' THEN 1 ELSE 0 END) AS men_count,
       SUM(CASE WHEN gender = 'Ж' THEN 1 ELSE 0 END) AS women_count
FROM Employees
GROUP BY education;



-- Проверка данных 
SELECT *
FROM EducationLevels
ORDER BY education;
