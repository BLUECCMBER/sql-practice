-- Problem: 1757. Recyclable and Low Fat Products
-- Link: https://leetcode.com/problems/recyclable-and-low-fat-products/
-- Difficulty: Easy
-- Topic: SELECT, WHERE
-- Approach: filter rows where both conditions are true

SELECT product_id
FROM products
WHERE low_fats = 'Y'
    AND recyclable = 'Y';
