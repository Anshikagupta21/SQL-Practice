-- SQL Practice Project: Student Management System
-- Topics: CREATE, INSERT, SELECT, WHERE, ORDER BY,
-- Aggregate Functions, GROUP BY, HAVING, JOINS, Subqueries

-- 1. Create tables
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    age INT,
    department_id INT,
    marks INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- 2. Insert department data
INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Electronics'),
(3, 'Mechanical');

-- 3. Insert student data
INSERT INTO Students VALUES
(101, 'Aarav', 20, 1, 85),
(102, 'Priya', 21, 2, 92),
(103, 'Rahul', 19, 1, 78),
(104, 'Neha', 20, 3, 88),
(105, 'Aman', 22, 2, 67),
(106, 'Sneha', 21, 1, 95);

-- 4. Display all students
SELECT * FROM Students;

-- 5. Students scoring more than 80
SELECT student_name, marks
FROM Students
WHERE marks > 80;

-- 6. Sort students by marks in descending order
SELECT student_name, marks
FROM Students
ORDER BY marks DESC;

-- 7. Count total students
SELECT COUNT(*) AS total_students
FROM Students;

-- 8. Calculate average marks
SELECT AVG(marks) AS average_marks
FROM Students;

-- 9. Department-wise average marks
SELECT department_id, AVG(marks) AS average_marks
FROM Students
GROUP BY department_id;

-- 10. Departments having average marks above 80
SELECT department_id, AVG(marks) AS average_marks
FROM Students
GROUP BY department_id
HAVING AVG(marks) > 80;

-- 11. JOIN students with departments
SELECT s.student_name, d.department_name, s.marks
FROM Students s
INNER JOIN Departments d
ON s.department_id = d.department_id;

-- 12. Find the student with the highest marks
SELECT student_name, marks
FROM Students
WHERE marks = (SELECT MAX(marks) FROM Students);

-- 13. Students scoring above average
SELECT student_name, marks
FROM Students
WHERE marks > (SELECT AVG(marks) FROM Students);

-- 14. Update a student's marks
UPDATE Students
SET marks = 90
WHERE student_id = 101;

-- 15. Delete a student record (example)
-- Uncomment only if you want to execute:
-- DELETE FROM Students WHERE student_id = 106;
