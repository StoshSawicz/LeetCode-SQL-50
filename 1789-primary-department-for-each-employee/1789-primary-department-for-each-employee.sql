# Write your MySQL query statement below
WITH CountDepartments AS (
    SELECT
        employee_id
        ,COUNT(DISTINCT department_id) AS num_departments
    FROM 
        Employee
    GROUP BY
        employee_id
)
SELECT
    e.employee_id
    ,e.department_id
FROM
    Employee AS e
JOIN
    CountDepartments AS c
ON
    e.employee_id = c.employee_id
WHERE
    (c.num_departments > 1 AND e.primary_flag = 'Y')
OR
    c.num_departments = 1;