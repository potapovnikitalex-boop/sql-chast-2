-- Задание 1
-- Информация о магазине, в котором обслуживается более 300 покупателей:
-- фамилия и имя сотрудника этого магазина, город магазина, количество покупателей.

SELECT
    s.first_name,
    s.last_name,
    c.city,
    cnt.customer_count
FROM store st
JOIN staff s ON s.store_id = st.store_id
JOIN address a ON a.address_id = st.address_id
JOIN city c ON c.city_id = a.city_id
JOIN (
    SELECT store_id, count(*) AS customer_count
    FROM customer
    GROUP BY store_id
    HAVING count(*) > 300
) cnt ON cnt.store_id = st.store_id;

-- Результат:
--  first_name | last_name |    city    | customer_count
-- ------------+-----------+------------+----------------
--  Mike       | Hillyer   | Lethbridge |            326
