-- Problem: 1141. User Activity for the Past 30 Days I
-- Link: https://leetcode.com/problems/user-activity-for-the-past-30-days-i/
-- Difficulty: Easy
-- Topic: Date range filter, GROUP BY, COUNT(DISTINCT)
-- Approach: 30 days ending 2019-07-27 inclusive = 2019-06-28 .. 2019-07-27
--           (BETWEEN includes both ends; first day = end - (N - 1)).
--           COUNT(DISTINCT user_id) counts people, not activities.

SELECT activity_date AS day,
       COUNT(DISTINCT user_id) AS active_users
FROM activity
WHERE activity_date BETWEEN '2019-06-28' AND '2019-07-27'
GROUP BY activity_date;
