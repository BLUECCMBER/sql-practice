-- Problem: 596. Classes With at Least 5 Students
-- Link: https://leetcode.com/problems/classes-with-at-least-5-students/
-- Difficulty: Easy
-- Topic: GROUP BY, HAVING
-- Approach: group by class, keep groups with at least 5 students
--           (HAVING filters groups; "at least" -> >=)

SELECT class
FROM courses
GROUP BY class
HAVING COUNT(student) >= 5;
