-- Q1. Which courses had the highest average GPA last semester (Spring 2024)?
SELECT
    c.code,
    c.title,
    c.department,
    COUNT(g.grade_id)             AS students_graded,
    ROUND(AVG(g.grade_points), 2) AS avg_gpa
FROM Courses c
JOIN Enrollments e ON e.course_id    = c.course_id
JOIN Semesters  s ON s.semester_id   = e.semester_id
JOIN Grades     g ON g.enrollment_id = e.enrollment_id
WHERE s.term = 'Spring' AND s.year = 2024
GROUP BY c.course_id
ORDER BY avg_gpa DESC;


-- Q2. Cumulative GPA per student (all-time), ranked
SELECT
    st.student_id,
    st.first_name || ' ' || st.last_name AS student_name,
    st.major,
    COUNT(g.grade_id)             AS courses_completed,
    ROUND(AVG(g.grade_points), 2) AS cumulative_gpa
FROM Students st
JOIN Enrollments e ON e.student_id    = st.student_id
JOIN Grades     g ON g.enrollment_id  = e.enrollment_id
GROUP BY st.student_id
ORDER BY cumulative_gpa DESC;


-- Q3. Students whose GPA improved consecutively across their last 3 semesters
WITH semester_gpa AS (
    SELECT
        st.student_id,
        st.first_name || ' ' || st.last_name AS student_name,
        s.semester_id,
        s.term || ' ' || s.year              AS semester_label,
        ROUND(AVG(g.grade_points), 2)        AS sem_gpa
    FROM Students st
    JOIN Enrollments e ON e.student_id    = st.student_id
    JOIN Semesters  s ON s.semester_id    = e.semester_id
    JOIN Grades     g ON g.enrollment_id  = e.enrollment_id
    GROUP BY st.student_id, s.semester_id
),
ranked AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY student_id ORDER BY semester_id DESC) AS rn
    FROM semester_gpa
),
last3 AS (
    SELECT * FROM ranked WHERE rn <= 3
),
pivoted AS (
    SELECT
        student_id,
        student_name,
        MAX(CASE WHEN rn = 3 THEN sem_gpa END)        AS gpa_oldest,
        MAX(CASE WHEN rn = 3 THEN semester_label END)  AS sem_oldest,
        MAX(CASE WHEN rn = 2 THEN sem_gpa END)        AS gpa_mid,
        MAX(CASE WHEN rn = 2 THEN semester_label END)  AS sem_mid,
        MAX(CASE WHEN rn = 1 THEN sem_gpa END)        AS gpa_latest,
        MAX(CASE WHEN rn = 1 THEN semester_label END)  AS sem_latest,
        COUNT(*) AS sems_with_data
    FROM last3
    GROUP BY student_id, student_name
)
SELECT
    student_name,
    sem_oldest || ': ' || gpa_oldest  AS oldest_semester,
    sem_mid    || ': ' || gpa_mid     AS middle_semester,
    sem_latest || ': ' || gpa_latest  AS latest_semester,
    ROUND(gpa_latest - gpa_oldest, 2) AS total_improvement
FROM pivoted
WHERE sems_with_data = 3
  AND gpa_oldest < gpa_mid
  AND gpa_mid    < gpa_latest
ORDER BY total_improvement DESC;


-- Q4. Courses where more than 30% of students scored below a C (grade_points < 2.0)
SELECT
    c.code,
    c.title,
    c.department,
    COUNT(g.grade_id)                                      AS total_grades,
    SUM(CASE WHEN g.grade_points < 2.0 THEN 1 ELSE 0 END) AS below_c_count,
    ROUND(
        100.0 * SUM(CASE WHEN g.grade_points < 2.0 THEN 1 ELSE 0 END)
              / COUNT(g.grade_id), 1
    )                                                      AS below_c_pct
FROM Courses c
JOIN Enrollments e ON e.course_id    = c.course_id
JOIN Grades     g ON g.enrollment_id = e.enrollment_id
GROUP BY c.course_id
HAVING below_c_pct > 30
ORDER BY below_c_pct DESC;


-- Q5. Department average GPA by semester
SELECT
    c.department,
    s.term || ' ' || s.year       AS semester,
    COUNT(g.grade_id)             AS grades_issued,
    ROUND(AVG(g.grade_points), 2) AS dept_avg_gpa
FROM Courses c
JOIN Enrollments e ON e.course_id    = c.course_id
JOIN Semesters  s ON s.semester_id   = e.semester_id
JOIN Grades     g ON g.enrollment_id = e.enrollment_id
GROUP BY c.department, s.semester_id
ORDER BY c.department, s.semester_id;


-- Q6. Top-performing student per course (all time), ties included via RANK()
WITH ranked_grades AS (
    SELECT
        c.code,
        c.title,
        st.first_name || ' ' || st.last_name AS student_name,
        g.letter_grade,
        g.grade_points,
        s.term || ' ' || s.year              AS semester,
        RANK() OVER (
            PARTITION BY c.course_id
            ORDER BY g.grade_points DESC
        ) AS rnk
    FROM Courses c
    JOIN Enrollments e ON e.course_id    = c.course_id
    JOIN Grades     g ON g.enrollment_id = e.enrollment_id
    JOIN Students  st ON st.student_id   = e.student_id
    JOIN Semesters  s ON s.semester_id   = e.semester_id
)
SELECT code, title, student_name, letter_grade, semester
FROM ranked_grades
WHERE rnk = 1
ORDER BY code;


-- Q7. Students at academic risk: cumulative GPA below 2.0
SELECT
    st.student_id,
    st.first_name || ' ' || st.last_name AS student_name,
    st.major,
    st.email,
    COUNT(g.grade_id)             AS courses_completed,
    ROUND(AVG(g.grade_points), 2) AS cumulative_gpa
FROM Students st
JOIN Enrollments e ON e.student_id    = st.student_id
JOIN Grades     g ON g.enrollment_id  = e.enrollment_id
GROUP BY st.student_id
HAVING cumulative_gpa < 2.0
ORDER BY cumulative_gpa;


-- Q8. Course enrollment headcount per semester
SELECT
    c.code,
    c.title,
    s.term || ' ' || s.year  AS semester,
    COUNT(e.enrollment_id)   AS enrolled
FROM Courses c
JOIN Enrollments e ON e.course_id   = c.course_id
JOIN Semesters  s ON s.semester_id  = e.semester_id
GROUP BY c.course_id, s.semester_id
ORDER BY c.code, s.semester_id;


-- Q9. Grade distribution (A / B / C / D / F) per course
SELECT
    c.code,
    c.title,
    SUM(CASE WHEN g.grade_points >= 3.7                               THEN 1 ELSE 0 END) AS A_count,
    SUM(CASE WHEN g.grade_points >= 3.0 AND g.grade_points < 3.7     THEN 1 ELSE 0 END) AS B_count,
    SUM(CASE WHEN g.grade_points >= 2.0 AND g.grade_points < 3.0     THEN 1 ELSE 0 END) AS C_count,
    SUM(CASE WHEN g.grade_points >= 1.0 AND g.grade_points < 2.0     THEN 1 ELSE 0 END) AS D_count,
    SUM(CASE WHEN g.grade_points <  1.0                               THEN 1 ELSE 0 END) AS F_count,
    COUNT(g.grade_id) AS total
FROM Courses c
JOIN Enrollments e ON e.course_id    = c.course_id
JOIN Grades     g ON g.enrollment_id = e.enrollment_id
GROUP BY c.course_id
ORDER BY c.code;


-- Q10. Students who completed every course in the Computer Science department
WITH cs_courses AS (
    SELECT course_id FROM Courses WHERE department = 'Computer Science'
),
student_cs AS (
    SELECT
        st.student_id,
        st.first_name || ' ' || st.last_name AS student_name,
        st.major,
        COUNT(DISTINCT e.course_id) AS cs_courses_taken
    FROM Students st
    JOIN Enrollments e ON e.student_id = st.student_id
    WHERE e.course_id IN (SELECT course_id FROM cs_courses)
    GROUP BY st.student_id
)
SELECT
    student_name,
    major,
    cs_courses_taken,
    (SELECT COUNT(*) FROM cs_courses) AS cs_courses_available
FROM student_cs
WHERE cs_courses_taken = (SELECT COUNT(*) FROM cs_courses)
ORDER BY student_name;
