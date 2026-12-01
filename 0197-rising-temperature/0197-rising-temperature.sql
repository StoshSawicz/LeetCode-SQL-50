# Write your MySQL query statement below
SELECT a.ID
FROM Weather AS a
JOIN Weather AS b
ON DATE_ADD(a.recordDate, INTERVAL -1 DAY) = b.recordDate
WHERE a.temperature > b.temperature;