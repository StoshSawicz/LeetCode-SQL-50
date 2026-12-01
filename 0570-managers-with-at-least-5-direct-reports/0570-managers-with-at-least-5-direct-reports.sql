# Write your MySQL query statement below
SELECT a.name
FROM Employee AS a
JOIN Employee AS b
ON a.id = b.managerID
GROUP BY a.id
HAVING COUNT(*) >= 5;