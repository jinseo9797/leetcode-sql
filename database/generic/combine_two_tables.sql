-- ======================================
-- LeetCode Problem: combine two tables
-- Language: SQL (generic)
-- Link: https://leetcode.com/problems/combine-two-tables/
-- Synced by: LinkCode
-- Date: 2026. 11. 28. 오후 9:17:53
-- ======================================


select p.lastname,
    p.firstname,
    a.city,
    a.state
    from person p
    left join address a
    on p.personid = a.personid
    