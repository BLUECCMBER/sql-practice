-- Problem: 1075. Project Employees I
-- Link: https://leetcode.com/problems/project-employees-i/
-- Difficulty: Easy
-- Topic: JOIN, AVG, ROUND, GROUP BY
-- Approach: join projects with employees, average experience per project.
--           AVG of integers already returns numeric in PostgreSQL,
--           so no * 1.0 is needed (unlike manual int / int division).

SELECT p.project_id,
       ROUND(AVG(e.experience_years), 2) AS average_years
FROM project AS p
JOIN employee AS e
    ON p.employee_id = e.employee_id
GROUP BY p.project_id;
