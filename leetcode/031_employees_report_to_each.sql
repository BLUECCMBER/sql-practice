-- Problem: 1731. The Number of Employees Which Report to Each Employee
-- Link: https://leetcode.com/problems/the-number-of-employees-which-report-to-each-employee/
-- Difficulty: Easy
-- Topic: Self-join, GROUP BY, COUNT, AVG, ROUND
-- Approach: two copies of employees: e = reports, m = managers.
--           INNER JOIN keeps only employees who have a manager.
--           Group by manager (id + name), count reports, average their age
--           rounded to the nearest integer.

SELECT m.employee_id, m.name,
       COUNT(*) AS reports_count,
       ROUND(AVG(e.age)) AS average_age
FROM employees AS e
JOIN employees AS m
    ON e.reports_to = m.employee_id
GROUP BY m.employee_id, m.name
ORDER BY m.employee_id;
