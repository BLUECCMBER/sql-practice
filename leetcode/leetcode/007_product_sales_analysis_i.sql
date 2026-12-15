-- Problem: 1068. Product Sales Analysis I
-- Link: https://leetcode.com/problems/product-sales-analysis-i/
-- Difficulty: Easy
-- Topic: INNER JOIN
-- Approach: product_id in Sales is a foreign key to Product,
--           so every sale has a matching product and INNER JOIN loses nothing

SELECT p.product_name, s.year, s.price
FROM sales AS s
JOIN product AS p
    ON s.product_id = p.product_id;
