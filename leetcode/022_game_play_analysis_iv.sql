-- Problem: 550. Game Play Analysis IV
-- Link: https://leetcode.com/problems/game-play-analysis-iv/
-- Difficulty: Medium
-- Topic: Subquery with MIN, multi-column IN, date shift, COUNT(DISTINCT)
-- Approach:
--   1. Subquery: first login date per player (MIN)
--   2. (player_id, event_date - 1) IN (...) keeps logins exactly
--      one day after the first login
--   3. Divide by total unique players (COUNT(DISTINCT) in scalar subquery);
--      * 1.0 avoids integer division

SELECT ROUND(
           COUNT(player_id) * 1.0 / (SELECT COUNT(DISTINCT player_id) FROM activity)
       , 2) AS fraction
FROM activity
WHERE (player_id, event_date - 1) IN (
    SELECT player_id, MIN(event_date)
    FROM activity
    GROUP BY player_id
);
