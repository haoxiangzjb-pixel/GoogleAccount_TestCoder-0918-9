-- SQL查询连接用户表和订单表
-- 假设存在两个表：users（用户表）和 orders（订单表）
-- 通过 user_id 字段进行连接

SELECT 
    u.id AS user_id,
    u.name AS user_name,
    u.email AS user_email,
    o.id AS order_id,
    o.order_date,
    o.total_amount,
    o.status
FROM users u
INNER JOIN orders o ON u.id = o.user_id
ORDER BY u.name, o.order_date DESC;
