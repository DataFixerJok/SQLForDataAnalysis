-- 1.selecting all the columns from the table
SELECT *
FROM students;
-- 2. Select full_name and course columns
SELECT full_name, course
FROM students
-- 3.Retrieve a list of unique courses
SELECT DISTINCT course
FROM students;
-- 4.Rename full_name as "FULL NAME"
SELECT full_name AS "FULL NAME"
FROM students;
-- 5.concatenate full_name and course as "Student_Details"
SELECT CONCAT(FULL_NAME, " - ", course) AS student_Details
FROM stydents;

