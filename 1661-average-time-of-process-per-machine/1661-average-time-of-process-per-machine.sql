# Write your MySQL query statement below
WITH s AS (
    SELECT *
    FROM Activity
    WHERE activity_type = "start"
),
e AS (
    SELECT *
    FROM Activity
    WHERE activity_type = "end"
)
SELECT s.machine_id
    ,ROUND(AVG(e.timestamp - s.timestamp),3) AS processing_time
FROM s
JOIN e
ON s.machine_id = e.machine_id
AND s.process_id = e.process_id
GROUP BY s.machine_id;

        