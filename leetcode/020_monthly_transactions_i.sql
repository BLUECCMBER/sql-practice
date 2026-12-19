-- Problem: 1193. Monthly Transactions I
-- Link: https://leetcode.com/problems/monthly-transactions-i/
-- Difficulty: Medium
-- Topic: GROUP BY, TO_CHAR, conditional aggregation (SUM + CASE)
-- Approach: TO_CHAR(date, 'YYYY-MM') groups by year-month (EXTRACT(MONTH)
--           would merge the same month of different years).
--           SUM(CASE ... THEN 1) counts approved, SUM(CASE ... THEN amount) sums them.

SELECT TO_CHAR(trans_date, 'YYYY-MM') AS month,
       country,
       COUNT(*) AS trans_count,
       SUM(CASE WHEN state = 'approved' THEN 1 ELSE 0 END) AS approved_count,
       SUM(amount) AS trans_total_amount,
       SUM(CASE WHEN state = 'approved' THEN amount ELSE 0 END) AS approved_total_amount
FROM transactions
GROUP BY TO_CHAR(trans_date, 'YYYY-MM'), country;
