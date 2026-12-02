"""
Master Script: generate_all.py
Generates 1 single multi-row INSERT statement per table for all 4 tables.
"""
import os
from datetime import datetime

from browser_analytics_to_sql import BrowserAnalyticsGenerator
from device_user_analytics_to_sql import DeviceUserAnalyticsGenerator
from location_os_analytics_to_sql import LocationOsAnalyticsGenerator
from os_counts_to_sql import OsCountsGenerator

def run_all():
    base_dir = os.path.dirname(os.path.abspath(__file__))
    excel_dir = os.path.join(base_dir, 'excel')
    output_dir = os.path.join(base_dir, 'output_sql')
    os.makedirs(output_dir, exist_ok=True)

    tasks = [
        {
            'name': 'browser_analytics',
            'generator': BrowserAnalyticsGenerator(),
            'input_file': os.path.join(excel_dir, 'browser_analytics.csv'),
            'output_file': os.path.join(output_dir, 'insert_browser_analytics.sql')
        },
        {
            'name': 'device_user_analytics',
            'generator': DeviceUserAnalyticsGenerator(),
            'input_file': os.path.join(excel_dir, 'device_user_analytics.csv'),
            'output_file': os.path.join(output_dir, 'insert_device_user_analytics.sql')
        },
        {
            'name': 'location_os_analytics',
            'generator': LocationOsAnalyticsGenerator(),
            'input_file': os.path.join(excel_dir, 'location_os_analytics.csv'),
            'output_file': os.path.join(output_dir, 'insert_location_os_analytics.sql')
        },
        {
            'name': 'os_counts',
            'generator': OsCountsGenerator(),
            'input_file': os.path.join(excel_dir, 'os_counts.csv'),
            'output_file': os.path.join(output_dir, 'insert_os_counts.sql')
        }
    ]

    print("================================================================")
    print("  EXCEL / CSV TO SQL QUERY GENERATOR (1 INSERT Per Table - Python)")
    print("================================================================")

    combined_queries = [
        "-- ========================================================",
        "-- COMBINED SCRIPT: 4 MULTI-ROW INSERTS FOR 4 TABLES",
        f"-- Generated on: {datetime.now().isoformat()}",
        "-- ========================================================",
        "BEGIN;\n"
    ]

    total_data_rows = 0

    for task in tasks:
        if not os.path.exists(task['input_file']):
            print(f"[WARN] Input file not found: {task['input_file']}")
            continue

        print(f"\n▶ Processing [{task['name']}]...")
        out_path, stats = task['generator'].generate_sql_file(task['input_file'], task['output_file'])
        print(f"  ✓ Table:         {task['generator'].table_name}")
        print(f"  ✓ Auto-Inc (id): {'YES (omitted id from insert)' if task['generator'].has_auto_increment else 'NO'}")
        print(f"  ✓ Input:         {os.path.basename(task['input_file'])} ({stats['total_rows']} data rows)")
        print(f"  ✓ Output:        {os.path.basename(out_path)} (1 multi-row INSERT, {stats['inserted_rows']} rows)")

        total_data_rows += stats['inserted_rows']

        with open(out_path, mode='r', encoding='utf-8') as f:
            combined_queries.append(f.read())

    combined_queries.append("\nCOMMIT;\n")
    combined_path = os.path.join(output_dir, 'all_inserts.sql')
    with open(combined_path, mode='w', encoding='utf-8') as f:
        f.write("\n".join(combined_queries))

    print("\n================================================================")
    print(f"✔ Finished! Generated 1 multi-row INSERT for each of the 4 tables.")
    print(f"✔ Total data rows inserted across all tables: {total_data_rows}")
    print(f"✔ Combined SQL script: {combined_path}")
    print("================================================================")

if __name__ == '__main__':
    run_all()
