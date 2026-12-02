# Write your MySQL query statement below
WITH FirstOrder AS (
    SELECT 
        customer_id
        ,MIN(order_date) AS first_order
    FROM
        Delivery
    GROUP BY
        customer_id
)
SELECT
    ROUND((COUNT(CASE WHEN order_date = customer_pref_delivery_date THEN 1 END) / COUNT(*)*100),2) AS immediate_percentage
FROM 
    Delivery AS d
JOIN 
    FirstOrder AS f
ON
    d.customer_id = f.customer_id
AND
    d.order_date = f.first_order;



