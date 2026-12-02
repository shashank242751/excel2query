"""
BaseGenerator - Base class for parsing Google Analytics / Excel CSV exports
and generating PostgreSQL multi-row INSERT queries (1 INSERT per table).
"""
import os
import re
import csv
from datetime import datetime

class BaseGenerator:
    def __init__(self, table_name, sequence_name=None, has_auto_increment=True, target_columns=None, target_filter_date='2026/10'):
        self.table_name = table_name
        self.sequence_name = sequence_name
        self.has_auto_increment = has_auto_increment
        self.target_columns = target_columns or []
        self.target_filter_date = target_filter_date

    def parse_csv_line(self, line):
        reader = csv.reader([line])
        for row in reader:
            return [c.strip() for c in row]
        return []

    def load_csv_rows(self, file_path):
        valid_rows = []
        header = None
        with open(file_path, mode='r', encoding='utf-8') as f:
            for raw_line in f:
                line = raw_line.strip()
                if not line or line.startswith('#'):
                    continue
                columns = self.parse_csv_line(line)
                if not header:
                    header = columns
                    continue
                if any(re.search(r'grand total', c, re.IGNORECASE) for c in columns) or not columns[0]:
                    continue
                valid_rows.append({'header': header, 'columns': columns})
        return valid_rows

    def parse_date(self, raw_date):
        if not raw_date:
            return None
        cleaned = str(raw_date).strip()
        if re.match(r'^\d{8}$', cleaned):
            yyyy = cleaned[:4]
            mm = cleaned[4:6]
            dd = cleaned[6:8]
            return {
                'iso_date': f"{yyyy}-{mm}-{dd}",
                'filter_date': f"{yyyy}/{mm}",
                'short_date': f"{yyyy[2:4]}/{mm}"
            }
        m = re.match(r'^(\d{4})[-/](\d{1,2})[-/](\d{1,2})', cleaned)
        if m:
            yyyy = m.group(1)
            mm = m.group(2).zfill(2)
            dd = m.group(3).zfill(2)
            return {
                'iso_date': f"{yyyy}-{mm}-{dd}",
                'filter_date': f"{yyyy}/{mm}",
                'short_date': f"{yyyy[2:4]}/{mm}"
            }
        return None

    def sql_string(self, val):
        if val is None:
            return 'NULL'
        s = str(val).strip()
        if s.upper() == 'NULL' or s == '':
            return 'NULL'
        escaped = s.replace("'", "''")
        return f"'{escaped}'"

    def sql_int(self, val):
        if val is None or str(val).strip() == '':
            return 0
        try:
            return int(float(str(val).replace(',', '')))
        except ValueError:
            return 0

    def build_multi_row_insert_query(self, rows_values):
        if not rows_values:
            return ""
        cols = ", ".join(self.target_columns)
        value_lines = ",\n".join(f"  ({', '.join(str(v) for v in vals)})" for vals in rows_values)
        return f"INSERT INTO {self.table_name} ({cols}) VALUES\n{value_lines};"

    def transform_row(self, row, index=0):
        raise NotImplementedError("Subclasses must implement transform_row")

    def generate_queries(self, input_file_path):
        rows = self.load_csv_rows(input_file_path)
        value_rows = []
        skipped_notes = []
        stats = {
            'total_rows': len(rows),
            'inserted_rows': 0,
            'skipped_rows': 0
        }
        for i, row in enumerate(rows):
            raw_date = row['columns'][0]
            parsed_date = self.parse_date(raw_date)

            # Exclude non-target month (e.g. Month 11)
            if self.target_filter_date and parsed_date and parsed_date['filter_date'] != self.target_filter_date:
                stats['skipped_rows'] += 1
                skipped_notes.append(f"Date {parsed_date['iso_date']}: Excluded (not in target month {self.target_filter_date})")
                continue

            result = self.transform_row(row, i)
            if result:
                if isinstance(result, list):
                    value_rows.append(result)
                    stats['inserted_rows'] += 1
                elif isinstance(result, dict) and result.get('skipped'):
                    stats['skipped_rows'] += 1
                    if result.get('reason'):
                        skipped_notes.append(result['reason'])
            else:
                stats['skipped_rows'] += 1

        multi_row_query = self.build_multi_row_insert_query(value_rows)
        return multi_row_query, value_rows, skipped_notes, stats

    def generate_sql_file(self, input_file_path, output_file_path):
        multi_row_query, value_rows, skipped_notes, stats = self.generate_queries(input_file_path)
        os.makedirs(os.path.dirname(os.path.abspath(output_file_path)), exist_ok=True)
        header_lines = [
            "-- ========================================================",
            f"-- Target Table: {self.table_name}",
            f"-- Auto-Increment (id): {'YES (handled automatically by sequence, omitted in insert)' if self.has_auto_increment else 'NO'}",
            f"-- Sequence: {self.sequence_name or 'N/A'}",
            f"-- Source File: {os.path.basename(input_file_path)}",
            f"-- Target Month: {self.target_filter_date or 'ALL'} (Month 11 excluded)",
            f"-- Total Rows in CSV: {stats['total_rows']}",
            f"-- Inserted Rows in Query: {stats['inserted_rows']}",
            f"-- Excluded/Skipped Rows: {stats['skipped_rows']}",
            "-- ========================================================",
        ]
        if skipped_notes:
            header_lines.append("-- Notes on excluded rows (e.g. November rows):")
            for note in skipped_notes:
                header_lines.append(f"--   * {note}")
        header_lines.append("\n")

        with open(output_file_path, mode='w', encoding='utf-8') as f:
            f.write("\n".join(header_lines))
            f.write(multi_row_query + "\n")
        return output_file_path, stats
