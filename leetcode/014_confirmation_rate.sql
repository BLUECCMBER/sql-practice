-- Problem: 1934. Confirmation Rate
-- Link: https://leetcode.com/problems/confirmation-rate/
-- Difficulty: Medium
-- Topic: LEFT JOIN, CASE WHEN, AVG as a rate
-- Approach: CASE turns each action into 1 (confirmed) or 0 (otherwise);
--           AVG of 0/1 values = share of confirmed. LEFT JOIN keeps users
--           without requests: their action is NULL -> CASE gives 0 -> rate 0.

SELECT s.user_id,
       ROUND(AVG(
           CASE WHEN c.action = 'confirmed' THEN 1 ELSE 0 END
       ), 2) AS confirmation_rate
FROM signups AS s
LEFT JOIN confirmations AS c
    ON s.user_id = c.user_id
GROUP BY s.user_id;
