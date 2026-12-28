-- Problem: 610. Triangle Judgement
-- Link: https://leetcode.com/problems/triangle-judgement/
-- Difficulty: Easy
-- Topic: CASE WHEN
-- Approach: three segments form a triangle if each side is shorter than
--           the sum of the other two (all three conditions -> AND);
--           CASE creates a new Yes/No column

SELECT x, y, z,
       CASE
           WHEN x < y + z
            AND y < x + z
            AND z < x + y
           THEN 'Yes'
           ELSE 'No'
       END AS triangle
FROM triangle;
