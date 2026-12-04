# Write your MySQL query statement below
SELECT
    *
FROM
    Users
WHERE
    REGEXP_LIKE(mail,'^[a-zA-Z][a-zA-Z-_.[0-9]]*@leetcode[.]com$', 'c')