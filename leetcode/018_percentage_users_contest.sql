-- Problem: 1633. Percentage of Users Attended a Contest
-- Link: https://leetcode.com/problems/percentage-of-users-attended-a-contest/
-- Difficulty: Easy
-- Topic: GROUP BY, scalar subquery, percentage
-- Approach: registrations per contest / total users * 100.
--           Total users comes from a scalar subquery; * 100.0 avoids integer division.

SELECT r.contest_id,
       ROUND(COUNT(r.user_id) * 100.0 / (SELECT COUNT(*) FROM users), 2) AS percentage
FROM register AS r
GROUP BY r.contest_id
ORDER BY percentage DESC, r.contest_id ASC;
