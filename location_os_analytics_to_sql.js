/**
 * LocationOsAnalyticsGenerator
 * Targets: analytics.location_os_analytics
 * 
 * Auto-Increment Analysis from analytics_backup_20261103(2).sql:
 * - Table has sequence: analytics.location_os_analytics_id_seq
 * - Column id SET DEFAULT nextval('analytics.location_os_analytics_id_seq'::regclass)
 * - Auto-Increment: YES
 * - Column created_at SET DEFAULT CURRENT_TIMESTAMP
 * - Note on Date column: Target column in DB is 'analytics_date', NOT 'date'.
 * - Query format: Omit 'id' and 'created_at' to allow PostgreSQL sequence and defaults to populate them.
 * 
 * Filter Date:
 * - Extracted from Date column as 'YYYY/MM' (e.g. 20261006 -> '2026/10')
 */
const path = require('path');
const BaseGenerator = require('./base_generator');

class LocationOsAnalyticsGenerator extends BaseGenerator {
  constructor() {
    super({
      tableName: 'analytics.location_os_analytics',
      sequenceName: 'analytics.location_os_analytics_id_seq',
      hasAutoIncrement: true,
      targetColumns: [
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
    });
  }

  /**
   * Transforms a CSV row into target SQL values
   * CSV Columns: Date, Town/City, Country, Region, Operating system, New users, Returning users, Views
   */
  transformRow(row) {
    const cols = row.columns;
    if (cols.length < 8) return null;

    const rawDate = cols[0];
    const parsedDate = this.parseDate(rawDate);
    if (!parsedDate) return null;

    const townCity = cols[1];
    const country = cols[2];
    const region = cols[3];
    const os = cols[4];
    const newUsers = this.sqlInt(cols[5]);
    const returningUsers = this.sqlInt(cols[6]);
    const views = this.sqlInt(cols[7]);

    return [
      this.sqlString(parsedDate.isoDate),
      this.sqlString(townCity),
      this.sqlString(country),
      this.sqlString(region),
      this.sqlString(os),
      newUsers,
      returningUsers,
      views,
      this.sqlString(parsedDate.filterDate)
    ];
  }
}

// Standalone execution support
if (require.main === module) {
  const inputFile = process.argv[2] || path.join(__dirname, 'excel', 'location_os_analytics.csv');
  const outputFile = process.argv[3] || path.join(__dirname, 'output_sql', 'insert_location_os_analytics.sql');

  console.log('Running LocationOsAnalyticsGenerator...');
  console.log(`Input:  ${inputFile}`);
  console.log(`Output: ${outputFile}`);

  const generator = new LocationOsAnalyticsGenerator();
  const { outputFilePath, stats } = generator.generateSqlFile(inputFile, outputFile);

  console.log(`Generated ${stats.generated} queries successfully into: ${outputFilePath}`);
}

module.exports = LocationOsAnalyticsGenerator;

