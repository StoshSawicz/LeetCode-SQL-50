SELECT 
    IFNULL(b.id, a.id) AS id
    ,IFNULL(a.student,b.student) AS student
FROM
    Seat AS a
LEFT JOIN
    Seat AS b
ON
    CASE WHEN MOD(b.id,2) = 1 THEN b.id + 1 ELSE b.id - 1 END = a.id
ORDER BY
    1;