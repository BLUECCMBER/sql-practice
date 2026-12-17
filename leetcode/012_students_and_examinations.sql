-- Problem: 1280. Students and Examinations
-- Link: https://leetcode.com/problems/students-and-examinations/
-- Difficulty: Easy (feels like Medium)
-- Topic: CROSS JOIN, LEFT JOIN on two keys, COUNT with NULL
-- Approach:
--   1. CROSS JOIN builds every student x subject pair (even never attended)
--   2. LEFT JOIN attaches exams matching BOTH student and subject
--   3. COUNT(column) skips NULLs, so pairs without exams get 0
--      (COUNT(*) would give 1)

SELECT st.student_id, st.student_name, sb.subject_name,
       COUNT(e.subject_name) AS attended_exams
FROM students AS st
CROSS JOIN subjects AS sb
LEFT JOIN examinations AS e
    ON st.student_id = e.student_id
    AND sb.subject_name = e.subject_name
GROUP BY st.student_id, st.student_name, sb.subject_name
ORDER BY st.student_id, sb.subject_name;
