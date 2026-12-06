-- ======================================
-- LeetCode Problem: nth highest salary
-- Language: SQL (generic)
-- Link: https://leetcode.com/problems/nth-highest-salary/
-- Synced by: LinkCode
-- Date: 2026. 12. 6. 오전 11:55:38
-- ======================================


CREATE FUNCTION getNthHighestSalary(N INT) RETURNS INT
BEGIN
SET N = N-1;
  RETURN (
      SELECT DISTINCT(salary) from Employee order by salary DESC
      LIMIT 1 OFFSET N
      
  );
END