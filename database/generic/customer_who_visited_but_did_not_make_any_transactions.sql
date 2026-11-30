-- ======================================
-- LeetCode Problem: customer who visited but did not make any transactions
-- Language: SQL (generic)
-- Link: https://leetcode.com/problems/customer-who-visited-but-did-not-make-any-transactions/
-- Synced by: LinkCode
-- Date: 2026. 11. 30. 오후 1:37:03
-- ======================================


SELECT
    v.customer_id,
    COUNT(*) AS count_no_trans
FROM Visits v
LEFT JOIN Transactions t
    ON v.visit_id = t.visit_id
WHERE t.transaction_id IS NULL
GROUP BY v.customer_id;