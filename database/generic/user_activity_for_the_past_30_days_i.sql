-- ======================================
-- LeetCode Problem: user activity for the past 30 days i
-- Language: SQL (generic)
-- Link: https://leetcode.com/problems/user-activity-for-the-past-30-days-i/
-- Synced by: LinkCode
-- Date: 2026. 11. 29. 오후 11:10:47
-- ======================================


SELECT 
    activity_date AS day,
    COUNT(DISTINCT user_id) AS active_users
FROM Activity
WHERE activity_date BETWEEN '2019-06-28' AND '2019-07-27'
GROUP BY activity_date;