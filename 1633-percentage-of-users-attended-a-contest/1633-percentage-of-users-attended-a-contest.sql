# Write your MySQL query statement below
WITH a AS (
    SELECT user_id
    FROM Users 
),
b AS (
    SELECT DISTINCT contest_id
    FROM Register
),
c AS (
    SELECT *
    FROM a
    JOIN b
)
SELECT c.contest_id
    ,ROUND((COUNT(CASE WHEN r.user_id IS NOT NULL THEN 1 END) / COUNT(*))*100,2) AS percentage
FROM c
LEFT JOIN Register AS r
ON c.contest_id = r.contest_id
AND c.user_id = r.user_id
GROUP BY c.contest_id
ORDER BY percentage DESC
    ,contest_id;
