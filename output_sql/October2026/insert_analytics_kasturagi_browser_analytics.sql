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
