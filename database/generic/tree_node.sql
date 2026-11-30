-- ======================================
-- LeetCode Problem: tree node
-- Language: SQL (generic)
-- Link: https://leetcode.com/problems/tree-node/
-- Synced by: LinkCode
-- Date: 2026. 11. 30. 오후 2:37:05
-- ======================================


SELECT
    id,
    CASE
        WHEN p_id IS NULL THEN 'Root'
        WHEN id IN (SELECT p_id FROM Tree) THEN 'Inner'
        ELSE 'Leaf'
    END AS type
FROM Tree;