-- ======================================
-- LeetCode Problem: rising temperature
-- Language: SQL (generic)
-- Link: https://leetcode.com/problems/rising-temperature/
-- Synced by: LinkCode
-- Date: 2026. 11. 29. 오후 9:06:56
-- ======================================


SELECT id
FROM (
    SELECT
        id,
        recordDate,
        temperature,
        LAG(recordDate, 1) OVER (ORDER BY recordDate) AS prev_date,
        LAG(temperature, 1) OVER (ORDER BY recordDate) AS prev_temp
    FROM Weather
) t
WHERE temperature > prev_temp
AND DATEDIFF(recordDate, prev_date) = 1;