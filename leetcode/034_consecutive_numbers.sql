-- Problem: 180. Consecutive Numbers
-- Link: https://leetcode.com/problems/consecutive-numbers/
-- Difficulty: Medium
-- Topic: Self-join (x3), consecutive rows
-- Approach: three copies of logs: a, the next row (id + 1) and the one
--           after (id + 2). Keep rows where all three nums are equal
--           (each equality separately with AND, not a = b = c).
--           DISTINCT: a number repeated 4+ times would be found twice.

SELECT DISTINCT a.num AS "ConsecutiveNums"
FROM logs AS a
JOIN logs AS b ON b.id = a.id + 1
JOIN logs AS c ON c.id = a.id + 2
WHERE a.num = b.num AND b.num = c.num;
