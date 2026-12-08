SELECT table_name
FROM user_tables
WHERE table_name IN
('CUSTOMERS', 'ORDERS', 'ORDERITEMS')
ORDER BY table_name;


-- ================================================
-- 8. Проверка структуры OrderItems
-- ================================================

SELECT column_name, data_type, data_length, nullable
FROM user_tab_columns
WHERE table_name = 'ORDERITEMS';


-- ================================================
-- 9. Проверка первичных и внешних ключей
-- ================================================

SELECT constraint_name, constraint_type,
       table_name, r_constraint_name
FROM user_constraints
WHERE table_name IN
('CUSTOMERS', 'ORDERS', 'ORDERITEMS');


-- ================================================
-- 10. Проверка добавленных данных
-- ================================================

SELECT * FROM Customers;

SELECT * FROM Orders;

SELECT * FROM OrderItems;


-- ================================================
-- 11. Проверка количества записей
-- ================================================

SELECT 'CUSTOMERS' AS table_name,
       COUNT(*) AS total FROM Customers
UNION ALL
SELECT 'ORDERS', COUNT(*) FROM Orders
UNION ALL
SELECT 'ORDERITEMS', COUNT(*) FROM OrderItems;

-- ================================================
-- Конец задания №1
-- ================================================
