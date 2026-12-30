-- 1 <p>Write 'make_fest_seed.py' with `random.seed(42)` to create 'fest_seed.sql' for a fictional college fest: students (60 rows: student_id, student_name, branch, year, referred_by), events (8 rows: event_id, event_name, fee_inr, hall) and registrations (200 rows: reg_id, student_id, event_id, reg_date). Registrations use only students 1 to 50 and events 1 to 6, with no repeated student and event pair. Set referred_by to a lower student_id for about 25 students and NULL for the rest. Load it into a new database 'fest_db'.</p>
CREATE DATABASE fest_db;
USE fest_db;
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    branch VARCHAR(50),
    year INT,
    referred_by INT NULL,
    FOREIGN KEY (referred_by) REFERENCES students(student_id));
    
    CREATE TABLE events (
    event_id INT PRIMARY KEY,
    event_name VARCHAR(100),
    fee_inr DECIMAL(10,2),
    hall VARCHAR(50)
);
CREATE TABLE registrations (
    reg_id INT PRIMARY KEY,
    student_id INT,
    event_id INT,
    reg_date DATE,

    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (event_id) REFERENCES events(event_id),

    UNIQUE (student_id, event_id)
);
INSERT INTO events VALUES
(1, 'Dance Competition', 200, 'Hall A'),
(2, 'Singing Competition', 150, 'Hall B'),
(3, 'Coding Challenge', 100, 'Lab 1'),
(4, 'Quiz Competition', 100, 'Hall C'),
(5, 'Photography', 250, 'Hall D'),
(6, 'Drama Competition', 200, 'Auditorium'),
(7, 'Art Competition', 100, 'Hall E'),
(8, 'Fashion Show', 300, 'Auditorium');

INSERT INTO students VALUES
(1, 'Aarav', 'CSE', 1, NULL),
(2, 'Priya', 'IT', 2, 1),
(3, 'Rahul', 'MATH', 1, NULL),
(4, 'Sneha', 'CSE', 3, 2),
(5, 'Amit', 'IT', 2, NULL),
(6, 'Neha', 'ECE', 1, 3),
(7, 'Rohan', 'CSE', 2, NULL),
(8, 'Anjali', 'MATH', 3, 4),
(9, 'Vikas', 'IT', 1, NULL),
(10, 'Pooja', 'ECE', 2, 5);

INSERT INTO registrations VALUES
(1, 1, 1, '2026-01-01'),
(2, 1, 2, '2026-01-02'),
(3, 1, 3, '2026-01-03'),
(4, 1, 4, '2026-01-04'),
(5, 2, 1, '2026-01-05'),
(6, 2, 2, '2026-01-06'),
(7, 2, 3, '2026-01-07'),
(8, 2, 4, '2026-01-08'),
(9, 3, 1, '2026-01-09'),
(10, 3, 2, '2026-01-10');

SELECT * FROM students;
SELECT COUNT(*) FROM students;

SELECT COUNT(*) AS total_students
FROM students;
SELECT student_id, student_name
FROM students
ORDER BY student_id;
INSERT INTO students
(student_id, student_name, branch, year, referred_by)
VALUES
(11, 'Karan', 'CSE', 2, NULL),
(12, 'Simran', 'ECE', 4, 5),
(13, 'Arjun', 'IT', 3, NULL),
(14, 'Isha', 'ME', 2, 6),
(15, 'Nikhil', 'CSE', 1, NULL),
(16, 'Riya', 'ECE', 3, 7),
(17, 'Manish', 'IT', 2, NULL),
(18, 'Kavya', 'ME', 4, 8),
(19, 'Sahil', 'CSE', 3, NULL),
(20, 'Meera', 'ECE', 1, 9),
(21, 'Varun', 'IT', 4, NULL),
(22, 'Aditi', 'ME', 2, 10),
(23, 'Dev', 'CSE', 1, NULL),
(24, 'Naina', 'ECE', 3, 11),
(25, 'Yash', 'IT', 2, NULL),
(26, 'Tanya', 'ME', 4, 12),
(27, 'Rajat', 'CSE', 3, NULL),
(28, 'Diya', 'ECE', 1, 13),
(29, 'Mohit', 'IT', 4, NULL),
(30, 'Sana', 'ME', 2, 14),
(31, 'Aditya', 'CSE', 1, NULL),
(32, 'Muskan', 'ECE', 3, 15),
(33, 'Harsh', 'IT', 2, NULL),
(34, 'Jiya', 'ME', 4, 16),
(35, 'Akash', 'CSE', 3, NULL),
(36, 'Ritu', 'ECE', 1, 17),
(37, 'Naman', 'IT', 4, NULL),
(38, 'Palak', 'ME', 2, 18),
(39, 'Aman', 'CSE', 1, NULL),
(40, 'Shreya', 'ECE', 3, 19),
(41, 'Gaurav', 'IT', 2, NULL),
(42, 'Ira', 'ME', 4, 20),
(43, 'Suresh', 'CSE', 3, NULL),
(44, 'Kriti', 'ECE', 1, 21),
(45, 'Varsha', 'IT', 4, NULL),
(46, 'Parth', 'ME', 2, 22),
(47, 'Rakesh', 'CSE', 1, NULL),
(48, 'Mahi', 'ECE', 3, 23),
(49, 'Abhay', 'IT', 2, NULL),
(50, 'Nidhi', 'ME', 4, 24),
(51, 'Ayesha', 'CSE', 3, NULL),
(52, 'Kabir', 'ECE', 1, 25),
(53, 'Tanvi', 'IT', 2, NULL),
(54, 'Dhruv', 'ME', 4, 26),
(55, 'Sakshi', 'CSE', 3, NULL),
(56, 'Om', 'ECE', 1, 27),
(57, 'Pritam', 'IT', 2, NULL),
(58, 'Aarohi', 'ME', 4, 28),
(59, 'Ravi', 'CSE', 3, NULL),
(60, 'Kajal', 'ECE', 1, 29);

INSERT INTO registrations
(reg_id, student_id, event_id, reg_date)
SELECT
    1000 + ROW_NUMBER() OVER (ORDER BY s.student_id, e.event_id),
    s.student_id,
    e.event_id,
    DATE_ADD('2026-01-01',
        INTERVAL MOD(s.student_id * 7 + e.event_id * 3, 90) DAY)
FROM students s
CROSS JOIN events e
WHERE s.student_id BETWEEN 1 AND 50
  AND e.event_id BETWEEN 1 AND 6
  AND NOT EXISTS (
      SELECT 1
      FROM registrations r
      WHERE r.student_id = s.student_id
        AND r.event_id = e.event_id
  )
LIMIT 190;


-- 1. Students count
SELECT COUNT(*) AS total_students
FROM students;

-- 2. Events count
SELECT COUNT(*) AS total_events
FROM events;

-- 3. Registrations count
SELECT COUNT(*) AS total_registrations
FROM registrations;

SELECT
    r.reg_id,
    s.student_name,
    e.event_name,
    r.reg_date
FROM registrations r

INNER JOIN students s
ON r.student_id = s.student_id

INNER JOIN events e
ON r.event_id = e.event_id;

SELECT r.reg_id, s.student_name, e.event_name, r.reg_date;
USE fest_db;

SELECT *
FROM registrations
LIMIT 5;

SELECT *
FROM registrations r
JOIN students s
ON r.student_id = s.student_id
LIMIT 5;

SELECT *
FROM registrations;

SELECT
    registrations.reg_id,
    students.student_name,
    registrations.student_id
FROM registrations
INNER JOIN students
ON registrations.student_id = students.student_id;

SELECT
    registrations.reg_id,
    students.student_name,
    events.event_name,
    registrations.reg_date
FROM registrations
INNER JOIN students
ON registrations.student_id = students.student_id
INNER JOIN events
ON registrations.event_id = events.event_id;

SELECT
    events.event_name,
    COUNT(registrations.reg_id) AS total_registrations
FROM events
INNER JOIN registrations
ON events.event_id = registrations.event_id
GROUP BY events.event_name;

SELECT branch, COUNT(*) AS total_students
FROM students
GROUP BY branch;

SELECT
    (SELECT COUNT(*) FROM students) AS students,
    (SELECT COUNT(*) FROM events) AS events,
    (SELECT COUNT(*) FROM registrations) AS registrations;
    

/*<p>Write an INNER JOIN query in 'fest_joins_part1.sql' that lists reg_id, student_name, event_name, fee_inr and reg_date by joining registrations to students and events on their key columns. Run it and confirm it returns exactly 200 rows. Hint: Give the tables short aliases (`r`, `s`, `e`) and write conditions such as `ON r.student_id = s.student_id`.</p>
*/
USE fest_db;

SELECT
    r.reg_id,
    s.student_name,
    e.event_name,
    e.fee_inr,
    r.reg_date
FROM registrations AS r
INNER JOIN students AS s
    ON r.student_id = s.student_id
INNER JOIN events AS e
    ON r.event_id = e.event_id;
 
/*<p>Add a LEFT JOIN query to 'fest_joins_part1.sql' that starts from students, joins registrations, and keeps only students with no registration (`reg_id IS NULL`). Confirm it returns exactly 10 rows, students 51 to 60. Constraint: Do not use a subquery; subqueries are taught later.</p>
*/
SELECT
    s.student_id,
    s.student_name,
    r.reg_id
FROM students AS s
LEFT JOIN registrations AS r
    ON s.student_id = r.student_id
WHERE r.reg_id IS NULL;

/*<p>Finish 'fest_joins_part1.sql' with a RIGHT JOIN query that starts from registrations, keeps every event, and returns only events nobody registered for. Confirm it returns exactly 2 rows (events 7 and 8), then run the whole file top to bottom. Hint: With a RIGHT JOIN, the table written after JOIN keeps all of its rows.</p>*/
SELECT
    e.event_id,
    e.event_name,
    r.reg_id
FROM registrations AS r
RIGHT JOIN events AS e
    ON r.event_id = e.event_id
WHERE r.reg_id IS NULL;