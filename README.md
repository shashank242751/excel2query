# Excel / CSV to SQL Multi-Row INSERT Query Generator

Generates **1 single multi-row `INSERT` statement per table** from Google Analytics Excel/CSV exports for 4 target PostgreSQL tables, verified against [`analytics_backup_20261103(2).sql`](file:///D:/Excel_To_Query/analytics_backup_20261103(2).sql).

---

## 1. Auto-Increment Verification in [`analytics_backup_20261103(2).sql`](file:///D:/Excel_To_Query/analytics_backup_20261103(2).sql)

**Yes, ALL 4 tables have `id` as auto-increment.**

| Table Name | DDL Line in Backup | Sequence Definition | Sequence Default Binding (`ALTER TABLE`) | Auto-Increment? | Query Handling |
|---|---|---|---|---|---|
| **`analytics.browser_analytics`** | Line 42 | `analytics.browser_analytics_id_seq` (Line 60) | Line 360: `ALTER TABLE ONLY analytics.browser_analytics ALTER COLUMN id SET DEFAULT nextval('analytics.browser_analytics_id_seq'::regclass);` | **YES** | `id` is omitted |
| **`analytics.device_user_analytics`** | Line 84 | `analytics.device_user_analytics_id_seq` (Line 102) | Line 368: `ALTER TABLE ONLY analytics.device_user_analytics ALTER COLUMN id SET DEFAULT nextval('analytics.device_user_analytics_id_seq'::regclass);` | **YES** | `id` is omitted |
| **`analytics.location_os_analytics`** | Line 127 | `analytics.location_os_analytics_id_seq` (Line 149) | Line 376: `ALTER TABLE ONLY analytics.location_os_analytics ALTER COLUMN id SET DEFAULT nextval('analytics.location_os_analytics_id_seq'::regclass);` | **YES** | `id` is omitted |
| **`analytics.os_counts`** | Line 229 | `analytics.os_counts_id_seq` (Line 247) | Line 392: `ALTER TABLE ONLY analytics.os_counts ALTER COLUMN id SET DEFAULT nextval('analytics.os_counts_id_seq'::regclass);` | **YES** | `id` is omitted |

Because every table defines its primary key as `DEFAULT nextval(...)`, `id` is excluded from the `INSERT INTO table (columns...)` clause so the PostgreSQL engine automatically assigns unique incremental IDs.

---

## 2. Multi-Row INSERT Structure (1 Query Per Table)

Instead of individual insert queries per row, each program generates **one single batch `INSERT` statement** containing all data rows:

```sql
INSERT INTO analytics.browser_analytics (date, browser, new_users, returning_users, views, filter_date) VALUES
  ('2026-10-06', '(not set)', 2, 2, 2, '2026/10'),
  ('2026-10-06', 'Chrome', 4, 4, 38, '2026/10'),
  ...
  ('2026-11-02', 'Edge', 0, 1, 2, '2026/11');
```

---

## 3. How to Run

### Run All 4 Generators at Once:
```powershell
node D:\Excel_To_Query\generate_all.js
```
*(Or with Python: `python D:\Excel_To_Query\generate_all.py`)*

### Run Individually:
```powershell
node D:\Excel_To_Query\browser_analytics_to_sql.js
node D:\Excel_To_Query\device_user_analytics_to_sql.js
node D:\Excel_To_Query\location_os_analytics_to_sql.js
node D:\Excel_To_Query\os_counts_to_sql.js
```

---

## 4. Output SQL Files

Generated in [`output_sql/`](file:///D:/Excel_To_Query/output_sql/):
- [`insert_browser_analytics.sql`](file:///D:/Excel_To_Query/output_sql/insert_browser_analytics.sql): 1 INSERT query (84 rows)
- [`insert_device_user_analytics.sql`](file:///D:/Excel_To_Query/output_sql/insert_device_user_analytics.sql): 1 INSERT query (50 rows)
- [`insert_location_os_analytics.sql`](file:///D:/Excel_To_Query/output_sql/insert_location_os_analytics.sql): 1 INSERT query (162 rows)
- [`insert_os_counts.sql`](file:///D:/Excel_To_Query/output_sql/insert_os_counts.sql): 1 INSERT query (44 rows; non-mobile rows skipped due to database CHECK constraint)
- [`all_inserts.sql`](file:///D:/Excel_To_Query/output_sql/all_inserts.sql): All 4 multi-row insert statements wrapped in `BEGIN; ... COMMIT;`
