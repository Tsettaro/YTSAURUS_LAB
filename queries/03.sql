USE primary;
PRAGMA yt.DefaultMemoryLimit = "1G";

-- Все визиты, включая визиты без корзины. Флаг равен 1, если событие было, иначе 0.
-- Используйте MAX и CASE. Повторные add_to_cart в одном визите дают один флаг.
-- Поля funnel: session_id, cart_flag для add_to_cart и buy_flag для purchase.
INSERT INTO `//home/lab/funnel` WITH TRUNCATE
SELECT
    session_id,
    MAX(CASE WHEN event_type = 'add_to_cart' THEN 1 ELSE 0 END) AS cart_flag,
    MAX(CASE WHEN event_type = 'purchase' THEN 1 ELSE 0 END) AS buy_flag
FROM `//home/lab/events`
GROUP BY session_id;

COMMIT;

-- Выведите одну строку с итогами по визитам: visits, carts, orders.
SELECT COUNT(*) AS visits, SUM(cart_flag) AS carts, SUM(buy_flag) AS orders
FROM `//home/lab/funnel`;
