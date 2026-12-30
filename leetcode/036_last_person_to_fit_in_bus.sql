-- Problem: 1204. Last Person to Fit in the Bus
-- Link: https://leetcode.com/problems/last-person-to-fit-in-the-bus/
-- Difficulty: Medium
-- Topic: Window function SUM() OVER (ORDER BY), subquery in FROM
-- Approach: running total of weight in boarding order (turn).
--           A window function can't be used in WHERE (it's computed at the
--           SELECT stage), so compute it in a subquery, then keep rows
--           with total <= 1000 and take the last one by turn.

SELECT person_name
FROM (
    SELECT person_name, turn,
           SUM(weight) OVER (ORDER BY turn) AS total_weight
    FROM queue
) AS window_agg
WHERE total_weight <= 1000
ORDER BY turn DESC
LIMIT 1;
