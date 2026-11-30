-- ======================================
-- LeetCode Problem: students and examinations
-- Language: SQL (generic)
-- Link: https://leetcode.com/problems/students-and-examinations/
-- Synced by: LinkCode
-- Date: 2026. 11. 30. 오후 12:59:32
-- ======================================


SELECT
    a.student_id,
    a.student_name,
    b.subject_name,
    COUNT(c.student_id) AS attended_exams
FROM Students a
CROSS JOIN Subjects b
LEFT JOIN Examinations c
    ON a.student_id = c.student_id
    AND b.subject_name = c.subject_name
GROUP BY a.student_id, a.student_name, b.subject_name
ORDER BY 1, 3;