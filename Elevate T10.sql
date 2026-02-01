CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary DECIMAL(10,2),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);
INSERT INTO departments VALUES
(1, 'HR', 'Delhi'),
(2, 'IT', 'Bangalore'),
(3, 'Finance', 'Mumbai');

INSERT INTO employees VALUES
(101, 'Amit', 45000, 1),
(102, 'Neha', 60000, 2),
(103, 'Ravi', 75000, 2),
(104, 'Priya', 50000, 3);
SELECT 
    e.emp_id,
    e.emp_name,
    e.salary,
    d.dept_name,
    d.location
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id;
CREATE VIEW emp_dept_view AS
SELECT 
    e.emp_id,
    e.emp_name,
    e.salary,
    d.dept_name,
    d.location
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id;
SELECT * FROM emp_dept_view;
SELECT * 
FROM emp_dept_view
WHERE salary > 50000;
SELECT * 
FROM emp_dept_view
ORDER BY salary DESC;
INSERT INTO emp_dept_view (emp_id, emp_name, salary)
VALUES (105, 'Karan', 55000);
DROP VIEW IF EXISTS emp_dept_view;
CREATE VIEW emp_dept_view AS
SELECT 
    e.emp_id,
    e.emp_name,
    e.salary,
    d.dept_name
FROM employees e
JOIN departments d
ON e.dept_id = d.dept_id;
