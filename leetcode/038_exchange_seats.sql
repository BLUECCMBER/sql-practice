-- Problem: 626. Exchange Seats
-- Link: https://leetcode.com/problems/exchange-seats/
-- Difficulty: Medium
-- Topic: CASE with computed values, modulo, scalar subquery
-- Approach: swap seat ids, not names: odd id -> id + 1, even -> id - 1.
--           The last odd id has no pair, so it stays (checked FIRST,
--           since CASE takes the first matching condition).
--           "Last id" is one number -> scalar subquery with MAX
--           (= needs a single value; IN would take a list).

SELECT CASE
           WHEN id % 2 = 1 AND id = (SELECT MAX(id) FROM seat) THEN id
           WHEN id % 2 = 1 THEN id + 1
           ELSE id - 1
       END AS id,
       student
FROM seat
ORDER BY id;
