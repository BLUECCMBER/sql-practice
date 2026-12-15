-- Problem: 1378. Replace Employee ID With The Unique Identifier
-- Link: https://leetcode.com/problems/replace-employee-id-with-the-unique-identifier/
-- Difficulty: Easy
-- Topic: LEFT JOIN, NULL
-- Approach: all employees must stay in the result, even without unique_id,
--           so the main table goes first and LEFT JOIN fills missing ids with NULL
--           (equivalent to RIGHT JOIN with tables swapped, but LEFT JOIN is the convention)

SELECT u.unique_id, e.name
FROM employees AS e
LEFT JOIN employeeUNI AS u
    ON e.id = u.id;
