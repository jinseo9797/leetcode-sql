-- ======================================
-- LeetCode Problem: top travellers
-- Language: SQL (generic)
-- Link: https://leetcode.com/problems/top-travellers/
-- Synced by: LinkCode
-- Date: 2026. 12. 7. 오후 5:14:34
-- ======================================


SELECT u.name,
       COALESCE(SUM(r.distance), 0) AS travelled_distance
FROM users u
LEFT JOIN rides r ON u.id = r.user_id
GROUP BY u.id, u.name
ORDER BY travelled_distance DESC, u.name ASC;