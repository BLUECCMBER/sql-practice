-- Problem: 1661. Average Time of Process per Machine
-- Link: https://leetcode.com/problems/average-time-of-process-per-machine/
-- Difficulty: Easy
-- Topic: Self-join, AVG, ROUND, type casting
-- Approach: start and end of a process are in different rows, so self-join
--           puts them side by side (same machine + same process), WHERE keeps
--           only the start-end pair. Then average the durations per machine.
--           ::numeric is needed because ROUND(x, n) in PostgreSQL
--           doesn't accept float.

SELECT s.machine_id,
       ROUND(AVG(e.timestamp - s.timestamp)::numeric, 3) AS processing_time
FROM activity AS s
JOIN activity AS e
    ON s.machine_id = e.machine_id
    AND s.process_id = e.process_id
WHERE s.activity_type = 'start'
    AND e.activity_type = 'end'
GROUP BY s.machine_id;
