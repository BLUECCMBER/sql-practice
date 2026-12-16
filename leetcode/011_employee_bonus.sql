-- Problem: 577. Employee Bonus
-- Link: https://leetcode.com/problems/employee-bonus/
-- Difficulty: Easy
-- Topic: LEFT JOIN, NULL handling
-- Approach: LEFT JOIN keeps employees without a bonus (bonus becomes NULL).
--           NULL < 1000 is UNKNOWN, so NULL bonuses are added via OR ... IS NULL

SELECT e.name, b.bonus
FROM employee AS e
LEFT JOIN bonus AS b
    ON e.empId = b.empId
WHERE b.bonus IS NULL
    OR b.bonus < 1000;
