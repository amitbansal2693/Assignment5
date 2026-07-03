PRAGMA foreign_keys = ON;

-- Delete students first because students depends on courses.
DELETE FROM students;
DELETE FROM courses;

INSERT INTO courses (course_id, course_name, credits) VALUES
	(1, 'Java Fundamentals', 4),
	(2, 'Database Basics', 3),
	(3, 'Web Development', 5);

INSERT INTO students (id, name, email, age, course_id) VALUES
	(1, 'Aarav Sharma', 'aarav.sharma@example.com', 19, 1),
	(2, 'Mira Patel', 'mira.patel@example.com', 21, 2),
	(3, 'Kabir Singh', 'kabir.singh@example.com', 22, 1),
	(4, 'Isha Gupta', 'isha.gupta@example.com', 18, 3),
	(5, 'Rohan Mehta', 'rohan.mehta@example.com', 24, 2);
