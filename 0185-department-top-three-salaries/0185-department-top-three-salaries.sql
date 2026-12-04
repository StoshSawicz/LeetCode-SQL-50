# Write your MySQL query statement below
WITH SalaryRanks AS (
    SELECT
        departmentId
        ,salary
        ,DENSE_RANK() OVER (PARTITION BY departmentID ORDER BY salary DESC) AS salaryRank
    FROM
        Employee
    GROUP BY
        departmentId
        ,salary
)
SELECT
    d.name AS Department
    ,e.name AS Employee
    ,e.salary AS Salary
FROM
    Employee AS e
JOIN
    Department AS d
ON
    e.departmentId = d.id
JOIN
    SalaryRanks AS s
ON
    s.salary = e.salary
AND
    s.departmentId = e.departmentId
WHERE
    s.salaryRank <= 3;