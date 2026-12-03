WITH Categories AS(
    SELECT 
        'Low Salary' AS category
    UNION ALL
    SELECT
        'Average Salary'
    UNION ALL
    SELECT
        'High Salary'
),
Counts AS (
    SELECT
        account_id
        ,CASE WHEN income < 20000 THEN 'Low Salary' WHEN income > 50000 THEN 'High Salary' ELSE 'Average Salary' END AS category
    FROM
        Accounts
    GROUP BY
        account_id
)
SELECT
    a.category
    ,IFNULL(COUNT(CASE WHEN b.account_id IS NOT NULL THEN 1 END),0) AS accounts_count
FROM 
    Categories AS a
LEFT JOIN
    Counts AS b
ON
    a.category = b.category
GROUP BY
    a.category
ORDER BY
    accounts_count DESC;