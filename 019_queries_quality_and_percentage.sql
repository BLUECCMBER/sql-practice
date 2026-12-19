-- Problem: 1211. Queries Quality and Percentage
-- Link: https://leetcode.com/problems/queries-quality-and-percentage/
-- Difficulty: Easy
-- Topic: AVG, CASE WHEN as rate, integer division
-- Approach: quality = AVG(rating / position) with * 1.0 against int division;
--           poor % = AVG of 1/0 flags (rating < 3) * 100
SELECT query_name,
       ROUND(AVG(rating * 1.0 / position), 2) AS quality,
       ROUND(AVG(CASE WHEN rating < 3 THEN 1 ELSE 0 END) * 100, 2) AS poor_query_percentage
FROM queries
WHERE query_name IS NOT NULL
GROUP BY query_name;
