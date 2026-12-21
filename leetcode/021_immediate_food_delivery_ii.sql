-- Problem: 1174. Immediate Food Delivery II
-- Link: https://leetcode.com/problems/immediate-food-delivery-ii/
-- Difficulty: Medium
-- Topic: Subquery with MIN, multi-column IN, AVG(CASE) as percentage
-- Approach:
--   1. Subquery finds each customer's first order date (MIN per customer)
--   2. (customer_id, order_date) IN (...) keeps only first orders
--   3. AVG of 1/0 flags (order_date = preferred date) * 100 = % immediate

SELECT ROUND(
           AVG(CASE WHEN order_date = customer_pref_delivery_date THEN 1 ELSE 0 END) * 100
       , 2) AS immediate_percentage
FROM delivery
WHERE (customer_id, order_date) IN (
    SELECT customer_id, MIN(order_date)
    FROM delivery
    GROUP BY customer_id
);
