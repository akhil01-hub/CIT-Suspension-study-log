-- semesters: Fall 2022 through Spring 2024
INSERT INTO Semesters (term, year) VALUES
    ('Fall',   2022),
    ('Spring', 2023),
    ('Summer', 2023),
    ('Fall',   2023),
    ('Spring', 2024);

INSERT INTO Courses (code, title, credits, department) VALUES
    ('ISTE101',  'Intro to HTML/CSS',      3, 'Computer Science'),
    ('ISTE201',  'Data Structures',           3, 'Computer Science'),
    ('CSEC301',  'Algorithms',                3, 'Computer Science'),
    ('CSEC401',  'Machine Learning',          3, 'Computer Science'),
    ('MATH101','Calculus I',                4, 'Mathematics'),
    ('MATH201','Linear Algebra',            3, 'Mathematics'),
    ('STAT101','Probability & Statistics',  3, 'Mathematics'),
    ('NSSA101', 'Intro to Networking',         2, 'English'),
    ('NSSA241', 'Routing and Task Automation',        3, 'Business'),
    ('UWRT150', 'Project Management',        3, 'Business');

INSERT INTO Students (first_name, last_name, email, major, enroll_year) VALUES
    ('Alice',   'Johnson',  'alice.johnson@rit.edu',   'Computer Science', 2022),
    ('Bob',     'Smith',    'bob.smith@rit.edu',       'Computer Science', 2022),
    ('Carol',   'White',    'carol.white@rit.edu',     'Mathematics',      2022),
    ('David',   'Brown',    'david.brown@rit.edu',     'Business',         2022),
    ('Eva',     'Martinez', 'eva.martinez@rit.edu',    'Computer Science', 2022),
    ('Frank',   'Lee',      'frank.lee@rit.edu',       'Mathematics',      2023),
    ('Grace',   'Kim',      'grace.kim@rit.edu',       'Business',         2022),
    ('Henry',   'Davis',    'henry.davis@rit.edu',     'Computer Science', 2023),
    ('Iris',    'Wilson',   'iris.wilson@rit.edu',     'English',          2022),
    ('James',   'Taylor',   'james.taylor@rit.edu',    'Computer Science', 2022),
    ('Karen',   'Anderson', 'karen.anderson@rit.edu',  'Mathematics',      2023),
    ('Leo',     'Thomas',   'leo.thomas@rit.edu',      'Business',         2022),
    ('Mia',     'Jackson',  'mia.jackson@rit.edu',     'Computer Science', 2023),
    ('Nathan',  'Harris',   'nathan.harris@rit.edu',   'Mathematics',      2022),
    ('Olivia',  'Martin',   'olivia.martin@rit.edu',   'English',          2023),
    ('Paul',    'Garcia',   'paul.garcia@rit.edu',     'Business',         2022),
    ('Quinn',   'Martinez', 'quinn.martinez@rit.edu',  'Computer Science', 2023),
    ('Rachel',  'Robinson', 'rachel.robinson@rit.edu', 'Mathematics',      2022),
    ('Sam',     'Clark',    'sam.clark@rit.edu',       'Business',         2023),
    ('Tina',    'Lewis',    'tina.lewis@rit.edu',      'Computer Science', 2022);

-- grade_points: A=4.0 A-=3.7 B+=3.3 B=3.0 B-=2.7 C+=2.3 C=2.0 C-=1.7 D+=1.3 D=1.0 F=0.0

-- Fall 2022
INSERT INTO Enrollments (student_id, course_id, semester_id) VALUES
    (1,  1, 1),(1,  5, 1),
    (2,  1, 1),(2,  5, 1),
    (3,  5, 1),(3,  6, 1),
    (4,  8, 1),(4,  9, 1),
    (5,  1, 1),(5,  8, 1),
    (9,  8, 1),
    (10, 1, 1),(10, 5, 1),
    (12, 9, 1),(12, 8, 1),
    (14, 5, 1),(14, 6, 1),
    (16, 9, 1),(16, 8, 1),
    (18, 5, 1),(18, 6, 1),
    (20, 1, 1),(20, 5, 1);

INSERT INTO Grades (enrollment_id, letter_grade, grade_points) VALUES
    (1,  'A',  4.0),(2,  'B+', 3.3),
    (3,  'C+', 2.3),(4,  'F',  0.0),
    (5,  'A',  4.0),(6,  'A-', 3.7),
    (7,  'B',  3.0),(8,  'A-', 3.7),
    (9,  'B-', 2.7),(10, 'A',  4.0),
    (11, 'A-', 3.7),
    (12, 'B+', 3.3),(13, 'B',  3.0),
    (14, 'C',  2.0),(15, 'B',  3.0),
    (16, 'A',  4.0),(17, 'B+', 3.3),
    (18, 'B',  3.0),(19, 'A-', 3.7),
    (20, 'A',  4.0),(21, 'A',  4.0),
    (22, 'C-', 1.7),(23, 'D',  1.0);

-- Spring 2023
INSERT INTO Enrollments (student_id, course_id, semester_id) VALUES
    (1,  2, 2),(1,  6, 2),
    (2,  2, 2),(2,  6, 2),
    (3,  7, 2),(3,  2, 2),
    (4,  9, 2),(4, 10, 2),
    (5,  2, 2),(5,  7, 2),
    (6,  5, 2),(6,  6, 2),
    (7,  9, 2),(7, 10, 2),
    (8,  1, 2),(8,  5, 2),
    (10, 2, 2),(10, 7, 2),
    (11, 5, 2),(11, 6, 2),
    (13, 1, 2),(13, 5, 2),
    (14, 7, 2),
    (15, 8, 2),
    (16,10, 2),
    (17, 1, 2),(17, 5, 2),
    (18, 7, 2),(18, 2, 2),
    (19, 9, 2),(19,10, 2),
    (20, 2, 2),(20, 6, 2);

INSERT INTO Grades (enrollment_id, letter_grade, grade_points) VALUES
    (24, 'A',  4.0),(25, 'A',  4.0),
    (26, 'C',  2.0),(27, 'D+', 1.3),
    (28, 'A-', 3.7),(29, 'B+', 3.3),
    (30, 'B+', 3.3),(31, 'B',  3.0),
    (32, 'B+', 3.3),(33, 'A-', 3.7),
    (34, 'B',  3.0),(35, 'B+', 3.3),
    (36, 'A-', 3.7),(37, 'A',  4.0),
    (38, 'B-', 2.7),(39, 'D',  1.0),
    (40, 'B',  3.0),(41, 'B-', 2.7),
    (42, 'A',  4.0),(43, 'A-', 3.7),
    (44, 'B+', 3.3),(45, 'B',  3.0),
    (46, 'A',  4.0),
    (47, 'B+', 3.3),
    (48, 'A-', 3.7),
    (49, 'C+', 2.3),(50, 'D+', 1.3),
    (51, 'A',  4.0),(52, 'A-', 3.7),
    (53, 'B-', 2.7),(54, 'B',  3.0),
    (55, 'B',  3.0),(56, 'C+', 2.3);

-- Summer 2023 (lighter load)
INSERT INTO Enrollments (student_id, course_id, semester_id) VALUES
    (1,  3, 3),
    (2,  3, 3),
    (5,  3, 3),
    (6,  7, 3),
    (7,  8, 3),
    (10, 3, 3),
    (12,10, 3),
    (16, 9, 3),
    (18, 3, 3),
    (20, 3, 3);

INSERT INTO Grades (enrollment_id, letter_grade, grade_points) VALUES
    (57, 'A-', 3.7),
    (58, 'D',  1.0),
    (59, 'B+', 3.3),
    (60, 'A-', 3.7),
    (61, 'A',  4.0),
    (62, 'D+', 1.3),
    (63, 'B+', 3.3),
    (64, 'A',  4.0),
    (65, 'A',  4.0),
    (66, 'D',  1.0);

-- Fall 2023
INSERT INTO Enrollments (student_id, course_id, semester_id) VALUES
    (1,  4, 4),(1,  7, 4),
    (2,  7, 4),(2,  9, 4),
    (3,  3, 4),(3,  4, 4),
    (4, 10, 4),(4,  9, 4),
    (5,  4, 4),(5,  6, 4),
    (6,  2, 4),(6,  3, 4),
    (7,  9, 4),(7, 10, 4),
    (8,  2, 4),(8,  6, 4),
    (10, 4, 4),(10, 6, 4),
    (11, 2, 4),(11, 7, 4),
    (12, 4, 4),(12, 9, 4),
    (13, 2, 4),(13, 6, 4),
    (14, 4, 4),
    (15, 8, 4),(15, 9, 4),
    (16,10, 4),
    (17, 2, 4),(17, 5, 4),
    (18, 4, 4),(18, 7, 4),
    (19, 9, 4),(19,10, 4),
    (20, 4, 4),(20, 7, 4);

INSERT INTO Grades (enrollment_id, letter_grade, grade_points) VALUES
    (67, 'A',  4.0),(68, 'A',  4.0),
    (69, 'C+', 2.3),(70, 'C-', 1.7),
    (71, 'A-', 3.7),(72, 'B+', 3.3),
    (73, 'A-', 3.7),(74, 'A',  4.0),
    (75, 'A',  4.0),(76, 'A-', 3.7),
    (77, 'B+', 3.3),(78, 'A-', 3.7),
    (79, 'A',  4.0),(80, 'A',  4.0),
    (81, 'B',  3.0),(82, 'B+', 3.3),
    (83, 'B+', 3.3),(84, 'B',  3.0),
    (85, 'A-', 3.7),(86, 'A',  4.0),
    (87, 'B',  3.0),(88, 'B-', 2.7),
    (89, 'B+', 3.3),(90, 'A-', 3.7),
    (91, 'A',  4.0),
    (92, 'B+', 3.3),(93, 'B',  3.0),
    (94, 'A',  4.0),
    (95, 'B+', 3.3),(96, 'B',  3.0),
    (97, 'A',  4.0),(98, 'A',  4.0),
    (99, 'A-', 3.7),(100,'A',  4.0),
    (101,'B+', 3.3),(102,'B+', 3.3);

-- Spring 2024
INSERT INTO Enrollments (student_id, course_id, semester_id) VALUES
    (1,  9, 5),(1, 10, 5),
    (2,  4, 5),(2,  3, 5),
    (3,  9, 5),(3, 10, 5),
    (4,  4, 5),
    (5,  9, 5),(5, 10, 5),
    (6,  4, 5),(6,  9, 5),
    (7,  4, 5),
    (8,  3, 5),(8,  7, 5),
    (10, 9, 5),(10,10, 5),
    (11, 3, 5),(11, 4, 5),
    (13, 3, 5),(13, 7, 5),
    (14, 9, 5),
    (15, 9, 5),(15,10, 5),
    (16, 4, 5),(16, 3, 5),
    (17, 3, 5),(17, 7, 5),
    (18, 9, 5),(18,10, 5),
    (19, 4, 5),(19, 3, 5),
    (20, 9, 5),(20,10, 5);

INSERT INTO Grades (enrollment_id, letter_grade, grade_points) VALUES
    (103,'A',  4.0),(104,'A-', 3.7),
    (105,'C',  2.0),(106,'C+', 2.3),
    (107,'A',  4.0),(108,'A',  4.0),
    (109,'B+', 3.3),
    (110,'A',  4.0),(111,'A',  4.0),
    (112,'A-', 3.7),(113,'B+', 3.3),
    (114,'A',  4.0),
    (115,'D+', 1.3),(116,'B+', 3.3),
    (117,'B+', 3.3),(118,'A-', 3.7),
    (119,'A',  4.0),(120,'A',  4.0),
    (121,'A-', 3.7),(122,'B+', 3.3),
    (123,'A',  4.0),
    (124,'B+', 3.3),(125,'A-', 3.7),
    (126,'B',  3.0),(127,'C-', 1.7),
    (128,'F',  0.0),(129,'B',  3.0),
    (130,'A',  4.0),(131,'A',  4.0),
    (132,'B+', 3.3),(133,'B+', 3.3),
    (134,'B+', 3.3),(135,'A-', 3.7);
