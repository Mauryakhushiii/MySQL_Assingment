/*<p>Generate three pandas DataFrames for a coaching class you name yourself in a notebook named 'coaching_tables.ipynb', using `np.random.seed(42)`: students (40 rows: student_id 1 to 40, name Student_01 to Student_40, batch_id 1 to 5, fee_paid_inr 5000 to 20000), batches (5 rows: batch_id, subject, teacher_name) and exam_marks (120 rows: mark_id, student_id, marks 0 to 100). Save them as 'students.csv', 'batches.csv' and 'exam_marks.csv'. Constraint: Use lowercase column names with underscores only, so they would be valid unquoted names in MySQL and PostgreSQL.</p>
*/
CREATE DATABASE brightpath_data_academy;
USE brightpath_data_academy;

CREATE TABLE batches (
    batch_id INT PRIMARY KEY,
    subject VARCHAR(100),
    teacher_name VARCHAR(100)
);
INSERT INTO batches (batch_id, subject, teacher_name)
VALUES
(1, 'Python', 'Aarav Sharma'),
(2, 'SQL', 'Neha Patel'),
(3, 'Statistics', 'Rohan Mehta'),
(4, 'Power BI', 'Priya Shah'),
(5, 'Machine Learning', 'Kavita Singh');

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    batch_id INT,
    fee_paid_inr INT,
    FOREIGN KEY (batch_id)
        REFERENCES batches(batch_id)
);

INSERT INTO students
(student_id, name, batch_id, fee_paid_inr)
VALUES
(1, 'Student_01', 4, 15450),
(2, 'Student_02', 5, 13891),
(3, 'Student_03', 3, 14734),
(4, 'Student_04', 5, 14326),
(5, 'Student_05', 5, 15237),
(6, 'Student_06', 2, 11979),
(7, 'Student_07', 3, 10191),
(8, 'Student_08', 3, 14673),
(9, 'Student_09', 3, 16343),
(10, 'Student_10', 5, 18038),
(11, 'Student_11', 4, 16005),
(12, 'Student_12', 3, 10627),
(13, 'Student_13', 5, 11075),
(14, 'Student_14', 2, 11006),
(15, 'Student_15', 4, 14866),
(16, 'Student_16', 2, 19210),
(17, 'Student_17', 4, 18284),
(18, 'Student_18', 5, 14005),
(19, 'Student_19', 1, 19284),
(20, 'Student_20', 4, 19555),
(21, 'Student_21', 2, 15134),
(22, 'Student_22', 5, 18713),
(23, 'Student_23', 4, 13222),
(24, 'Student_24', 1, 11048),
(25, 'Student_25', 1, 16913),
(26, 'Student_26', 3, 18006),
(27, 'Student_27', 3, 18041),
(28, 'Student_28', 2, 10005),
(29, 'Student_29', 4, 17355),
(30, 'Student_30', 4, 12461),
(31, 'Student_31', 3, 11755),
(32, 'Student_32', 4, 11097),
(33, 'Student_33', 4, 12898),
(34, 'Student_34', 1, 15427),
(35, 'Student_35', 3, 10260),
(36, 'Student_36', 2, 16547),
(37, 'Student_37', 3, 15115),
(38, 'Student_38', 1, 18439),
(39, 'Student_39', 4, 16198),
(40, 'Student_40', 2, 14655);


CREATE TABLE exam_marks (
    mark_id INT PRIMARY KEY,
    student_id INT,
    marks INT,
    FOREIGN KEY (student_id)
        REFERENCES students(student_id)
);

INSERT INTO exam_marks (mark_id, student_id, marks)
VALUES
(1, 36, 18),
(2, 14, 1),
(3, 31, 52),
(4, 15, 43),
(5, 8, 89),
(6, 14, 31),
(7, 23, 69),
(8, 40, 31),
(9, 21, 67),
(10, 16, 54),
(11, 18, 74),
(12, 24, 55),
(13, 26, 16),
(14, 25, 37),
(15, 29, 23),
(16, 15, 68),
(17, 1, 97),
(18, 25, 69),
(19, 7, 85),
(20, 9, 10),
(21, 24, 15),
(22, 1, 96),
(23, 8, 72),
(24, 24, 58),
(25, 11, 69),
(26, 17, 79),
(27, 8, 92),
(28, 35, 2),
(29, 35, 19),
(30, 33, 58),
(31, 5, 35),
(32, 39, 18),
(33, 28, 89),
(34, 7, 66),
(35, 9, 18),
(36, 8, 19),
(37, 12, 95),
(38, 34, 70),
(39, 33, 51),
(40, 23, 32),
(41, 24, 39),
(42, 37, 38),
(43, 35, 81),
(44, 40, 0),
(45, 22, 10),
(46, 27, 91),
(47, 35, 56),
(48, 1, 88),
(49, 35, 49),
(50, 37, 22),
(51, 14, 30),
(52, 3, 93),
(53, 1, 41),
(54, 5, 98),
(55, 26, 6),
(56, 14, 15),
(57, 39, 89),
(58, 27, 59),
(59, 9, 1),
(60, 15, 0),
(61, 15, 47),
(62, 26, 11),
(63, 13, 68),
(64, 32, 36),
(65, 39, 31),
(66, 32, 8),
(67, 4, 98),
(68, 30, 18),
(69, 37, 47),
(70, 23, 79),
(71, 39, 2),
(72, 15, 19),
(73, 29, 23),
(74, 36, 53),
(75, 13, 32),
(76, 32, 23),
(77, 7, 74),
(78, 22, 71),
(79, 28, 35),
(80, 2, 37),
(81, 6, 83),
(82, 28, 98),
(83, 28, 88),
(84, 20, 98),
(85, 30, 24),
(86, 11, 92),
(87, 28, 17),
(88, 25, 81),
(89, 39, 65),
(90, 33, 53),
(91, 1, 34),
(92, 27, 79),
(93, 13, 60),
(94, 3, 40),
(95, 39, 99),
(96, 6, 32),
(97, 8, 67),
(98, 27, 32),
(99, 9, 13),
(100, 37, 20),
(101, 33, 47),
(102, 24, 19),
(103, 15, 7),
(104, 32, 6),
(105, 32, 66),
(106, 24, 16),
(107, 12, 32),
(108, 39, 47),
(109, 2, 75),
(110, 3, 58),
(111, 37, 85),
(112, 17, 21),
(113, 2, 29),
(114, 2, 37),
(115, 28, 50),
(116, 23, 53),
(117, 37, 7),
(118, 32, 26),
(119, 33, 26),
(120, 1, 97);

-- 1. Total students
SELECT COUNT(*) FROM students;

-- 2. Batch-wise student count
SELECT batch_id, COUNT(*)
FROM students
GROUP BY batch_id;

-- 3. Average marks
SELECT AVG(marks) FROM exam_marks;

-- 4. Student-wise average marks
SELECT student_id, AVG(marks)
FROM exam_marks
GROUP BY student_id;

-- 5. Batch-wise total fees
SELECT batch_id, SUM(fee_paid_inr)
FROM students
GROUP BY batch_id;
USE brightpath_data_academy;

SELECT * FROM batches;
SELECT* FROM students;
SELECT * FROM exam_marks;

/*<p>Build a function `check_keys(students, batches, exam_marks)` in 'coaching_tables.ipynb' that returns three counts: repeated student_id values, students whose batch_id is missing from batches, and exam_marks rows whose student_id is missing from students. Run it on your clean tables to get 0, 0, 0, then on copies with one duplicate student and one exam_marks row with student_id 99 to get 1, 0, 1. Hint: `df['student_id'].duplicated().sum()` counts repeats and `(~df['batch_id'].isin(batches['batch_id'])).sum()` counts orphans.</p>
*/

SELECT student_id, COUNT(*)
FROM students
GROUP BY student_id
HAVING COUNT(*) > 1;

SELECT s.*
FROM students s
LEFT JOIN batches b
ON s.batch_id = b.batch_id
WHERE b.batch_id IS NULL;

SELECT e.*
FROM exam_marks e
LEFT JOIN students s
ON e.student_id = s.student_id
WHERE s.student_id IS NULL;

/*<p>Create 'batch_report' in 'coaching_tables.ipynb' with one row per batch: batch_id, subject, student_count, avg_marks and total_fee_inr. Build it by joining the three tables with `merge()` on their key columns and then using `groupby()`, the way a SQL JOIN with GROUP BY would. Round avg_marks to 1 decimal and save the 5 rows as 'batch_report.csv'. Hint: Merge exam_marks with students first, then bring in batches.</p>
*/

SELECT
    batch_id,
    COUNT(*) AS student_count,
    SUM(fee_paid_inr) AS total_fee_inr
FROM students
GROUP BY batch_id;

SELECT
    s.batch_id,
    ROUND(AVG(e.marks), 1) AS avg_marks
FROM students s
JOIN exam_marks e
ON s.student_id = e.student_id
GROUP BY s.batch_id;
SELECT
    b.batch_id,
    b.subject,
    s.student_count,
    e.avg_marks,
    s.total_fee_inr

FROM batches b

LEFT JOIN
(
    SELECT
        batch_id,
        COUNT(*) AS student_count,
        SUM(fee_paid_inr) AS total_fee_inr
    FROM students
    GROUP BY batch_id
) s
ON b.batch_id = s.batch_id

LEFT JOIN
(
    SELECT
        st.batch_id,
        ROUND(AVG(em.marks), 1) AS avg_marks
    FROM students st
    JOIN exam_marks em
    ON st.student_id = em.student_id
    GROUP BY st.batch_id
) e
ON b.batch_id = e.batch_id;

/*<p>Compare record look-up speed in 'coaching_tables.ipynb': build a DataFrame `marks_big` with 200,000 rows (mark_id 1 to 200000, student_id 1 to 40, marks 0 to 100), find mark_id 150000 100 times with a boolean filter, then 100 times after `set_index('mark_id')` with `.loc`, timing both with `time.perf_counter()`. Print both timings and the speed-up ratio, then run Restart & Run All and submit the notebook.</p>
*/

CREATE TABLE marks_big (
    mark_id INT PRIMARY KEY,
    student_id INT,
    marks INT
);
SET SESSION cte_max_recursion_depth = 200000;

INSERT INTO marks_big
WITH RECURSIVE numbers AS (
    SELECT 1 AS n

    UNION ALL

    SELECT n + 1
    FROM numbers
    WHERE n < 200000
)

SELECT
    n,
    MOD(n - 1, 40) + 1,
    FLOOR(RAND(n + 42) * 101)
FROM numbers;
SELECT COUNT(*)
FROM marks_big;
SELECT *
FROM marks_big
WHERE mark_id = 150000;
CREATE INDEX idx_mark_id
ON marks_big(mark_id);
CREATE TABLE marks_big_test AS
SELECT * FROM marks_big;

SET @start = NOW(6);

SELECT *
FROM marks_big_test
WHERE mark_id = 150000;

SET @filter_time =
TIMESTAMPDIFF(MICROSECOND, @start, NOW(6));
SELECT
    @filter_time AS filter_time_microseconds,
    @index_time AS index_time_microseconds,
    ROUND(@filter_time / NULLIF(@index_time, 0), 2)
    AS speed_up_ratio;