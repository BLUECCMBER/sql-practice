-- Problem: 1581. Customer Who Visited but Did Not Make Any Transactions
-- Link: https://leetcode.com/problems/customer-who-visited-but-did-not-make-any-transactions/
-- Difficulty: Easy
-- Topic: LEFT JOIN, anti-join, GROUP BY, COUNT
-- Approach: LEFT JOIN keeps all visits; visits without a transaction get NULL
--           on the right side (anti-join). Check the join key for NULL, not a
--           data column, since data columns can be NULL for other reasons.
--           Then count such visits per customer.

SELECT v.customer_id, COUNT(*) AS count_no_trans
FROM visits AS v
LEFT JOIN transactions AS t
    ON v.visit_id = t.visit_id
WHERE t.transaction_id IS NULL
GROUP BY v.customer_id;
