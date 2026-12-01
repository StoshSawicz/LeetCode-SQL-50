# Write your MySQL query statement below
WITH a AS (
    SELECT *
    FROM Students
    JOIN Subjects
)
SELECT a.student_id
    ,a.student_name
    ,a.subject_name
    ,COUNT(e.student_id) AS attended_exams
FROM a
LEFT JOIN Examinations AS e
ON a.student_id = e.student_id
AND a.subject_name = e.subject_name
GROUP BY a.student_id
    ,a.subject_name
ORDER BY a.student_id
    ,a.subject_name;
