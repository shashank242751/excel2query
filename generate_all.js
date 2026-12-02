/**
 * Master Script: generate_all.js
 * Generates 1 single multi-row INSERT statement per table for all 4 tables.
 */
const fs = require('fs');
const path = require('path');

const BrowserAnalyticsGenerator = require('./browser_analytics_to_sql');
const DeviceUserAnalyticsGenerator = require('./device_user_analytics_to_sql');
const LocationOsAnalyticsGenerator = require('./location_os_analytics_to_sql');
const OsCountsGenerator = require('./os_counts_to_sql');

function runAll() {
  const excelDir = path.join(__dirname, 'excel');
  const outputDir = path.join(__dirname, 'output_sql');

  if (!fs.existsSync(outputDir)) {
    fs.mkdirSync(outputDir, { recursive: true });
  }

  const tasks = [
    {
      name: 'browser_analytics',
      generator: new BrowserAnalyticsGenerator(),
      inputFile: path.join(excelDir, 'browser_analytics.csv'),
      outputFile: path.join(outputDir, 'insert_browser_analytics.sql'),
    },
    {
      name: 'device_user_analytics',
      generator: new DeviceUserAnalyticsGenerator(),
      inputFile: path.join(excelDir, 'device_user_analytics.csv'),
      outputFile: path.join(outputDir, 'insert_device_user_analytics.sql'),
    },
    {
      name: 'location_os_analytics',
      generator: new LocationOsAnalyticsGenerator(),
      inputFile: path.join(excelDir, 'location_os_analytics.csv'),
      outputFile: path.join(outputDir, 'insert_location_os_analytics.sql'),
    },
    {
      name: 'os_counts',
      generator: new OsCountsGenerator(),
      inputFile: path.join(excelDir, 'os_counts.csv'),
      outputFile: path.join(outputDir, 'insert_os_counts.sql'),
    },
  ];

  console.log('================================================================');
  console.log('  EXCEL / CSV TO SQL QUERY GENERATOR (1 INSERT Per Table)');
  console.log('================================================================');

  const combinedQueries = [
    '-- ========================================================',
    '-- COMBINED SCRIPT: 4 MULTI-ROW INSERTS FOR 4 TABLES',
    `-- Generated on: ${new Date().toISOString()}`,
    '-- ========================================================',
    'BEGIN;\n',
  ];

  let totalDataRows = 0;

  for (const task of tasks) {
    if (!fs.existsSync(task.inputFile)) {
      console.warn(`[WARN] Input file not found: ${task.inputFile}`);
      continue;
    }

    console.log(`\n▶ Processing [${task.name}]...`);
    const { outputFilePath, stats } = task.generator.generateSqlFile(task.inputFile, task.outputFile);
    console.log(`  ✓ Table:         ${task.generator.tableName}`);
    console.log(`  ✓ Auto-Inc (id): ${task.generator.hasAutoIncrement ? 'YES (omitted id from insert)' : 'NO'}`);
    console.log(`  ✓ Input:         ${path.basename(task.inputFile)} (${stats.totalRows} data rows)`);
    console.log(`  ✓ Output:        ${path.basename(outputFilePath)} (1 multi-row INSERT, ${stats.insertedRows} rows)`);

    totalDataRows += stats.insertedRows;

    const fileSql = fs.readFileSync(outputFilePath, 'utf8');
    combinedQueries.push(fileSql);
  }

  combinedQueries.push('\nCOMMIT;\n');
  const combinedFilePath = path.join(outputDir, 'all_inserts.sql');
  fs.writeFileSync(combinedFilePath, combinedQueries.join('\n'), 'utf8');

  console.log('\n================================================================');
  console.log(`✔ Finished! Generated 1 multi-row INSERT for each of the 4 tables.`);
  console.log(`✔ Total data rows inserted across all tables: ${totalDataRows}`);
  console.log(`✔ Combined SQL script: ${combinedFilePath}`);
  console.log('================================================================');
}

if (require.main === module) {
  runAll();
}

module.exports = runAll;
