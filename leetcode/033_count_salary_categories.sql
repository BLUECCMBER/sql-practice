-- Problem: 1907. Count Salary Categories
-- Link: https://leetcode.com/problems/count-salary-categories/
-- Difficulty: Medium
-- Topic: UNION ALL, constant column, COUNT without GROUP BY
-- Approach: GROUP BY would drop empty categories, but the result must
--           contain all three. Each category is counted by its own query:
--           an aggregate without GROUP BY always returns one row (0 if none).
--           UNION ALL stacks the three rows. Boundaries follow the task:
--           < 20000 | [20000, 50000] inclusive | > 50000 (no gaps).
--           For many categories: a lookup table (VALUES) + LEFT JOIN instead.

SELECT 'Low Salary' AS category, COUNT(*) AS accounts_count
FROM accounts WHERE income < 20000
UNION ALL
SELECT 'Average Salary', COUNT(*)
FROM accounts WHERE income >= 20000 AND income <= 50000
UNION ALL
SELECT 'High Salary', COUNT(*)
FROM accounts WHERE income > 50000;
