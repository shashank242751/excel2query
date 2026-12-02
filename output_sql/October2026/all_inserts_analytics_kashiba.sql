-- ========================================================
-- COMBINED INSERT SCRIPT FOR ANALYTICS_KASHIBA SCHEMA
-- Target Month: 2026/10 (Full October: Oct 1 to Oct 31)
-- ========================================================
BEGIN;

-- ========================================================
-- Target Table: analytics_kashiba.browser_analytics
-- Auto-Increment (id): YES (handled automatically by sequence, omitted in insert)
-- Sequence: N/A
-- Source File: analytics_kashiba.browser_analytics.csv
-- Target Month: 2026/10 (Month 11 excluded)
-- Total Rows in CSV: 31
-- Inserted Rows in Query: 31
-- Excluded/Skipped Rows: 0
-- ========================================================

INSERT INTO analytics_kashiba.browser_analytics (date, browser, new_users, returning_users, views, filter_date) VALUES
  ('2026-10-01', '(not set)', 0, 3, 0, '2026/10'),
  ('2026-10-02', '(not set)', 0, 2, 1, '2026/10'),
  ('2026-10-03', '(not set)', 0, 2, 2, '2026/10'),
  ('2026-10-04', '(not set)', 16, 26, 64, '2026/10'),
  ('2026-10-05', '(not set)', 1, 7, 7, '2026/10'),
  ('2026-10-06', '(not set)', 0, 2, 5, '2026/10'),
  ('2026-10-07', '(not set)', 0, 3, 5, '2026/10'),
  ('2026-10-08', '(not set)', 0, 1, 2, '2026/10'),
  ('2026-10-09', '(not set)', 0, 3, 7, '2026/10'),
  ('2026-10-10', '(not set)', 0, 1, 0, '2026/10'),
  ('2026-10-11', '(not set)', 0, 1, 1, '2026/10'),
  ('2026-10-12', '(not set)', 1, 2, 11, '2026/10'),
  ('2026-10-13', '(not set)', 1, 4, 5, '2026/10'),
  ('2026-10-14', '(not set)', 0, 3, 14, '2026/10'),
  ('2026-10-15', '(not set)', 1, 3, 7, '2026/10'),
  ('2026-10-16', '(not set)', 1, 2, 9, '2026/10'),
  ('2026-10-17', '(not set)', 0, 2, 4, '2026/10'),
  ('2026-10-18', '(not set)', 0, 2, 6, '2026/10'),
  ('2026-10-19', '(not set)', 0, 2, 2, '2026/10'),
  ('2026-10-20', '(not set)', 0, 5, 8, '2026/10'),
  ('2026-10-21', '(not set)', 0, 5, 9, '2026/10'),
  ('2026-10-22', '(not set)', 3, 4, 13, '2026/10'),
  ('2026-10-23', '(not set)', 0, 2, 5, '2026/10'),
  ('2026-10-24', '(not set)', 1, 0, 0, '2026/10'),
  ('2026-10-25', '(not set)', 0, 2, 2, '2026/10'),
  ('2026-10-26', '(not set)', 0, 3, 1, '2026/10'),
  ('2026-10-27', '(not set)', 2, 5, 20, '2026/10'),
  ('2026-10-28', '(not set)', 1, 5, 9, '2026/10'),
  ('2026-10-29', '(not set)', 0, 3, 6, '2026/10'),
  ('2026-10-30', '(not set)', 1, 6, 19, '2026/10'),
  ('2026-10-31', '(not set)', 2, 2, 6, '2026/10');


-- ========================================================
-- Target Table: analytics_kashiba.device_user_analytics
-- Auto-Increment (id): YES (handled automatically by sequence, omitted in insert)
-- Sequence: N/A
-- Source File: analytics_kashiba.device_user_analytics.csv
-- Target Month: 2026/10 (Month 11 excluded)
-- Total Rows in CSV: 32
-- Inserted Rows in Query: 32
-- Excluded/Skipped Rows: 0
-- ========================================================

INSERT INTO analytics_kashiba.device_user_analytics (date, device_category, new_users, returning_users, views, filter_date) VALUES
  ('2026-10-01', 'mobile', 0, 3, 0, '2026/10'),
  ('2026-10-02', 'mobile', 0, 2, 1, '2026/10'),
  ('2026-10-03', 'mobile', 0, 2, 2, '2026/10'),
  ('2026-10-04', 'mobile', 16, 26, 64, '2026/10'),
  ('2026-10-05', 'mobile', 1, 7, 7, '2026/10'),
  ('2026-10-06', 'mobile', 0, 2, 5, '2026/10'),
  ('2026-10-07', 'mobile', 0, 3, 5, '2026/10'),
  ('2026-10-08', 'mobile', 0, 1, 2, '2026/10'),
  ('2026-10-09', 'mobile', 0, 3, 7, '2026/10'),
  ('2026-10-10', 'mobile', 0, 1, 0, '2026/10'),
  ('2026-10-11', 'mobile', 0, 1, 1, '2026/10'),
  ('2026-10-12', 'mobile', 1, 2, 11, '2026/10'),
  ('2026-10-13', 'mobile', 1, 4, 5, '2026/10'),
  ('2026-10-14', 'mobile', 0, 3, 14, '2026/10'),
  ('2026-10-15', 'mobile', 1, 3, 7, '2026/10'),
  ('2026-10-16', 'mobile', 1, 2, 9, '2026/10'),
  ('2026-10-17', 'mobile', 0, 2, 4, '2026/10'),
  ('2026-10-18', 'mobile', 0, 2, 6, '2026/10'),
  ('2026-10-19', 'mobile', 0, 2, 2, '2026/10'),
  ('2026-10-20', 'mobile', 0, 5, 8, '2026/10'),
  ('2026-10-21', 'mobile', 0, 4, 9, '2026/10'),
  ('2026-10-21', 'tablet', 0, 1, 0, '2026/10'),
  ('2026-10-22', 'mobile', 3, 4, 13, '2026/10'),
  ('2026-10-23', 'mobile', 0, 2, 5, '2026/10'),
  ('2026-10-24', 'mobile', 1, 0, 0, '2026/10'),
  ('2026-10-25', 'mobile', 0, 2, 2, '2026/10'),
  ('2026-10-26', 'mobile', 0, 3, 1, '2026/10'),
  ('2026-10-27', 'mobile', 2, 5, 20, '2026/10'),
  ('2026-10-28', 'mobile', 1, 5, 9, '2026/10'),
  ('2026-10-29', 'mobile', 0, 3, 6, '2026/10'),
  ('2026-10-30', 'mobile', 1, 6, 19, '2026/10'),
  ('2026-10-31', 'mobile', 2, 2, 6, '2026/10');


-- ========================================================
-- Target Table: analytics_kashiba.location_os_analytics
-- Auto-Increment (id): YES (handled automatically by sequence, omitted in insert)
-- Sequence: N/A
-- Source File: analytics_kashiba.location_os_analytics.csv
-- Target Month: 2026/10 (Month 11 excluded)
-- Total Rows in CSV: 105
-- Inserted Rows in Query: 105
-- Excluded/Skipped Rows: 0
-- ========================================================

INSERT INTO analytics_kashiba.location_os_analytics (analytics_date, town_city, country, region, operating_system, new_users, returning_users, views, filter_date) VALUES
  ('2026-10-01', '(not set)', 'Japan', 'Tokyo', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-01', 'Kyoto', 'Japan', 'Kyoto', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-01', 'Nara', 'Japan', 'Nara', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-02', 'Kashiba', 'Japan', 'Nara', 'Android', 0, 1, 1, '2026/10'),
  ('2026-10-02', 'Suginami City', 'Japan', 'Tokyo', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-03', 'Nara', 'Japan', 'Nara', 'Android', 0, 1, 2, '2026/10'),
  ('2026-10-03', 'Tawaramoto', 'Japan', 'Nara', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-04', '(not set)', 'Japan', 'Tokyo', 'Android', 1, 2, 10, '2026/10'),
  ('2026-10-04', '(not set)', 'Japan', 'Tokyo', 'iOS', 2, 3, 0, '2026/10'),
  ('2026-10-04', 'Chiyoda City', 'Japan', 'Tokyo', 'iOS', 1, 1, 0, '2026/10'),
  ('2026-10-04', 'Hiroshima', 'Japan', 'Hiroshima', 'iOS', 1, 1, 0, '2026/10'),
  ('2026-10-04', 'Ichihara', 'Japan', 'Chiba', 'Android', 1, 1, 6, '2026/10'),
  ('2026-10-04', 'Kashiba', 'Japan', 'Nara', 'iOS', 0, 2, 0, '2026/10'),
  ('2026-10-04', 'Kawasaki', 'Japan', 'Kanagawa', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-04', 'Kishiwada', 'Japan', 'Osaka', 'Android', 0, 1, 3, '2026/10'),
  ('2026-10-04', 'Kobe', 'Japan', 'Hyogo', 'Android', 2, 1, 5, '2026/10'),
  ('2026-10-04', 'Kobe', 'Japan', 'Hyogo', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-04', 'Kyoto', 'Japan', 'Kyoto', 'Android', 1, 0, 4, '2026/10'),
  ('2026-10-04', 'Kyoto', 'Japan', 'Kyoto', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-04', 'Nagoya', 'Japan', 'Aichi', 'Android', 1, 1, 6, '2026/10'),
  ('2026-10-04', 'Nagoya', 'Japan', 'Aichi', 'iOS', 2, 2, 0, '2026/10'),
  ('2026-10-04', 'Nara', 'Japan', 'Nara', 'Android', 0, 1, 0, '2026/10'),
  ('2026-10-04', 'Nara', 'Japan', 'Nara', 'iOS', 1, 3, 0, '2026/10'),
  ('2026-10-04', 'Osaka', 'Japan', 'Osaka', 'Android', 1, 2, 28, '2026/10'),
  ('2026-10-04', 'Osaka', 'Japan', 'Osaka', 'iOS', 2, 4, 0, '2026/10'),
  ('2026-10-04', 'Sakai', 'Japan', 'Osaka', 'Android', 0, 0, 2, '2026/10'),
  ('2026-10-04', 'Suginami City', 'Japan', 'Tokyo', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-04', 'Yao', 'Japan', 'Osaka', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-05', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 1, 5, '2026/10'),
  ('2026-10-05', 'Kashiba', 'Japan', 'Nara', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-05', 'Kashihara', 'Japan', 'Nara', 'iOS', 1, 0, 0, '2026/10'),
  ('2026-10-05', 'Kobe', 'Japan', 'Hyogo', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-05', 'Nagoya', 'Japan', 'Aichi', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-05', 'Nara', 'Japan', 'Nara', 'Android', 0, 1, 2, '2026/10'),
  ('2026-10-05', 'Nara', 'Japan', 'Nara', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-05', 'Osaka', 'Japan', 'Osaka', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-06', '(not set)', 'Japan', 'Tokyo', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-06', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 1, 5, '2026/10'),
  ('2026-10-07', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 2, 5, '2026/10'),
  ('2026-10-07', 'Nagoya', 'Japan', 'Aichi', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-08', 'Osaka', 'Japan', 'Osaka', 'Android', 0, 1, 2, '2026/10'),
  ('2026-10-09', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 1, 5, '2026/10'),
  ('2026-10-09', 'Osaka', 'Japan', 'Osaka', 'Android', 0, 1, 2, '2026/10'),
  ('2026-10-09', 'Osaka', 'Japan', 'Osaka', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-10', 'Saitama', 'Japan', 'Saitama', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-11', '(not set)', 'Japan', 'Tokyo', 'Android', 0, 0, 1, '2026/10'),
  ('2026-10-11', '(not set)', 'Japan', 'Tokyo', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-12', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 1, 5, '2026/10'),
  ('2026-10-12', 'Iruma', 'Japan', 'Saitama', 'Android', 1, 0, 6, '2026/10'),
  ('2026-10-12', 'Osaka', 'Japan', 'Osaka', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-13', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 1, 5, '2026/10'),
  ('2026-10-13', 'Bengaluru', 'India', 'Karnataka', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-13', 'Kashiba', 'Japan', 'Nara', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-13', 'Kyoto', 'Japan', 'Kyoto', 'iOS', 1, 0, 0, '2026/10'),
  ('2026-10-13', 'Shinjuku City', 'Japan', 'Tokyo', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-14', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 2, 12, '2026/10'),
  ('2026-10-14', 'Nara', 'Japan', 'Nara', 'Android', 0, 1, 2, '2026/10'),
  ('2026-10-15', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 1, 7, '2026/10'),
  ('2026-10-15', 'Bengaluru', 'India', 'Karnataka', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-15', 'Nara', 'Japan', 'Nara', 'iOS', 1, 1, 0, '2026/10'),
  ('2026-10-16', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 1, 5, '2026/10'),
  ('2026-10-16', 'Kashiba', 'Japan', 'Nara', 'Android', 1, 0, 2, '2026/10'),
  ('2026-10-16', 'Kitakyushu', 'Japan', 'Fukuoka', 'Android', 0, 1, 2, '2026/10'),
  ('2026-10-17', 'Kashiba', 'Japan', 'Nara', 'Android', 0, 1, 4, '2026/10'),
  ('2026-10-17', 'Nara', 'Japan', 'Nara', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-18', '(not set)', 'Japan', 'Tokyo', 'Android', 0, 1, 2, '2026/10'),
  ('2026-10-18', 'Kashihara', 'Japan', 'Nara', 'Android', 0, 1, 4, '2026/10'),
  ('2026-10-19', 'Kashiba', 'Japan', 'Nara', 'Android', 0, 1, 2, '2026/10'),
  ('2026-10-19', 'Shinjuku City', 'Japan', 'Tokyo', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-20', 'Echizen', 'Japan', 'Fukui', 'Android', 0, 1, 2, '2026/10'),
  ('2026-10-20', 'Kashiba', 'Japan', 'Nara', 'Android', 0, 2, 4, '2026/10'),
  ('2026-10-20', 'Kitanagoya', 'Japan', 'Aichi', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-20', 'Osaka', 'Japan', 'Osaka', 'Android', 0, 1, 2, '2026/10'),
  ('2026-10-21', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 1, 5, '2026/10'),
  ('2026-10-21', 'Kobe', 'Japan', 'Hyogo', 'Android', 0, 1, 2, '2026/10'),
  ('2026-10-21', 'Nara', 'Japan', 'Nara', 'iOS', 0, 2, 0, '2026/10'),
  ('2026-10-21', 'Sabae', 'Japan', 'Fukui', 'Android', 0, 1, 2, '2026/10'),
  ('2026-10-22', 'Amagasaki', 'Japan', 'Hyogo', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-22', 'Bengaluru', 'India', 'Karnataka', 'Android', 2, 3, 13, '2026/10'),
  ('2026-10-22', 'Bengaluru', 'India', 'Karnataka', 'iOS', 1, 0, 0, '2026/10'),
  ('2026-10-23', '(not set)', 'Japan', 'Tokyo', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-23', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 1, 5, '2026/10'),
  ('2026-10-24', 'Kanazawa', 'Japan', 'Ishikawa', 'iOS', 1, 0, 0, '2026/10'),
  ('2026-10-25', '(not set)', 'Japan', 'Tokyo', 'Android', 0, 1, 2, '2026/10'),
  ('2026-10-25', 'Nara', 'Japan', 'Nara', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-26', 'Nara', 'Japan', 'Nara', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-26', 'Osaka', 'Japan', 'Osaka', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-26', 'Setagaya City', 'Japan', 'Tokyo', 'Android', 0, 1, 1, '2026/10'),
  ('2026-10-27', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 3, 14, '2026/10'),
  ('2026-10-27', 'Guayaquil', 'Ecuador', 'Guayas', 'Android', 1, 0, 6, '2026/10'),
  ('2026-10-27', 'Nara', 'Japan', 'Nara', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-27', 'Osaka', 'Japan', 'Osaka', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-27', 'Toyama', 'Japan', 'Toyama', 'iOS', 1, 0, 0, '2026/10'),
  ('2026-10-28', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 3, 9, '2026/10'),
  ('2026-10-28', 'Nagoya', 'Japan', 'Aichi', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-28', 'Nara', 'Japan', 'Nara', 'iOS', 1, 1, 0, '2026/10'),
  ('2026-10-29', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 2, 6, '2026/10'),
  ('2026-10-29', 'Shizuoka', 'Japan', 'Shizuoka', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-30', 'Bengaluru', 'India', 'Karnataka', 'Android', 1, 3, 19, '2026/10'),
  ('2026-10-30', 'Bengaluru', 'India', 'Karnataka', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-30', 'Nagoya', 'Japan', 'Aichi', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-30', 'Takamatsu', 'Japan', 'Kagawa', 'iOS', 0, 1, 0, '2026/10'),
  ('2026-10-31', 'Bengaluru', 'India', 'Karnataka', 'iOS', 1, 1, 0, '2026/10'),
  ('2026-10-31', 'Kashiba', 'Japan', 'Nara', 'Android', 0, 1, 2, '2026/10'),
  ('2026-10-31', 'Nara', 'Japan', 'Nara', 'Android', 1, 0, 4, '2026/10');


COMMIT;
