PRAGMA foreign_keys = ON;

SELECT * FROM courses ORDER BY course_id;

SELECT * FROM students ORDER BY id;

SELECT * FROM students WHERE age > 20 ORDER BY age DESC, id;

SELECT s.name AS student_name, c.course_name
FROM students s
JOIN courses c ON s.course_id = c.course_id
ORDER BY s.id;

SELECT c.course_name, COUNT(s.id) AS student_count
FROM courses c
LEFT JOIN students s ON c.course_id = s.course_id
GROUP BY c.course_id, c.course_name
ORDER BY c.course_id;

UPDATE students
SET age = 20
WHERE id = 1;

SELECT * FROM students WHERE id = 1;

UPDATE students
SET course_id = 3
WHERE id = 2;

SELECT s.id, s.name AS student_name, s.age, c.course_name
FROM students s
JOIN courses c ON s.course_id = c.course_id
WHERE s.id = 2;

DELETE FROM students
WHERE id = 5;

SELECT s.id, s.name AS student_name, s.email, s.age, c.course_name
FROM students s
JOIN courses c ON s.course_id = c.course_id
ORDER BY s.id;
