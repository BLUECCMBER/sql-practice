-- Problem: 1683. Invalid Tweets
-- Link: https://leetcode.com/problems/invalid-tweets/
-- Difficulty: Easy
-- Topic: SELECT, WHERE, string functions
-- Approach: tweet is invalid if content length is strictly greater than 15;
--           in PostgreSQL LENGTH() counts characters
--           (in MySQL use CHAR_LENGTH(), since LENGTH() counts bytes)

SELECT tweet_id
FROM tweets
WHERE LENGTH(content) > 15;
