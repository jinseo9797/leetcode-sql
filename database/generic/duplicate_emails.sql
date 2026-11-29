-- ======================================
-- LeetCode Problem: duplicate emails
-- Language: SQL (generic)
-- Link: https://leetcode.com/problems/duplicate-emails/
-- Synced by: LinkCode
-- Date: 2026. 11. 29. 오후 5:31:19
-- ======================================


SELECT email
FROM Person
GROUP BY email
HAVING COUNT(*) >= 2;