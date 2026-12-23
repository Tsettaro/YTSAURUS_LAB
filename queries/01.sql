USE primary;
PRAGMA yt.DefaultMemoryLimit = "1G";

-- Один сеанс соответствует одному визиту. За день пользователь может прийти несколько раз.
-- Выведите visit_date, visits, visitors. Замените ___ в коде.
SELECT visit_date, COUNT(*) AS visits, COUNT(DISTINCT user_id) AS visitors
FROM `//home/lab/sessions`
GROUP BY visit_date
ORDER BY visit_date;
