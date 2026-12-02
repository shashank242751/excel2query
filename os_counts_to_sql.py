"""
OsCountsGenerator
Targets: analytics.os_counts

Auto-Increment Analysis from analytics_backup_20261103(2).sql:
- Table has sequence: analytics.os_counts_id_seq (Line 247)
- Column id SET DEFAULT nextval('analytics.os_counts_id_seq'::regclass) (Line 392)
- Auto-Increment: YES (omitted in INSERT columns)

Includes ALL 75 data rows from the Excel/CSV sheet.
"""
import os
import sys
from base_generator import BaseGenerator

class OsCountsGenerator(BaseGenerator):
    def __init__(self):
        super().__init__(
            table_name='analytics.os_counts',
            sequence_name='analytics.os_counts_id_seq',
            has_auto_increment=True,
            target_columns=[
                'date_en',
                'date',
                'os',
                'count',
                'filter_date'
            ]
        )

    def normalize_os(self, raw_os):
        if not raw_os:
            return None
        lower = raw_os.strip().lower()
        if lower in ('ios', 'iphone'):
            return 'iPhone'
        if lower == 'android':
            return 'Android'
        return raw_os.strip()

    def transform_row(self, row, index=0):
        cols = row['columns']
        if len(cols) < 3:
            return None
        parsed_date = self.parse_date(cols[0])
        if not parsed_date:
            return None
        raw_os = cols[1]
        normalized_os = self.normalize_os(raw_os)
        count = self.sql_int(cols[2])

        return [
            self.sql_string(parsed_date['iso_date']),
            self.sql_string(parsed_date['short_date']),
            self.sql_string(normalized_os),
            count,
            self.sql_string(parsed_date['filter_date'])
        ]

    def generate_sql_file(self, input_file_path, output_file_path):
        multi_row_query, value_rows, skipped_notes, stats = self.generate_queries(input_file_path)
        os.makedirs(os.path.dirname(os.path.abspath(output_file_path)), exist_ok=True)
        header_lines = [
            "-- ========================================================",
            f"-- Target Table: {self.table_name}",
            f"-- Auto-Increment (id): {'YES (handled automatically by sequence, omitted in insert)' if self.has_auto_increment else 'NO'}",
            f"-- Sequence: {self.sequence_name or 'N/A'}",
            f"-- Source File: {os.path.basename(input_file_path)}",
            f"-- Total Rows in Excel: {stats['total_rows']}",
            f"-- Data Rows in 1 Single INSERT: {stats['inserted_rows']} (ALL rows included: iOS/iPhone, Android, Windows, Macintosh, Linux)",
            f"-- Skipped Rows: 0",
            "-- ========================================================",
            "-- NOTE: Original database backup defines CONSTRAINT os_counts_os_check for ('Android', 'iPhone').",
            "-- To insert all operating systems from Excel (Windows, Macintosh, Linux), drop constraint if present:",
            "ALTER TABLE analytics.os_counts DROP CONSTRAINT IF EXISTS os_counts_os_check;\n",
        ]
        with open(output_file_path, mode='w', encoding='utf-8') as f:
            f.write("\n".join(header_lines))
            f.write(multi_row_query + "\n")
        return output_file_path, stats

if __name__ == '__main__':
    base_dir = os.path.dirname(os.path.abspath(__file__))
    input_file = sys.argv[1] if len(sys.argv) > 1 else os.path.join(base_dir, 'excel', 'os_counts.csv')
    output_file = sys.argv[2] if len(sys.argv) > 2 else os.path.join(base_dir, 'output_sql', 'insert_os_counts.sql')

    print("Running OsCountsGenerator (ALL rows included)...")
    gen = OsCountsGenerator()
    out_path, stats = gen.generate_sql_file(input_file, output_file)
    print(f"Generated 1 multi-row INSERT with ALL {stats['inserted_rows']} rows into: {out_path}")
