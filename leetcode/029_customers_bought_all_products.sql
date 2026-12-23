-- Problem: 1045. Customers Who Bought All Products
-- Link: https://leetcode.com/problems/customers-who-bought-all-products/
-- Difficulty: Medium
-- Topic: GROUP BY, HAVING, COUNT(DISTINCT), scalar subquery
-- Approach: a customer bought all products if the number of DISTINCT
--           products they bought equals the total number of products
--           (scalar subquery). DISTINCT handles repeated purchases.

SELECT customer_id
FROM customer
GROUP BY customer_id
HAVING COUNT(DISTINCT product_key) = (SELECT COUNT(*) FROM product);
