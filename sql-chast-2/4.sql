-- Задание 4*
-- Количество продаж, выполненных каждым продавцом.
-- Вычисляемая колонка «Премия»: «Да», если продаж больше 8000, иначе «Нет».

SELECT
    p.staff_id,
    s.first_name,
    s.last_name,
    count(*) AS sales_count,
    CASE WHEN count(*) > 8000 THEN 'Да' ELSE 'Нет' END AS "Премия"
FROM payment p
JOIN staff s ON s.staff_id = p.staff_id
GROUP BY p.staff_id, s.first_name, s.last_name
ORDER BY p.staff_id;

-- Результат:
--  staff_id | first_name | last_name | sales_count | Премия
-- ----------+------------+-----------+-------------+--------
--         1 | Mike       | Hillyer   |        8057 | Да
--         2 | Jon        | Stephens  |        7992 | Нет
