USE primary;
PRAGMA yt.DefaultMemoryLimit = "1G";

-- Свяжите `//home/lab/sessions` и `//home/lab/funnel` по session_id.
-- Оставьте визиты с добавлением в корзину. Брошенная корзина означает buy_flag = 0.
-- Выведите device, carts, abandoned, abandon_pct. Делите на carts, без округления.
-- Сортируйте по abandon_pct DESC, device.
SELECT
    s.device AS device,
    COUNT(*) AS carts,
    SUM(CASE WHEN f.buy_flag = 0 THEN 1 ELSE 0 END) AS abandoned,
    100.0 * SUM(CASE WHEN f.buy_flag = 0 THEN 1 ELSE 0 END) / COUNT(*) AS abandon_pct
FROM `//home/lab/sessions` AS s
INNER JOIN `//home/lab/funnel` AS f ON s.session_id = f.session_id
WHERE f.cart_flag = 1
GROUP BY s.device
ORDER BY abandon_pct DESC, device;
