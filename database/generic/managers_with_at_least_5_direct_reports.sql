-- ======================================
-- LeetCode Problem: managers with at least 5 direct reports
-- Language: SQL (generic)
-- Link: https://leetcode.com/problems/managers-with-at-least-5-direct-reports/
-- Synced by: LinkCode
-- Date: 2026. 11. 30. 오후 2:06:29
-- ======================================


SELECT a.name
FROM Employee a
JOIN Employee b
    ON a.id = b.managerId
GROUP BY a.id, a.name
HAVING COUNT(*) >= 5;