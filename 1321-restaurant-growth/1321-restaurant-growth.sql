# Write your MySQL query statement below
WITH AllowedDates AS (
    SELECT
        a.visited_on AS allowed_date
    FROM
        Customer AS a
    JOIN
        Customer AS b
    ON
        DATE_ADD(a.visited_on, INTERVAL -6 DAY) = b.visited_on
    GROUP BY
        a.visited_on
),
MovingAverageDays AS (
    SELECT
        *
    FROM
        AllowedDates AS a
    JOIN
        Customer AS c
    ON
        c.visited_on <= a.allowed_date
    AND
        c.visited_on >= DATE_ADD(a.allowed_date, INTERVAL -6 DAY)
)
SELECT
    allowed_date AS visited_on
    ,SUM(amount) AS amount
    ,ROUND(SUM(amount) / COUNT(DISTINCT visited_on),2) AS average_amount
FROM
    MovingAverageDays
GROUP BY
    allowed_date
ORDER BY
    allowed_date;