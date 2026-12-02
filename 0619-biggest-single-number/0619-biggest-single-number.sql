# Write your MySQL query statement below
WITH CountNums AS (
    SELECT
        num
        ,COUNT(*) AS num_count
    FROM
        MyNumbers
    GROUP BY
        num
)
SELECT
    MAX(num) AS num
FROM
    CountNums
WHERE
    num_count = 1;