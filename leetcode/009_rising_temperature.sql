-- Problem: 197. Rising Temperature
-- Link: https://leetcode.com/problems/rising-temperature/
-- Difficulty: Easy
-- Topic: Self-join, date arithmetic
-- Approach: join the table with itself, pairing each day with the previous
--           calendar day (date - 1). Comparing by date, not by id, handles
--           gaps in the data correctly.

SELECT today.id
FROM weather AS today
JOIN weather AS yesterday
    ON yesterday.recordDate = today.recordDate - 1
WHERE today.temperature > yesterday.temperature;
