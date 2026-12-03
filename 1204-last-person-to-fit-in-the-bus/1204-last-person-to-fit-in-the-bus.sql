# Write your MySQL query statement below
WITH RunningWeights AS (
    SELECT
        person_name
        ,SUM(weight) OVER (ORDER BY turn) AS running_weight
    FROM
        Queue
    ORDER BY
        turn
), MaxWeight AS (
    SELECT
        MAX(running_weight) as last_rider
    FROM
        RunningWeights
    WHERE
        running_weight <= 1000
)
SELECT
    r.person_name
FROM 
    RunningWeights AS r
JOIN
    MaxWeight AS m
ON
    r.running_weight = m.last_rider;



