create database t;
use t ;
CREATE TABLE Courses (
    id INT PRIMARY KEY,
    name VARCHAR(50)
);
CREATE TABLE Enrollments (
    enroll_id INT PRIMARY KEY,
    course_id INT -- Cho phép NULL để giả lập dữ liệu lỗi
);
INSERT INTO Courses VALUES (1, 'SQL Cơ bản');
INSERT INTO Courses VALUES (2, 'Python cho Data');
INSERT INTO Courses VALUES (3, 'React JS');
INSERT INTO Courses VALUES (4, 'Thiết kế UI/UX');
INSERT INTO Enrollments VALUES (101, 1); 
INSERT INTO Enrollments VALUES (102, 2); 
INSERT INTO Enrollments VALUES (103, NULL); -- DÒNG LỖI MẠNG (NULL)
SELECT c.* FROM Courses c
-- sua thanh not exists 
WHERE NOT EXISTS (
    SELECT 1 
    FROM Enrollments e 
    WHERE e.course_id = c.id
);
