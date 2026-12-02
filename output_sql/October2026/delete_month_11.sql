-- ========================================================
-- DELETE QUERIES TO REMOVE MONTH 11 (2026/11) DATA FROM SERVER
-- ========================================================

-- 1. Delete from browser_analytics (the 5 rows: IDs 188, 189, 190, 191, 192 shown in your pgAdmin)
DELETE FROM analytics.browser_analytics 
WHERE filter_date = '2026/11';

-- Alternatively, delete by specific ID or date:
-- DELETE FROM analytics.browser_analytics WHERE id IN (188, 189, 190, 191, 192);
-- DELETE FROM analytics.browser_analytics WHERE date >= '2026-11-01';


-- ========================================================
-- IF YOU ALSO INSERTED INTO THE OTHER 3 TABLES:
-- ========================================================

-- 2. Delete from device_user_analytics (4 rows)
DELETE FROM analytics.device_user_analytics 
WHERE filter_date = '2026/11';

-- 3. Delete from location_os_analytics (8 rows)
DELETE FROM analytics.location_os_analytics 
WHERE filter_date = '2026/11';

-- 4. Delete from os_counts (5 rows)
DELETE FROM analytics.os_counts 
WHERE filter_date = '2026/11';

