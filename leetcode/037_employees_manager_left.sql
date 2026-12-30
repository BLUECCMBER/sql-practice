-- Problem: 1978. Employees Whose Manager Left the Company
-- Link: https://leetcode.com/problems/employees-whose-manager-left-the-company/
-- Difficulty: Easy
-- Topic: Anti-join with NOT IN, subquery
-- Approach: a manager "left" if their id is no longer in the table,
--           so keep employees whose manager_id is NOT IN the list of
--           existing employee_ids, plus salary < 30000.
--           Employees with manager_id NULL are excluded automatically
--           (NULL NOT IN (...) is UNKNOWN, not TRUE).

SELECT employee_id
FROM employees
WHERE manager_id NOT IN (SELECT employee_id FROM employees)
    AND salary < 30000
ORDER BY employee_id;
