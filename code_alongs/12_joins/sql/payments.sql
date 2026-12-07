SELECT
    c.first_name || ', ' || c.last_name as customer_name,
    ROUND(SUM(p.amount),2) as amount
FROM 
    src.customer c
    LEFT JOIN src.payment p ON c.customer_id = p.customer_id
GROUP BY 
    c.customer_id, c.first_name, c.last_name
ORDER BY 
    amount DESC;

