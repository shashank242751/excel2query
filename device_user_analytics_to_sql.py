"""
DeviceUserAnalyticsGenerator
Targets: analytics.device_user_analytics

Auto-Increment Analysis from analytics_backup_20261103(2).sql:
- Sequence: analytics.device_user_analytics_id_seq
- Column id SET DEFAULT nextval('analytics.device_user_analytics_id_seq'::regclass)
- Auto-Increment: YES
- Primary Key 'id' is omitted in INSERT statements.

Filter Date:
- Extracted from Date as 'YYYY/MM' (e.g. 20261006 -> '2026/10')
"""
import os
import sys
from base_generator import BaseGenerator

class DeviceUserAnalyticsGenerator(BaseGenerator):
    def __init__(self):
        super().__init__(
            table_name='analytics.device_user_analytics',
            sequence_name='analytics.device_user_analytics_id_seq',
            has_auto_increment=True,
            target_columns=[
                'date',
                'device_category',
                'new_users',
                'returning_users',
                'views',
                'filter_date'
            ]
        )

    def transform_row(self, row, index=0):
        cols = row['columns']
        if len(cols) < 5:
            return None
        parsed_date = self.parse_date(cols[0])
        if not parsed_date:
            return None
        device_category = cols[1] if cols[1] else 'desktop'
        new_users = self.sql_int(cols[2])
        returning_users = self.sql_int(cols[3])
        views = self.sql_int(cols[4])

        return [
            self.sql_string(parsed_date['iso_date']),
            self.sql_string(device_category),
            new_users,
            returning_users,
            views,
            self.sql_string(parsed_date['filter_date'])
        ]

if __name__ == '__main__':
    base_dir = os.path.dirname(os.path.abspath(__file__))
    input_file = sys.argv[1] if len(sys.argv) > 1 else os.path.join(base_dir, 'excel', 'device_user_analytics.csv')
    output_file = sys.argv[2] if len(sys.argv) > 2 else os.path.join(base_dir, 'output_sql', 'insert_device_user_analytics.sql')

    print("Running DeviceUserAnalyticsGenerator...")
    gen = DeviceUserAnalyticsGenerator()
    out_path, stats = gen.generate_sql_file(input_file, output_file)
    print(f"Generated {stats['generated']} queries into {out_path}")

