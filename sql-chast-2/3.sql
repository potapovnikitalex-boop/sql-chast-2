-- Задание 3
-- Месяц, за который была получена наибольшая сумма платежей,
-- и количество аренд за этот месяц.

SELECT
    to_char(date_trunc('month', p.payment_date), 'YYYY-MM') AS month,
    sum(p.amount) AS total_amount,
    count(DISTINCT r.rental_id) AS rentals_count
FROM payment p
JOIN rental r ON r.rental_id = p.rental_id
GROUP BY 1
ORDER BY total_amount DESC
LIMIT 1;

-- Результат:
--  month   | total_amount | rentals_count
-- ---------+--------------+---------------
--  2015-04 |     28559.46 |          6752
