# Write your MySQL query statement below
WITH DistinctProducts AS (
    SELECT 
        COUNT(DISTINCT product_key) AS num_products
    FROM
        Product
)
SELECT
    c.customer_id
FROM
    Customer AS c
JOIN
    DistinctProducts AS d
GROUP BY
    customer_id
HAVING COUNT(DISTINCT product_key) = MAX(d.num_products);