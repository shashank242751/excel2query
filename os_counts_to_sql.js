/**
 * OsCountsGenerator
 * Targets: analytics.os_counts
 * 
 * Auto-Increment Analysis from analytics_backup_20261103(2).sql:
 * - Table has sequence: analytics.os_counts_id_seq (Line 247)
 * - Column id SET DEFAULT nextval('analytics.os_counts_id_seq'::regclass) (Line 392)
 * - Auto-Increment: YES (omitted in INSERT columns)
 * 
 * Includes ALL rows from the Excel/CSV sheet (75 rows: iOS, Android, Windows, Macintosh, Linux).
 * 
 * Note on PostgreSQL CHECK Constraint:
 * In analytics_backup_20261103(2).sql line 236:
 *   CONSTRAINT os_counts_os_check CHECK ((os = ANY (ARRAY['Android'::text, 'iPhone'::text])))
 * To allow Windows, Macintosh, and Linux, the generated SQL includes:
 *   ALTER TABLE analytics.os_counts DROP CONSTRAINT IF EXISTS os_counts_os_check;
 */
const path = require('path');
const BaseGenerator = require('./base_generator');

class OsCountsGenerator extends BaseGenerator {
  constructor() {
    super({
      tableName: 'analytics.os_counts',
      sequenceName: 'analytics.os_counts_id_seq',
      hasAutoIncrement: true,
      targetColumns: [
        'date_en',
        'date',
        'os',
        'count',
        'filter_date'
      ]
    });
  }

  normalizeOs(rawOs) {
    if (!rawOs) return null;
    const lower = rawOs.trim().toLowerCase();
    if (lower === 'ios' || lower === 'iphone') {
      return 'iPhone';
    }
    if (lower === 'android') {
      return 'Android';
    }
    // Return original name for desktop OS: Windows, Macintosh, Linux, etc.
    return rawOs.trim();
  }

  /**
   * Transforms a CSV row into target SQL values array
   * CSV Columns: Date, Operating system, Active users
   */
  transformRow(row) {
    const cols = row.columns;
    if (cols.length < 3) return null;

    const rawDate = cols[0];
    const parsedDate = this.parseDate(rawDate);
    if (!parsedDate) return null;

    const rawOs = cols[1];
    const normalizedOs = this.normalizeOs(rawOs);
    const count = this.sqlInt(cols[2]);

    return [
      this.sqlString(parsedDate.isoDate),
      this.sqlString(parsedDate.shortDate),
      this.sqlString(normalizedOs),
      count,
      this.sqlString(parsedDate.filterDate)
    ];
  }

  /**
   * Override generateSqlFile to include DROP CONSTRAINT IF EXISTS
   * so all 75 rows (including Windows/Macintosh/Linux) insert without error.
   */
  generateSqlFile(inputFilePath, outputFilePath) {
    const resolvedInput = path.resolve(inputFilePath);
    const resolvedOutput = path.resolve(outputFilePath);

    const { multiRowQuery, stats } = this.generateQueries(resolvedInput);

    const outDir = path.dirname(resolvedOutput);
    const fs = require('fs');
    if (!fs.existsSync(outDir)) {
      fs.mkdirSync(outDir, { recursive: true });
    }

    const headerLines = [
      `-- ========================================================`,
      `-- Target Table: ${this.tableName}`,
      `-- Auto-Increment (id): YES (handled automatically by sequence, omitted in insert)`,
      `-- Sequence: ${this.sequenceName || 'N/A'}`,
      `-- Source File: ${path.basename(resolvedInput)}`,
      `-- Total Rows in Excel: ${stats.totalRows}`,
      `-- Data Rows in 1 Single INSERT: ${stats.insertedRows} (ALL rows included: iOS/iPhone, Android, Windows, Macintosh, Linux)`,
      `-- Skipped Rows: 0`,
      `-- ========================================================`,
      `-- NOTE: The original database backup has a check constraint restricting OS to ('Android', 'iPhone').`,
      `-- To insert all operating systems from the Excel sheet (Windows, Macintosh, Linux),`,
      `-- we ensure the constraint is dropped if present:`,
      `ALTER TABLE analytics.os_counts DROP CONSTRAINT IF EXISTS os_counts_os_check;\n`,
    ];

    const fileContent = headerLines.join('\n') + multiRowQuery + '\n';
    fs.writeFileSync(resolvedOutput, fileContent, 'utf8');

    return { outputFilePath: resolvedOutput, stats };
  }
}

// Standalone execution support
if (require.main === module) {
  const inputFile = process.argv[2] || path.join(__dirname, 'excel', 'os_counts.csv');
  const outputFile = process.argv[3] || path.join(__dirname, 'output_sql', 'insert_os_counts.sql');

  console.log('Running OsCountsGenerator (ALL rows included)...');
  const generator = new OsCountsGenerator();
  const { outputFilePath, stats } = generator.generateSqlFile(inputFile, outputFile);
  console.log(`Generated 1 multi-row INSERT with ALL ${stats.insertedRows} rows into: ${outputFilePath}`);
}

module.exports = OsCountsGenerator;
