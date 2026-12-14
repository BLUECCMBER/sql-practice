-- Problem: 1148. Article Views I
-- Link: https://leetcode.com/problems/article-views-i/
-- Difficulty: Easy
-- Topic: SELECT, WHERE, DISTINCT, ORDER BY, alias
-- Approach: author viewed own article when author_id = viewer_id;
--           DISTINCT removes repeated views, alias works in ORDER BY
--           because ORDER BY runs after SELECT

SELECT DISTINCT author_id AS id
FROM views
WHERE author_id = viewer_id
ORDER BY id ASC;
