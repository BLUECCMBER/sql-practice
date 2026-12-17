-- Problem: 570. Managers with at Least 5 Direct Reports
-- Link: https://leetcode.com/problems/managers-with-at-least-5-direct-reports/
-- Difficulty: Medium
-- Topic: Subquery, IN, GROUP BY, HAVING
-- Approach:
--   1. Inner query: group employees by managerId and keep managers
--      with >= 5 direct reports (HAVING filters groups)
--   2. Outer query: return names of employees whose id is in that list

SELECT name
FROM employee
WHERE id IN (
    SELECT managerId
    FROM employee
    GROUP BY managerId
    HAVING COUNT(*) >= 5
);
