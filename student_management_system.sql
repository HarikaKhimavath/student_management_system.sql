CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    department VARCHAR(50)
);
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50)
);
CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
INSERT INTO students VALUES
(1, 'Arjun', 'CSE'),
(2, 'Suma', 'ECE'),
(3, 'Raju', 'EEE');

INSERT INTO courses VALUES
(101, 'DBMS'),
(102, 'Operating Systems');

INSERT INTO enrollments VALUES
(1, 1, 101, 85),
(2, 1, 102, 78),
(3, 2, 101, 88),
(4, 3, 102, 70);
SELECT s.student_name, c.course_name, e.marks
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;
SELECT c.course_name, AVG(e.marks) AS avg_marks
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_name;
