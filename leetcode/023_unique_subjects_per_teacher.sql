-- Problem: 2356. Number of Unique Subjects Taught by Each Teacher
-- Link: https://leetcode.com/problems/number-of-unique-subjects-taught-by-each-teacher/
-- Difficulty: Easy
-- Topic: GROUP BY, COUNT(DISTINCT)
-- Approach: a subject can repeat across departments, so COUNT(DISTINCT)
--           counts each subject once per teacher

SELECT teacher_id, COUNT(DISTINCT subject_id) AS cnt
FROM teacher
GROUP BY teacher_id;
