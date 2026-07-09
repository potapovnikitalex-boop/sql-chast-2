-- Задание 2
-- Количество фильмов, продолжительность которых больше средней продолжительности всех фильмов.

SELECT count(*) AS films_longer_than_avg
FROM film
WHERE length > (SELECT avg(length) FROM film);

-- Средняя продолжительность фильма для справки:
-- SELECT round(avg(length), 2) FROM film;  -- 115.27

-- Результат:
--  films_longer_than_avg
-- ------------------------
--                     489
