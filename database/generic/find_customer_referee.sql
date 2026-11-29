-- ======================================
-- LeetCode Problem: find customer referee
-- Language: SQL (generic)
-- Link: https://leetcode.com/problems/find-customer-referee/
-- Synced by: LinkCode
-- Date: 2026. 11. 29. 오후 10:05:27
-- ======================================


SELECT name
FROM Customer
WHERE referee_id != 2
    OR referee_id IS NULL;