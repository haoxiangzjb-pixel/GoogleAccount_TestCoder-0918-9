-- SQL Query to join Users and Orders tables
-- This query connects users with their respective orders

SELECT 
    u.user_id,
    u.username,
    u.email,
    o.order_id,
    o.order_date,
    o.total_amount,
    o.status
FROM 
    users u
LEFT JOIN 
    orders o ON u.user_id = o.user_id
ORDER BY 
    u.user_id, o.order_date DESC;

-- Alternative query: Inner join to show only users who have placed orders
/*
SELECT 
    u.user_id,
    u.username,
    u.email,
    o.order_id,
    o.order_date,
    o.total_amount,
    o.status
FROM 
    users u
INNER JOIN 
    orders o ON u.user_id = o.user_id
ORDER BY 
    o.order_date DESC;
*/