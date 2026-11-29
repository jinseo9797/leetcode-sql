-- ======================================
-- LeetCode Problem: customers who never order
-- Language: SQL (generic)
-- Link: https://leetcode.com/problems/customers-who-never-order/
-- Synced by: LinkCode
-- Date: 2026. 11. 29. 오후 6:01:37
-- ======================================


select c.name as customers from customers c
left join orders o
on c.id = o.customerid
where o.customerid is null
