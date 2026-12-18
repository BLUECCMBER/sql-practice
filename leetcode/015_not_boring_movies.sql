-- Problem: 620. Not Boring Movies
-- Link: https://leetcode.com/problems/not-boring-movies/
-- Difficulty: Easy
-- Topic: WHERE, modulo, ORDER BY DESC
-- Approach: odd id -> id % 2 = 1; exclude 'boring'; sort by rating descending

SELECT *
FROM cinema
WHERE id % 2 = 1
    AND description != 'boring'
ORDER BY rating DESC;
