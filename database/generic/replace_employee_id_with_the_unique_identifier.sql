-- ======================================
-- LeetCode Problem: replace employee id with the unique identifier
-- Language: SQL (generic)
-- Link: https://leetcode.com/problems/replace-employee-id-with-the-unique-identifier/
-- Synced by: LinkCode
-- Date: 2026. 12. 5. 오전 12:52:40
-- ======================================


select b.unique_id, a.name from employees a
left join employeeUNI b
on a.id = b.id
