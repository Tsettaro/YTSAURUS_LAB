USE primary;
PRAGMA yt.DefaultMemoryLimit = "1G";

-- Только page_view. Верните page, views и visits.
-- visits считает разные session_id на этой странице.
SELECT page, COUNT(*) AS views, COUNT(DISTINCT session_id) AS visits
FROM `//home/lab/events`
WHERE event_type = 'page_view'
GROUP BY page
ORDER BY views DESC, page
LIMIT 5;
