-- ================================================
-- Lesson_3_12_11_2026.sql

-- Практическое занятие 4: 
-- Вычисляемые поля, функции, агрегатные функции и 
-- группировка данных (GROUP BY / HAVING)

-- Среда: oracleapex.com
-- Дата: 12.11.2026
-- ================================================

-- ================================================
-- 1. Конкатенация полей и псевдонимы столбцов (AS)
-- ================================================

-- Выражение SELECT возвращает один вычисляемый столбец,
-- объединяющий название поставщика и страну в скобках:
SELECT vend_name || ' (' || vend_country || ')'
  FROM Vendors
 ORDER BY vend_name;

-- Функция RTRIM() отбрасывает все пробелы справа от значения
-- (актуально для полей фиксированной длины CHAR):
SELECT RTRIM(vend_name) || ' (' || RTRIM(vend_country) || ')'
  FROM Vendors
 ORDER BY vend_name;

-- Использование псевдонима (AS):
-- Столбец получает имя vend_title, по которому к нему может обращаться приложение:
SELECT RTRIM(vend_name) || ' (' || RTRIM(vend_country) || ')' AS vend_title
  FROM Vendors
 ORDER BY vend_name;

-- Применение строковой функции UPPER() для перевода текста в верхний регистр:
SELECT UPPER(RTRIM(vend_name)) || ' (' || RTRIM(vend_country) || ')' AS vend_title
  FROM Vendors
 ORDER BY vend_name;

SELECT vend_name, UPPER(vend_name) AS vend_name_upcase
  FROM Vendors
 ORDER BY vend_name;

-- Переименование столбцов с помощью псевдонимов:
SELECT vend_name AS Vendor
  FROM Vendors
 ORDER BY vend_name;

SELECT vend_name AS Поставщик
  FROM Vendors
 ORDER BY vend_name;


-- ================================================
-- 2. Выполнение математических вычислений
-- ================================================

-- Выборка всех позиций в заказе номер 20008:
SELECT prod_id, quantity, item_price  
  FROM OrderItems
 WHERE order_num = 20008;

-- Расчет итоговой стоимости по каждой позиции (цена * количество):
SELECT prod_id, 
       quantity, 
       item_price, 
       quantity * item_price AS expanded_price
  FROM OrderItems
 WHERE order_num = 20008;


-- ================================================
-- 3. Фонетический поиск по тексту: функция SOUNDEX()
-- ================================================

SELECT cust_name, cust_contact
  FROM Customers;

-- Точный поиск не вернет результата (в таблице записана Michelle Green):
SELECT cust_name, cust_contact
  FROM Customers
 WHERE cust_contact = 'Michael Green';

-- Поиск контактных лиц, имена которых звучат похоже на 'Michael Green':
SELECT cust_name, cust_contact
  FROM Customers
 WHERE SOUNDEX(cust_contact) = SOUNDEX('Michael Green');


-- ================================================
-- 4. Функции манипулирования датой и временем
-- ================================================

-- Список всех заказов, сделанных в 2026 году:
SELECT order_num  
  FROM Orders
 WHERE TO_NUMBER(TO_CHAR(order_date, 'YYYY')) = 2026;

-- Список всех заказов, сделанных в феврале (любого года):
SELECT order_num  
  FROM Orders
 WHERE TO_NUMBER(TO_CHAR(order_date, 'MM')) = 2;

-- Заказы за февраль 2026 года (сравнение чисел):
SELECT * 
  FROM Orders
 WHERE TO_NUMBER(TO_CHAR(order_date, 'YYYY')) = 2026
   AND TO_NUMBER(TO_CHAR(order_date, 'MM')) = 2;

-- Эквивалентный вариант без преобразования в число (сравнение строк):
SELECT * 
  FROM Orders
 WHERE TO_CHAR(order_date, 'YYYY') = '2026'
   AND TO_CHAR(order_date, 'MM') = '02';

-- Форматирование вывода даты и ограничение количества строк через ROWNUM:
SELECT order_date 
  FROM Orders;

/*
  ROWNUM — встроенный псевдостолбец Oracle, который автоматически присваивает
  порядковый номер каждой строке результата по мере её выборки (1, 2, 3...).
  WHERE ROWNUM <= 3 выводит только первые 3 строки для проверки формата.
*/
SELECT TO_CHAR(order_date, 'DD-MON-YYYY') AS formatted_date
  FROM Orders
 WHERE ROWNUM <= 3;

-- Вывод первых 3 строк с сортировкой по дате:
SELECT TO_CHAR(order_date, 'DD-MON-YYYY') AS formatted_date 
  FROM Orders
 WHERE ROWNUM <= 3
 ORDER BY order_date;


-- ================================================
-- 5. Использование статистических (агрегатных) функций
-- ================================================

SELECT prod_price FROM Products;

-- AVG(): средняя цена всех товаров
SELECT AVG(prod_price) AS avg_price  
  FROM Products;

-- ROUND(): округление средней цены до 2 знаков после запятой
SELECT ROUND(AVG(prod_price), 2) AS avg_price  
  FROM Products;

-- Средняя цена товаров только от производителя DLL01:
SELECT AVG(prod_price) AS avg_price 
  FROM Products
 WHERE vend_id = 'DLL01';

SELECT ROUND(AVG(prod_price), 2) AS avg_price 
  FROM Products
 WHERE vend_id = 'DLL01';

-- COUNT(): подсчет количества строк
-- COUNT(*) считает все строки таблицы (включая NULL):
SELECT COUNT(*) AS num_cust  
  FROM Customers;

-- COUNT(столбец) считает только строки, где значение не равно NULL (есть email):
SELECT COUNT(cust_email) AS num_cust 
  FROM Customers;

-- MAX() и MIN(): поиск наибольшего и наименьшего значения
SELECT MAX(prod_price) AS max_price 
  FROM Products;

SELECT MIN(prod_price) AS min_price 
  FROM Products;

-- Разница между COUNT(quantity) и SUM(quantity) на примере заказа 20008:
SELECT quantity
  FROM OrderItems
 WHERE order_num = 20008;

-- Количество позиций (строк) в заказе:
SELECT COUNT(quantity) AS item_count
  FROM OrderItems
 WHERE order_num = 20008;

-- Общее количество заказанных единиц товара (сумма значений quantity):
SELECT SUM(quantity) AS item_ordered  
  FROM OrderItems
 WHERE order_num = 20008;

-- SUM(item_price * quantity) возвращает общую сумму заказа:
SELECT SUM(item_price * quantity) AS total_price  
  FROM OrderItems
 WHERE order_num = 20008;

-- Округление числа через ROUND (выведет 12.6 без конечного нуля):
SELECT ROUND(SUM(item_price * quantity), 2) AS total_price
  FROM OrderItems
 WHERE order_num = 20008;

-- Форматирование вывода с гарантированными двумя знаками после запятой (12.60):
/*
  ROUND(..., 2) округляет число, но отбрасывает незначащий ноль на конце.
  TO_CHAR(..., 'FM9990.00') возвращает строку (VARCHAR2) ровно с двумя знаками:
    FM — убирает лишние пробелы в начале и конце;
    9  — цифра, если она есть;
    0  — обязательная цифра (если её нет, выводится 0).
*/
SELECT TO_CHAR(SUM(item_price * quantity), 'FM9990.00') AS total_price
  FROM OrderItems
 WHERE order_num = 20008;

-- Комбинирование нескольких агрегатных функций в одном запросе:
SELECT SUM(quantity)              AS item_ordered,
       SUM(item_price * quantity) AS total_price  
  FROM OrderItems
 WHERE order_num = 20008;

SELECT COUNT(quantity)            AS item_count,  
       SUM(quantity)              AS item_ordered,
       SUM(item_price * quantity) AS total_price
  FROM OrderItems
 WHERE order_num = 20008;


-- ================================================
-- 6. Вычисления по уникальным значениям (DISTINCT)
-- ================================================

/*
  Агрегатные функции работают в двух режимах:
    - ALL (по умолчанию) — учитывает все строки, включая дубликаты;
    - DISTINCT — учитывает только уникальные значения.
*/

-- Средняя цена всех товаров поставщика DLL01 (с учетом повторов):
SELECT AVG(prod_price) AS avg_price  
  FROM Products
 WHERE vend_id = 'DLL01';

-- Средняя цена только среди уникальных цен поставщика DLL01:
SELECT AVG(DISTINCT prod_price) AS avg_price  
  FROM Products
 WHERE vend_id = 'DLL01';

-- Сводная статистика по всей таблице Products:
SELECT COUNT(*)        AS num_items,
       MIN(prod_price) AS price_min,
       MAX(prod_price) AS price_max,
       AVG(prod_price) AS price_avg
  FROM Products;

SELECT COUNT(*) AS num_prods 
  FROM Products
 WHERE vend_id = 'DLL01';


-- ================================================
-- 7. Группировка данных: GROUP BY и HAVING
-- ================================================

-- Количество товаров по каждому поставщику:
SELECT vend_id, COUNT(*) AS num_prods  
  FROM Products
 GROUP BY vend_id;

-- Подсчет количества заказов по каждому клиенту:
SELECT * FROM Orders;

SELECT COUNT(*) AS orders
  FROM Orders;

SELECT cust_id, COUNT(*) AS orders
  FROM Orders
 GROUP BY cust_id;

-- Фильтрация групп с помощью HAVING 
-- (WHERE фильтрует строки, HAVING — группы):

-- Клиенты, сделавшие 2 и более заказов:
SELECT cust_id, COUNT(*) AS orders
  FROM Orders
 GROUP BY cust_id
HAVING COUNT(*) >= 2;

-- Комбинация WHERE (фильтр строк до группировки) и HAVING (фильтр групп после):
-- Поставщики, у которых есть 2 и более товара дороже $4.00:
SELECT vend_id, COUNT(*) AS num_prods
  FROM Products
 WHERE prod_price >= 4
 GROUP BY vend_id
HAVING COUNT(*) >= 2;

-- Для сравнения: 
-- без WHERE в выборку попадут поставщики 
-- с дешевыми товарами (< 4):
SELECT vend_id, COUNT(*) AS num_prods  
  FROM Products
 GROUP BY vend_id
HAVING COUNT(*) >= 2;

-- Заказы, содержащие 3 и более позиций:
SELECT order_num, COUNT(*) AS item_ordered
  FROM OrderItems
 GROUP BY order_num
HAVING COUNT(*) >= 3;

-- Тот же запрос с сортировкой по количеству позиций и 
-- номеру заказа:
SELECT order_num, COUNT(*) AS item_ordered
  FROM OrderItems
 GROUP BY order_num
HAVING COUNT(*) >= 3
 ORDER BY item_ordered, order_num;
