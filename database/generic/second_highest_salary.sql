-- ======================================
-- LeetCode Problem: second highest salary
-- Language: SQL (generic)
-- Link: https://leetcode.com/problems/second-highest-salary/
-- Synced by: LinkCode
-- Date: 2026. 12. 2. 오후 9:23:29
-- ======================================



SELECT  MAX(SALARY) AS SecondHighestSalary FROM EMPLOYEE 
WHERE SALARY <>(SELECT MAX(SALARY) FROM EMPLOYEE);