# Write your MySQL query statement below
WITH FriendPairings AS (
    SELECT
        requester_id AS friend1
        ,accepter_id AS friend2
    FROM
        RequestAccepted
    UNION ALL
    SELECT
        accepter_id AS friend1
        ,requester_id AS friend2
    FROM
        RequestAccepted
)
SELECT
    friend1 AS id
    ,COUNT(*) AS num
FROM
    FriendPairings
GROUP BY
    friend1
ORDER BY
    COUNT(*) DESC
LIMIT
    1;