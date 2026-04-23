CREATE DATABASE ktra;
USE ktra;

-- Câu 1: Thiết kế CSDL
CREATE TABLE Department (
	dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

CREATE TABLE Employee (
	emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(100) NOT NULL,
    gender INT DEFAULT 1,
    birth_date DATE,
    salary DECIMAL(10,2) CHECK (salary > 0),
    dept_id INT NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id) ON UPDATE CASCADE
);

CREATE TABLE Project (
	project_id INT PRIMARY KEY AUTO_INCREMENT,
    project_name VARCHAR(150) NOT NULL,
    emp_id INT NOT NULL,
    FOREIGN KEY (emp_id) REFERENCES Employee(emp_id),
    start_date DATE DEFAULT(CURRENT_DATE),
    end_date DATE
);

-- Câu 2: Thay đổi cấu trúc bảng
ALTER TABLE Employee
ADD email VARCHAR(100) UNIQUE;

ALTER TABLE Project
MODIFY COLUMN project_name VARCHAR(200);

ALTER TABLE Project
ADD CONSTRAINT chk_project_date CHECK (end_date >= start_date);

-- Câu 3: Thêm mới dữ liệu
-- 1. Thêm mới dữ liệu
INSERT INTO Department (dept_id, dept_name, location) 
VALUES
	(1, 'IT', 'Ha Noi'),
	(2, 'HR', 'HCM'),
	(3, 'Marketing', 'Da Nang');
    
INSERT INTO Employee (emp_id, emp_name, gender, birth_date, salary, dept_id, email) 
VALUES
	(1, 'Nguyen Van A', 1, '1990-01-15', 1500, 1, 'a@gmail.com'),
	(2, 'Tran Thị B', 0, '1995-05-20', 1200, 1, 'b@gmail.com'),
	(3, 'Le Minh C', 1, '1988-10-10', 2000, 2, 'c@gmail.com'),
	(4, 'Pham Thi D', 0, '1992-12-05', 1800, 3, 'd@gmail.com');

INSERT INTO Project (project_id, project_name, emp_id, start_date, end_date) 
VALUES
	(101, 'Website Redesign', 1, '2024-01-01', '2024-06-01'),
	(102, 'Recruitment System', 3, '2024-02-01', '2024-08-01'),
	(103, 'Marketing Campaign', 4, '2024-03-01', NULL);

-- 2. Cập nhật dữ liệu
UPDATE Employee
SET salary = salary + 200
WHERE dept_id = 1;

UPDATE Project 
SET end_date = '2024-12-31'
WHERE end_date IS NULL;

-- 3. Xóa dữ liệu
DELETE FROM Project 
WHERE start_date < '2024-02-01';

-- Câu 4. Truy vấn dữ liệu nâng cao
-- 1. CASE & AS
SELECT emp_name, email, 
    CASE 
        WHEN gender = 1 THEN 'Nam'
        WHEN gender = 0 THEN 'Nữ'
        ELSE 'Khác' 
    END AS gender_name
FROM Employee;

-- 2. Hàm hệ thống
SELECT UPPER(emp_name) AS emp_name_uppercase, TIMESTAMPDIFF(YEAR, birth_date, CURDATE()) AS age
FROM Employee; 

-- 3. INNER JOIN
SELECT e.emp_name, e.salary, d.dept_name
FROM Employee e
INNER JOIN Department d ON e.dept_id = d.dept_id;

-- 4. ORDER BY & LIMIT 
SELECT emp_name, MAX(salary) as highest_salary
FROM Employee 
GROUP BY emp_name
ORDER BY highest_salary DESC
LIMIT 2;

-- 5. GROUP BY & HAVING
SELECT d.dept_name, COUNT(e.emp_id) AS total_employees
FROM Department d
JOIN Employee e ON d.dept_id = e.dept_id
GROUP BY d.dept_name
HAVING COUNT(e.emp_id) >= 2;

-- 6. SCALAR SUBQUERY
SELECT emp_name, salary
FROM Employee
WHERE salary > (SELECT AVG(salary) FROM Employee)



     
