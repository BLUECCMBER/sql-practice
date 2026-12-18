-- Problem: 1251. Average Selling Price
-- Link: https://leetcode.com/problems/average-selling-price/
-- Difficulty: Easy
-- Topic: LEFT JOIN on date range, weighted average, COALESCE, integer division
-- Approach: weighted average = SUM(price * units) / SUM(units)
--           (plain AVG(price) ignores how many units were sold at each price).
--           Join sale to the price valid on the purchase date (BETWEEN).
--           * 1.0 avoids integer division in PostgreSQL (int / int = int).
--           Products without sales: NULL flows through -> COALESCE to 0.

SELECT p.product_id,
       COALESCE(ROUND(SUM(p.price * u.units) * 1.0 / SUM(u.units), 2), 0) AS average_price
FROM prices AS p
LEFT JOIN unitssold AS u
    ON p.product_id = u.product_id
    AND u.purchase_date BETWEEN p.start_date AND p.end_date
GROUP BY p.product_id;
