-- ========================================================
-- COMBINED INSERT SCRIPT FOR ANALYTICS_KASTURAGI SCHEMA
-- Location names in Japanese matching 9th month style
-- ========================================================
BEGIN;

-- ========================================================
-- Target Table: analytics_kasturagi.browser_analytics
-- Auto-Increment (id): YES (handled automatically by sequence, omitted in insert)
-- Sequence: N/A
-- Source File: analytics_kasturagi.browser_analytics.csv
-- Target Month: 2026/10 (Month 11 excluded)
-- Total Rows in CSV: 10
-- Inserted Rows in Query: 10
-- Excluded/Skipped Rows: 0
-- ========================================================

INSERT INTO analytics_kasturagi.browser_analytics (date, browser, new_users, returning_users, views, filter_date) VALUES
  ('2026-10-23', 'Chrome', 4, 2, 15, '2026/10'),
  ('2026-10-23', 'Edge', 1, 0, 16, '2026/10'),
  ('2026-10-26', 'Chrome', 2, 2, 7, '2026/10'),
  ('2026-10-26', 'Edge', 2, 0, 29, '2026/10'),
  ('2026-10-26', 'Safari', 2, 1, 23, '2026/10'),
  ('2026-10-27', 'Chrome', 3, 2, 61, '2026/10'),
  ('2026-10-27', 'Safari (in-app)', 1, 0, 2, '2026/10'),
  ('2026-10-28', 'Chrome', 0, 1, 20, '2026/10'),
  ('2026-10-29', 'Chrome', 1, 2, 14, '2026/10'),
  ('2026-10-30', 'Chrome', 2, 3, 41, '2026/10');


-- ========================================================
-- Target Table: analytics_kasturagi.device_user_analytics
-- Auto-Increment (id): YES (handled automatically by sequence, omitted in insert)
-- Sequence: N/A
-- Source File: analytics_kasturagi.device_user_analytics.csv
-- Target Month: 2026/10 (Month 11 excluded)
-- Total Rows in CSV: 10
-- Inserted Rows in Query: 10
-- Excluded/Skipped Rows: 0
-- ========================================================

INSERT INTO analytics_kasturagi.device_user_analytics (date, device_category, new_users, returning_users, views, filter_date) VALUES
  ('2026-10-23', 'desktop', 3, 2, 27, '2026/10'),
  ('2026-10-23', 'mobile', 2, 1, 4, '2026/10'),
  ('2026-10-26', 'desktop', 4, 3, 53, '2026/10'),
  ('2026-10-26', 'mobile', 2, 0, 6, '2026/10'),
  ('2026-10-27', 'desktop', 3, 2, 61, '2026/10'),
  ('2026-10-27', 'tablet', 1, 0, 2, '2026/10'),
  ('2026-10-28', 'desktop', 0, 1, 20, '2026/10'),
  ('2026-10-29', 'desktop', 1, 2, 14, '2026/10'),
  ('2026-10-30', 'desktop', 2, 2, 36, '2026/10'),
  ('2026-10-30', 'mobile', 0, 1, 5, '2026/10');


-- ========================================================
-- Target Table: analytics_kasturagi.location_os_analytics
-- Auto-Increment (id): YES (handled automatically by sequence, omitted in insert)
-- Sequence: N/A
-- Source File: analytics_kasturagi.location_os_analytics.csv
-- Target Month: 2026/10 (Month 11 excluded)
-- Total Rows in CSV: 21
-- Inserted Rows in Query: 21
-- Excluded/Skipped Rows: 0
-- ========================================================

INSERT INTO analytics_kasturagi.location_os_analytics (analytics_date, town_city, country, region, operating_system, new_users, returning_users, views, filter_date) VALUES
  ('2026-10-23', '(not set)', '(not set)', '(not set)', 'Android', 2, 0, 4, '2026/10'),
  ('2026-10-23', 'ベンガルール', 'インド', 'カルナータカ', 'Macintosh', 1, 2, 9, '2026/10'),
  ('2026-10-23', 'ベンガルール', 'インド', 'カルナータカ', 'Windows', 2, 0, 18, '2026/10'),
  ('2026-10-26', 'ベンガルール', 'インド', 'カルナータカ', 'Macintosh', 0, 2, 1, '2026/10'),
  ('2026-10-26', 'ベンガルール', 'インド', 'カルナータカ', 'Windows', 1, 0, 2, '2026/10'),
  ('2026-10-26', '江東区', '日本', '東京', 'Macintosh', 0, 1, 4, '2026/10'),
  ('2026-10-26', '港区', '日本', '東京', 'Macintosh', 1, 0, 17, '2026/10'),
  ('2026-10-26', '三沢', '日本', '青森', 'iOS', 1, 0, 2, '2026/10'),
  ('2026-10-26', '名護', '日本', '沖縄', 'Windows', 1, 0, 13, '2026/10'),
  ('2026-10-26', '大阪', '日本', '大阪', 'Windows', 1, 0, 16, '2026/10'),
  ('2026-10-26', '大阪', '日本', '大阪', 'iOS', 1, 0, 4, '2026/10'),
  ('2026-10-27', '(not set)', '中国', '(not set)', 'Linux', 1, 0, 2, '2026/10'),
  ('2026-10-27', 'ベンガルール', 'インド', 'カルナータカ', 'Windows', 1, 2, 54, '2026/10'),
  ('2026-10-27', '福岡', '日本', '福岡', 'iOS', 1, 0, 2, '2026/10'),
  ('2026-10-27', '大阪', '日本', '大阪', 'Windows', 1, 0, 5, '2026/10'),
  ('2026-10-28', 'ベンガルール', 'インド', 'カルナータカ', 'Windows', 0, 1, 20, '2026/10'),
  ('2026-10-29', 'ベンガルール', 'インド', 'カルナータカ', 'Macintosh', 1, 2, 14, '2026/10'),
  ('2026-10-30', 'ベンガルール', 'インド', 'カルナータカ', 'Macintosh', 1, 1, 30, '2026/10'),
  ('2026-10-30', 'ベンガルール', 'インド', 'カルナータカ', 'Windows', 0, 1, 4, '2026/10'),
  ('2026-10-30', '名古屋', '日本', '愛知', 'Windows', 1, 0, 2, '2026/10'),
  ('2026-10-30', '名古屋', '日本', '愛知', 'iOS', 0, 1, 5, '2026/10');


COMMIT;
