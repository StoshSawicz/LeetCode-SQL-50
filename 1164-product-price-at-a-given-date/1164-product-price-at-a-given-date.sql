# Write your MySQL query statement below
WITH ProductList AS (
    SELECT 
        DISTINCT product_id
    FROM
        Products
), RecentChanges AS (
    SELECT
        product_id
        ,MAX(change_date) AS recent_changes
    FROM
        Products
    WHERE
        change_date <= '2019-08-16'
    GROUP BY
        product_id
)
SELECT
    l.product_id
    ,CASE WHEN r.recent_changes IS NULL THEN 10 ELSE p.new_price END AS price
FROM
    ProductList AS l
LEFT JOIN
    RecentChanges AS r
ON
    l.product_id = r.product_id
LEFT JOIN
    Products AS p
ON
    l.product_id = p.product_id
AND
    r.recent_changes = p.change_date;

