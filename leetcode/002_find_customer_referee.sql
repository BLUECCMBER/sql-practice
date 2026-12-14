-- Problem: 584. Find Customer Referee
-- Link: https://leetcode.com/problems/find-customer-referee/
-- Difficulty: Easy
-- Topic: SELECT, WHERE, NULL handling
-- Approach: != ignores NULLs (NULL != 2 is UNKNOWN, not TRUE),
--           so customers with no referee must be added via OR ... IS NULL

SELECT name
FROM customer
WHERE referee_id IS NULL
    OR referee_id != 2;
