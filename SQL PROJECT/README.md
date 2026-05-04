# Course Performance Database

Tracks students, courses, semesters, enrollments, and grades using SQLite.

## Tables

- **Students** – student info and major
- **Courses** – course code, title, credits, department
- **Semesters** – term + year combinations
- **Enrollments** – joins Students × Courses × Semesters
- **Grades** – letter grade and GPA points per enrollment

## Setup

```bash
sqlite3 course_performance.db < 01_schema.sql
sqlite3 course_performance.db < 02_seed_data.sql
```

## Queries

Run all at once:
```bash
sqlite3 -column -header course_performance.db < 03_queries.sql
```

| Query | Question |
|-------|----------|
| Q1 | Highest average GPA by course last semester |
| Q2 | Cumulative GPA ranking across all students |
| Q3 | Students whose GPA improved over their last 3 semesters |
| Q4 | Courses where over 30% of students scored below a C |
| Q5 | Department GPA trends semester by semester |
| Q6 | Top student per course using RANK() |
| Q7 | Students with cumulative GPA under 2.0 |
| Q8 | Enrollment headcount per course per semester |
| Q9 | Grade distribution (A/B/C/D/F) per course |
| Q10 | Students who completed every CS department course |
