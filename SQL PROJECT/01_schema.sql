-- drop in reverse dependency order
DROP TABLE IF EXISTS Grades;
DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS Semesters;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Students;

CREATE TABLE Students (
    student_id   INTEGER  PRIMARY KEY AUTOINCREMENT,
    first_name   TEXT     NOT NULL,
    last_name    TEXT     NOT NULL,
    email        TEXT     NOT NULL UNIQUE,
    major        TEXT     NOT NULL,
    enroll_year  INTEGER  NOT NULL
);

CREATE TABLE Courses (
    course_id   INTEGER  PRIMARY KEY AUTOINCREMENT,
    code        TEXT     NOT NULL UNIQUE,
    title       TEXT     NOT NULL,
    credits     INTEGER  NOT NULL CHECK (credits BETWEEN 1 AND 4),
    department  TEXT     NOT NULL
);

CREATE TABLE Semesters (
    semester_id  INTEGER  PRIMARY KEY AUTOINCREMENT,
    term         TEXT     NOT NULL CHECK (term IN ('Fall','Spring','Summer')),
    year         INTEGER  NOT NULL,
    UNIQUE (term, year)
);

-- one row per student/course/semester combination
CREATE TABLE Enrollments (
    enrollment_id  INTEGER  PRIMARY KEY AUTOINCREMENT,
    student_id     INTEGER  NOT NULL REFERENCES Students(student_id),
    course_id      INTEGER  NOT NULL REFERENCES Courses(course_id),
    semester_id    INTEGER  NOT NULL REFERENCES Semesters(semester_id),
    UNIQUE (student_id, course_id, semester_id)
);

CREATE TABLE Grades (
    grade_id       INTEGER  PRIMARY KEY AUTOINCREMENT,
    enrollment_id  INTEGER  NOT NULL UNIQUE REFERENCES Enrollments(enrollment_id),
    letter_grade   TEXT     NOT NULL CHECK (letter_grade IN ('A','A-','B+','B','B-','C+','C','C-','D+','D','F')),
    grade_points   REAL     NOT NULL CHECK (grade_points BETWEEN 0.0 AND 4.0)
);
