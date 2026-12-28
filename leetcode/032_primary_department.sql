-- Problem: 1789. Primary Department for Each Employee
-- Link: https://leetcode.com/problems/primary-department-for-each-employee/
-- Difficulty: Easy
-- Topic: UNION, subquery with IN, GROUP BY, HAVING
-- Approach: the answer is two groups stacked together:
--   1. employees with several departments -> the row flagged 'Y'
--   2. employees with only one department (flag is 'N' there) ->
--      ids found by GROUP BY ... HAVING COUNT(*) = 1, rows taken via IN
--   UNION stacks both lists (and removes duplicates).

SELECT employee_id, department_id
FROM employee
WHERE primary_flag = 'Y'

UNION

SELECT employee_id, department_id
FROM employee
WHERE employee_id IN (
    SELECT employee_id
    FROM employee
    GROUP BY employee_id
    HAVING COUNT(*) = 1
);
