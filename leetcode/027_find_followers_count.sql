-- Problem: 1729. Find Followers Count
-- Link: https://leetcode.com/problems/find-followers-count/
-- Difficulty: Easy
-- Topic: GROUP BY, COUNT, ORDER BY
-- Approach: count followers per user, sort by user_id

SELECT user_id, COUNT(follower_id) AS followers_count
FROM followers
GROUP BY user_id
ORDER BY user_id ASC;
