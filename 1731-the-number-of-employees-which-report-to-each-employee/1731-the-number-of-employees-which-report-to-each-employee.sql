# Write your MySQL query statement below
SELECT
    b.employee_id
    ,b.name
    ,COUNT(DISTINCT a.employee_id) AS reports_count
    ,ROUND(AVG(a.age)) AS average_age
FROM
    Employees AS a
JOIN
    Employees AS b
ON 
    a.reports_to = b.employee_id
GROUP BY
    b.employee_id
ORDER BY
    b.employee_id;
