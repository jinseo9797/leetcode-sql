-- ======================================
-- LeetCode Problem: rank scores
-- Language: SQL (generic)
-- Link: https://leetcode.com/problems/rank-scores/
-- Synced by: LinkCode
-- Date: 2026. 12. 17. 오후 3:41:31
-- ======================================


SELECT
    score,
    DENSE_RANK() OVER (ORDER BY score DESC) AS 'rank'
FROM scores;