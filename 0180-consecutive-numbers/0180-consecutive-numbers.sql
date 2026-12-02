# Write your MySQL query statement below
SELECT
    DISTINCT a.num AS ConsecutiveNums
FROM
    Logs AS a
JOIN
    Logs AS b
ON
    a.id = b.id - 1
JOIN
    Logs AS c
ON
    b.id = c.id - 1
WHERE
    a.num = b.num
AND
    b.num = c.num;