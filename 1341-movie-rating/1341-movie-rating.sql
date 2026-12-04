# Write your MySQL query statement below
WITH HighestFebRating AS(
    SELECT 
        m.title AS results
    FROM
        Movies AS m
    JOIN
        MovieRating AS r
    ON
        m.movie_id = r.movie_id
    WHERE
        created_at BETWEEN '2020-02-01' AND '2020-02-29'
    GROUP BY
        m.title
    ORDER BY
        SUM(r.rating) / COUNT(*) DESC
        ,m.title
    LIMIT
        1
), MostReviews AS (
    SELECT
        u.name AS results
    FROM
        Users AS u
    JOIN
        MovieRating AS r
    ON
        u.user_id = r.user_id
    GROUP BY
        u.name
    ORDER BY
        COUNT(*) DESC
        ,u.name
    LIMIT 
        1
)
SELECT
    *
FROM
    MostReviews
UNION ALL
SELECT
    *
FROM
    HighestFebRating;
