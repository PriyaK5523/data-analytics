USE sales_project;
SELECT
    s.order_id,
    s.customer_name,
    s.total_price,
    c.total_spent
FROM sales AS s
INNER JOIN (
    SELECT
        customer_name,
        SUM(total_price) AS total_spent
    FROM sales
    GROUP BY customer_name
) AS c
ON s.customer_name = c.customer_name
ORDER BY c.total_spent DESC
LIMIT 10;