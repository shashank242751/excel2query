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
