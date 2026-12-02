# Write your MySQL query statement below
WITH FirstLogin AS(
    SELECT 
        player_id
        ,MIN(event_date) AS first_login
    FROM 
        Activity
    GROUP BY
        player_id
)
SELECT
    ROUND(COUNT(CASE WHEN a.player_id IS NOT NULL THEN 1 END) / COUNT(*),2) AS fraction
FROM
    FirstLogin AS f 
LEFT JOIN
    Activity AS a
ON
    f.player_id = a.player_id
AND
    DATE_ADD(f.first_login, INTERVAL 1 DAY) = a.event_date;