-- Problem: 595. Big Countries
-- Link: https://leetcode.com/problems/big-countries/
-- Difficulty: Easy
-- Topic: SELECT, WHERE, OR
-- Approach: a country is "big" if at least one condition is true,
--           so the conditions are combined with OR

SELECT name, population, area
FROM world
WHERE area >= 3000000
    OR population >= 25000000;
