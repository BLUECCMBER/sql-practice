-- Problem: 1070. Product Sales Analysis III
-- Link: https://leetcode.com/problems/product-sales-analysis-iii/
-- Difficulty: Medium
-- Topic: Subquery with MIN, multi-column IN
-- Approach: subquery finds each product's first year (MIN per product);
--           (product_id, year) IN (...) keeps ALL sales from that year

SELECT product_id, year AS first_year, quantity, price
FROM sales
WHERE (product_id, year) IN (
    SELECT product_id, MIN(year)
    FROM sales
    GROUP BY product_id
);
