-- ======================================
-- LeetCode Problem: customers who bought all products
-- Language: SQL (generic)
-- Link: https://leetcode.com/problems/customers-who-bought-all-products/
-- Synced by: LinkCode
-- Date: 2026. 11. 30. 오후 3:03:22
-- ======================================


SELECT customer_id
FROM Customer
GROUP BY customer_id
HAVING COUNT(DISTINCT product_key) = (
    SELECT COUNT(*)
    FROM Product
);