-- ======================================
-- LeetCode Problem: delete duplicate emails
-- Language: SQL (generic)
-- Link: https://leetcode.com/problems/delete-duplicate-emails/
-- Synced by: LinkCode
-- Date: 2026. 11. 29. 오후 7:29:35
-- ======================================


DELETE a
FROM Person a
JOIN Person b
    ON a.email = b.email
WHERE a.id > b.id;