/**
 * BrowserAnalyticsGenerator
 * Targets: analytics.browser_analytics
 * 
 * Auto-Increment Analysis from analytics_backup_20261103(2).sql:
 * - Table has sequence: analytics.browser_analytics_id_seq
 * - Column id SET DEFAULT nextval('analytics.browser_analytics_id_seq'::regclass)
 * - Auto-Increment: YES
 * - Query format: Omit 'id' so PostgreSQL sequence assigns auto-incremented primary key.
 * 
 * Filter Date:
 * - Extracted from Date column as 'YYYY/MM' (e.g. 20261006 -> '2026/10')
 */
const path = require('path');
const BaseGenerator = require('./base_generator');

class BrowserAnalyticsGenerator extends BaseGenerator {
  constructor() {
    super({
      tableName: 'analytics.browser_analytics',
      sequenceName: 'analytics.browser_analytics_id_seq',
      hasAutoIncrement: true,
      targetColumns: [
        'date',
        'browser',
        'new_users',
        'returning_users',
        'views',
        'filter_date'
      ]
    });
  }

  /**
   * Transforms a CSV row into target SQL values
   * CSV Columns: Date, Browser, New users, Returning users, Views
   */
  transformRow(row) {
    const cols = row.columns;
    if (cols.length < 5) return null;

    const rawDate = cols[0];
    const parsedDate = this.parseDate(rawDate);
    if (!parsedDate) return null;

    const browser = cols[1] || '(not set)';
    const newUsers = this.sqlInt(cols[2]);
    const returningUsers = this.sqlInt(cols[3]);
    const views = this.sqlInt(cols[4]);

    return [
      this.sqlString(parsedDate.isoDate),
      this.sqlString(browser),
      newUsers,
      returningUsers,
      views,
      this.sqlString(parsedDate.filterDate)
    ];
  }
}

// Standalone execution support
if (require.main === module) {
  const inputFile = process.argv[2] || path.join(__dirname, 'excel', 'browser_analytics.csv');
  const outputFile = process.argv[3] || path.join(__dirname, 'output_sql', 'insert_browser_analytics.sql');

  console.log('Running BrowserAnalyticsGenerator...');
  console.log(`Input:  ${inputFile}`);
  console.log(`Output: ${outputFile}`);

  const generator = new BrowserAnalyticsGenerator();
  const { outputFilePath, stats } = generator.generateSqlFile(inputFile, outputFile);

  console.log(`Generated ${stats.generated} queries successfully into: ${outputFilePath}`);
}

module.exports = BrowserAnalyticsGenerator;

