-- Problem: 1164. Product Price at a Given Date
-- Link: https://leetcode.com/problems/product-price-at-a-given-date/
-- Difficulty: Medium
-- Topic: Subquery with MAX + multi-column IN, NOT IN, constant column, UNION
-- Approach: the price on a date = the latest change on or before that date.
--   1. Drop future changes (WHERE <= date), then MAX(change_date) per product;
--      (product_id, change_date) IN (...) takes the price of that change.
--   2. Products with no change before the date keep the initial price 10
--      (business rule from the task -> constant column), found via NOT IN.
--   UNION stacks both groups.

SELECT product_id, new_price AS price
FROM products
WHERE (product_id, change_date) IN (
    SELECT product_id, MAX(change_date)
    FROM products
    WHERE change_date <= '2019-08-16'
    GROUP BY product_id
)
UNION
SELECT DISTINCT product_id, 10 AS price
FROM products
WHERE product_id NOT IN (
    SELECT product_id
    FROM products
    WHERE change_date <= '2019-08-16'
);
