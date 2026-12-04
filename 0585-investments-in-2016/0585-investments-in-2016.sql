# Write your MySQL query statement below
WITH AcceptedPoints AS (
    SELECT
        lat
        ,lon
    FROM
        Insurance
    GROUP BY
        lat
        ,lon
    HAVING
        COUNT(*) = 1
),
AcceptedTivs AS (
    SELECT
        tiv_2015
    FROM
        Insurance
    GROUP BY
        tiv_2015
    HAVING
        COUNT(*) > 1
)
SELECT 
    ROUND(SUM(i.tiv_2016),2) AS tiv_2016
FROM
    Insurance AS i
JOIN
    AcceptedPoints AS p
ON
    i.lat = p.lat
AND
    i.lon = p.lon
JOIN
    AcceptedTivs AS a
ON
    i.tiv_2015 = a.tiv_2015;