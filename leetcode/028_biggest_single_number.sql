-- Problem: 619. Biggest Single Number
-- Link: https://leetcode.com/problems/biggest-single-number/
-- Difficulty: Easy
-- Topic: Subquery in FROM (derived table), GROUP BY, HAVING, MAX
-- Approach: inner query keeps numbers that appear exactly once;
--           outer query takes MAX of them. If there are none,
--           MAX of an empty set returns NULL, as required.

SELECT MAX(num) AS num
FROM (
    SELECT num
    FROM mynumbers
    GROUP BY num
    HAVING COUNT(*) = 1
) AS singles;
