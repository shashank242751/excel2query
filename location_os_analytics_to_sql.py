"""
LocationOsAnalyticsGenerator
Targets: analytics.location_os_analytics

Auto-Increment Analysis from analytics_backup_20261103(2).sql:
- Sequence: analytics.location_os_analytics_id_seq
- Column id SET DEFAULT nextval('analytics.location_os_analytics_id_seq'::regclass)
- Auto-Increment: YES
- Primary Key 'id' is omitted in INSERT statements.
- Date column name in DB: analytics_date (NOT date).

Filter Date:
- Extracted from Date as 'YYYY/MM' (e.g. 20261006 -> '2026/10')
"""
import os
import sys
from base_generator import BaseGenerator

class LocationOsAnalyticsGenerator(BaseGenerator):
    def __init__(self):
        super().__init__(
            table_name='analytics.location_os_analytics',
            sequence_name='analytics.location_os_analytics_id_seq',
            has_auto_increment=True,
            target_columns=[
                'analytics_date',
                'town_city',
                'country',
                'region',
                'operating_system',
                'new_users',
                'returning_users',
                'views',
                'filter_date'
            ]
        )

    def transform_row(self, row, index=0):
        cols = row['columns']
        if len(cols) < 8:
            return None
        parsed_date = self.parse_date(cols[0])
        if not parsed_date:
            return None
        town_city = cols[1]
        country = cols[2]
        region = cols[3]
        os_name = cols[4]
        new_users = self.sql_int(cols[5])
        returning_users = self.sql_int(cols[6])
        views = self.sql_int(cols[7])

        return [
            self.sql_string(parsed_date['iso_date']),
            self.sql_string(town_city),
            self.sql_string(country),
            self.sql_string(region),
            self.sql_string(os_name),
            new_users,
            returning_users,
            views,
            self.sql_string(parsed_date['filter_date'])
        ]

if __name__ == '__main__':
    base_dir = os.path.dirname(os.path.abspath(__file__))
    input_file = sys.argv[1] if len(sys.argv) > 1 else os.path.join(base_dir, 'excel', 'location_os_analytics.csv')
    output_file = sys.argv[2] if len(sys.argv) > 2 else os.path.join(base_dir, 'output_sql', 'insert_location_os_analytics.sql')

    print("Running LocationOsAnalyticsGenerator...")
    gen = LocationOsAnalyticsGenerator()
    out_path, stats = gen.generate_sql_file(input_file, output_file)
    print(f"Generated {stats['generated']} queries into {out_path}")

