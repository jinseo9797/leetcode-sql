-- ======================================
-- LeetCode Problem: employees earning more than their managers
-- Language: SQL (generic)
-- Link: https://leetcode.com/problems/employees-earning-more-than-their-managers/
-- Synced by: LinkCode
-- Date: 2026. 11. 28. 오후 11:44:58
-- ======================================


select a.name as Employee
from employee a
join employee b
on a.managerid = b.id
where a.salary > b.salary