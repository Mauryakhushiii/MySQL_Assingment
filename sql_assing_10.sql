USE fest_db;
/*<p>Create 'fest_joins_part2.sql' with a SELF JOIN that joins students to itself on referred_by, returning student_name as student and the referrer's name as referred_by_name for every referred student. Run it and confirm the row count equals the number of non-NULL referred_by values. Hint: Use two aliases of the same table, `s` and `ref`. If you missed Session 9, build a students table with 20 rows and a referred_by column first.</p>
*/
SELECT
    s.student_name AS student,
    ref.student_name AS referred_by_name
FROM students AS s
INNER JOIN students AS ref
    ON s.referred_by = ref.student_id
WHERE s.referred_by IS NOT NULL;

SELECT COUNT(*) AS referred_students
FROM students
WHERE referred_by IS NOT NULL;

/*<p>Add a multiple-join query to 'fest_joins_part2.sql' that joins registrations, students, events and a second copy of students for the referrer, returning reg_id, student_name, event_name, fee_inr and referred_by_name for all registrations. Students without a referrer must still appear. Confirm exactly 200 rows. Hint: Use LEFT JOIN for the referrer copy.</p>
*/
SELECT
    r.reg_id
    ,
    s.student_name,
    e.event_name,
    e.fee_inr,
    ref.student_name AS referred_by_name

FROM registrations AS r

INNER JOIN students AS s
    ON r.student_id = s.student_id

INNER JOIN events AS e
    ON r.event_id = e.event_id

LEFT JOIN students AS ref
    ON s.referred_by = ref.student_id;
    
SELECT COUNT(*) AS total_rows
FROM registrations AS r
INNER JOIN students AS s
    ON r.student_id = s.student_id
INNER JOIN events AS e
    ON r.event_id = e.event_id
LEFT JOIN students AS ref
    ON s.referred_by = ref.student_id;

USE fest_db;

SELECT
    events.event_name,
    COUNT(registrations.reg_id) AS total_registrations,
    SUM(events.fee_inr) AS total_revenue
FROM events
INNER JOIN registrations
    ON events.event_id = registrations.event_id
GROUP BY
    events.event_id,
    events.event_name;
    
/*<p>Insert five duplicate registrations (reg_id 201 to 205) that repeat five existing student_id and event_id pairs, then add a query that finds those pairs, showing student_name, event_name and the number of times registered. Confirm exactly 5 rows, each with count 2. Hint: Group by student_id, event_id, student_name and event_name, then filter with `HAVING COUNT(*) > 1`.</p>
*/
    
SHOW INDEX FROM registrations;
SELECT
    s.student_name,
    e.event_name,
    COUNT(*) AS times_registered
FROM registrations AS r
INNER JOIN students AS s
    ON r.student_id = s.student_id
INNER JOIN events AS e
    ON r.event_id = e.event_id
GROUP BY
    r.student_id,
    r.event_id,
    s.student_name,
    e.event_name
HAVING COUNT(*) > 1;

/*<p>Finish 'fest_joins_part2.sql' with a full join of students and registrations that runs on both MySQL and PostgreSQL: a LEFT JOIN and a RIGHT JOIN combined with UNION, selecting student_id, student_name, reg_id and event_id. Confirm 215 rows (205 registrations plus 10 students with none), use ON for every join, list columns instead of `*`, and run the whole file.</p>
*/

USE fest_db;

-- Full Join using LEFT JOIN and RIGHT JOIN

SELECT
    s.student_id,
    s.student_name,
    r.reg_id,
    r.event_id
FROM students AS s
LEFT JOIN registrations AS r
    ON s.student_id = r.student_id

UNION

SELECT
    s.student_id,
    s.student_name,
    r.reg_id,
    r.event_id
FROM students AS s
RIGHT JOIN registrations AS r
    ON s.student_id = r.student_id;