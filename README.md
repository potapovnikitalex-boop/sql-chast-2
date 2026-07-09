# Домашнее задание к занятию `SQL. Часть 2` - `Никифоров Роман Сергеевич`

Все запросы выполнены на PostgreSQL 16 к учебной базе данных `pagila` (та же база, что использовалась в задании «SQL. Часть 1»).

---

### Задание 1

	Одним запросом получите информацию о магазине, в котором обслуживается более 300 покупателей, и выведите в результат следующую информацию:
	- фамилия и имя сотрудника из этого магазина;
	- город нахождения магазина;
	- количество пользователей, закреплённых в этом магазине.

```sql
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
```

Результат:

| first_name | last_name | city       | customer_count |
| ----------- | --------- | ---------- | --------------- |
| Mike        | Hillyer   | Lethbridge | 326             |

[1.sql](/sql-chast-2/1.sql)

---

### Задание 2

	Получите количество фильмов, продолжительность которых больше средней продолжительности всех фильмов.

```sql
SELECT count(*) AS films_longer_than_avg
FROM film
WHERE length > (SELECT avg(length) FROM film);
```

Средняя продолжительность фильма — `115.27` минуты.

Результат:

| films_longer_than_avg |
| ---------------------- |
| 489                     |

[2.sql](/sql-chast-2/2.sql)

---

### Задание 3

	Получите информацию, за какой месяц была получена наибольшая сумма платежей, и добавьте информацию по количеству аренд за этот месяц.

```sql
SELECT
    to_char(date_trunc('month', p.payment_date), 'YYYY-MM') AS month,
    sum(p.amount) AS total_amount,
    count(DISTINCT r.rental_id) AS rentals_count
FROM payment p
JOIN rental r ON r.rental_id = p.rental_id
GROUP BY 1
ORDER BY total_amount DESC
LIMIT 1;
```

Результат:

| month   | total_amount | rentals_count |
| ------- | ------------- | --------------- |
| 2015-04 | 28559.46       | 6752             |

[3.sql](/sql-chast-2/3.sql)

---

## Дополнительные задания (со звёздочкой*)

### Задание 4*

	Посчитайте количество продаж, выполненных каждым продавцом. Добавьте вычисляемую колонку «Премия». Если количество продаж превышает 8000, то значение в колонке будет «Да», иначе должно быть значение «Нет».

```sql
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
```

Результат:

| staff_id | first_name | last_name | sales_count | Премия |
| -------- | ---------- | --------- | ------------ | ------- |
| 1        | Mike       | Hillyer   | 8057         | Да      |
| 2        | Jon        | Stephens  | 7992         | Нет     |

[4.sql](/sql-chast-2/4.sql)

---

### Задание 5*

	Найдите фильмы, которые ни разу не брали в аренду.

```sql
SELECT f.film_id, f.title
FROM film f
LEFT JOIN inventory i ON i.film_id = f.film_id
LEFT JOIN rental r ON r.inventory_id = i.inventory_id
WHERE r.rental_id IS NULL
ORDER BY f.title;
```

Результат — 43 фильма (полный список — в файле запроса):

| film_id | title             |
| ------- | ----------------- |
| 1       | ACADEMY DINOSAUR   |
| 14      | ALICE FANTASIA     |
| 33      | APOLLO TEEN        |
| ...     | ...                |
| 955     | WALLS ARTIST       |

[5.sql](/sql-chast-2/5.sql)

---
