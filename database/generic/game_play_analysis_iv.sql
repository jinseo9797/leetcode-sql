-- ======================================
-- LeetCode Problem: game play analysis iv
-- Language: SQL (generic)
-- Link: https://leetcode.com/problems/game-play-analysis-iv/
-- Synced by: LinkCode
-- Date: 2026. 11. 30. 오후 2:24:31
-- ======================================


WITH find_first_date AS (
    SELECT player_id, MIN(event_date) AS first_date
    FROM Activity
    GROUP BY player_id
)

SELECT ROUND(
    COUNT(*) / (SELECT COUNT(*) FROM find_first_date), 2
) AS fraction
FROM Activity a
JOIN find_first_date b
    ON a.player_id = b.player_id
WHERE DATEDIFF(a.event_date, b.first_date) = 1;