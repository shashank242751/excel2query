/**
 * generate_november_2026.js
 * Generates SQL multi-row INSERT scripts for November 2026 (2026/11) across all 3 schemas:
 *   - analytics (Gose)
 *   - analytics_kashiba (Kashiba)
 *   - analytics_kasturagi (Kasturagi)
 *
 * All location_os_analytics entries are automatically translated to Japanese
 * using convert_location_names.js, matching the 9th-month backup style.
 */
const fs = require('fs');
const path = require('path');
const BaseGenerator = require('./base_generator');
const { countryMap, regionMap, cityMap, translateLocation, generateUpdateSql } = require('./convert_location_names');

function createBrowserGenerator(schema) {
  const gen = new BaseGenerator({
    tableName: `${schema}.browser_analytics`,
    sequenceName: `${schema}.browser_analytics_id_seq`,
    hasAutoIncrement: true,
    targetColumns: ['date', 'browser', 'new_users', 'returning_users', 'views', 'filter_date'],
    targetFilterDate: '2026/11',
  });
  gen.transformRow = function (row) {
    const cols = row.columns;
    if (cols.length < 5) return null;
    const d = this.parseDate(cols[0]);
    if (!d) return null;
    return [
      this.sqlString(d.isoDate),
      this.sqlString(cols[1] || '(not set)'),
      this.sqlInt(cols[2]),
      this.sqlInt(cols[3]),
      this.sqlInt(cols[4]),
      this.sqlString(d.filterDate),
    ];
  };
  return gen;
}

function createDeviceGenerator(schema) {
  const gen = new BaseGenerator({
    tableName: `${schema}.device_user_analytics`,
    sequenceName: `${schema}.device_user_analytics_id_seq`,
    hasAutoIncrement: true,
    targetColumns: ['date', 'device_category', 'new_users', 'returning_users', 'views', 'filter_date'],
    targetFilterDate: '2026/11',
  });
  gen.transformRow = function (row) {
    const cols = row.columns;
    if (cols.length < 5) return null;
    const d = this.parseDate(cols[0]);
    if (!d) return null;
    return [
      this.sqlString(d.isoDate),
      this.sqlString(cols[1] || 'desktop'),
      this.sqlInt(cols[2]),
      this.sqlInt(cols[3]),
      this.sqlInt(cols[4]),
      this.sqlString(d.filterDate),
    ];
  };
  return gen;
}

function createLocationGenerator(schema, untranslatedTracker) {
  const gen = new BaseGenerator({
    tableName: `${schema}.location_os_analytics`,
    sequenceName: `${schema}.location_os_analytics_id_seq`,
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
      'filter_date',
    ],
    targetFilterDate: '2026/11',
  });
  gen.transformRow = function (row) {
    const cols = row.columns;
    if (cols.length < 8) return null;
    const d = this.parseDate(cols[0]);
    if (!d) return null;

    const rawCity = cols[1];
    const rawCountry = cols[2];
    const rawRegion = cols[3];

    if (rawCity && rawCity !== '(not set)' && !cityMap[rawCity]) {
      untranslatedTracker.cities.add(rawCity);
    }
    if (rawCountry && rawCountry !== '(not set)' && !countryMap[rawCountry]) {
      untranslatedTracker.countries.add(rawCountry);
    }
    if (rawRegion && rawRegion !== '(not set)' && !regionMap[rawRegion]) {
      untranslatedTracker.regions.add(rawRegion);
    }

    const { city, country, region } = translateLocation(rawCity, rawCountry, rawRegion);

    return [
      this.sqlString(d.isoDate),
      this.sqlString(city),
      this.sqlString(country),
      this.sqlString(region),
      this.sqlString(cols[4]),
      this.sqlInt(cols[5]),
      this.sqlInt(cols[6]),
      this.sqlInt(cols[7]),
      this.sqlString(d.filterDate),
    ];
  };
  return gen;
}

function runNovember2026() {
  const excelDir = path.join(__dirname, 'excel');
  const outDir = path.join(__dirname, 'output_sql', 'November2026');
  fs.mkdirSync(outDir, { recursive: true });

  const untranslated = {
    countries: new Set(),
    regions: new Set(),
    cities: new Set(),
  };

  const schemas = [
    {
      label: 'Gose (analytics)',
      schema: 'analytics',
      combinedFile: 'all_inserts_analytics_gose.sql',
      tables: [
        {
          generator: createBrowserGenerator('analytics'),
          inputFile: 'Browser_analytics(Gose).csv',
          outputFile: 'insert_analytics_browser_analytics.sql',
        },
        {
          generator: createDeviceGenerator('analytics'),
          inputFile: 'device_user_analytics(Gose).csv',
          outputFile: 'insert_analytics_device_user_analytics.sql',
        },
        {
          generator: createLocationGenerator('analytics', untranslated),
          inputFile: 'location_os_analytics(Gose).csv',
          outputFile: 'insert_analytics_location_os_analytics.sql',
        },
      ],
    },
    {
      label: 'Kashiba (analytics_kashiba)',
      schema: 'analytics_kashiba',
      combinedFile: 'all_inserts_analytics_kashiba.sql',
      tables: [
        {
          generator: createBrowserGenerator('analytics_kashiba'),
          inputFile: 'Browser_analytics(Kashiba).csv',
          outputFile: 'insert_analytics_kashiba_browser_analytics.sql',
        },
        {
          generator: createDeviceGenerator('analytics_kashiba'),
          inputFile: 'device_user_analytics(Kashiba).csv',
          outputFile: 'insert_analytics_kashiba_device_user_analytics.sql',
        },
        {
          generator: createLocationGenerator('analytics_kashiba', untranslated),
          inputFile: 'location_os_analytics(kashiba).csv',
          outputFile: 'insert_analytics_kashiba_location_os_analytics.sql',
        },
      ],
    },
    {
      label: 'Kasturagi (analytics_kasturagi)',
      schema: 'analytics_kasturagi',
      combinedFile: 'all_inserts_analytics_kasturagi.sql',
      tables: [
        {
          generator: createBrowserGenerator('analytics_kasturagi'),
          inputFile: 'Browser_analytics(kasturagi).csv',
          outputFile: 'insert_analytics_kasturagi_browser_analytics.sql',
        },
        {
          generator: createDeviceGenerator('analytics_kasturagi'),
          inputFile: 'device_user_analytics(Kasturagi).csv',
          outputFile: 'insert_analytics_kasturagi_device_user_analytics.sql',
        },
        {
          generator: createLocationGenerator('analytics_kasturagi', untranslated),
          inputFile: 'location_os_analytics(Kasturagi).csv',
          outputFile: 'insert_analytics_kasturagi_location_os_analytics.sql',
        },
      ],
    },
  ];

  const masterParts = [
    '-- ========================================================',
    '-- COMBINED NOVEMBER 2026 INSERT SCRIPT (ALL 3 SCHEMAS)',
    '-- Target Month: 2026/11 (2026-11-01 to 2026-11-30)',
    '-- Locations pre-translated to Japanese',
    '-- ========================================================',
    'BEGIN;\n',
  ];

  let grandTotalRows = 0;

  for (const s of schemas) {
    console.log(`\n=== ${s.label} ===`);
    const schemaParts = [
      '-- ========================================================',
      `-- COMBINED NOVEMBER 2026 INSERT SCRIPT FOR ${s.schema.toUpperCase()}`,
      '-- Target Month: 2026/11',
      '-- ========================================================',
      'BEGIN;\n',
    ];

    let schemaRows = 0;
    for (const t of s.tables) {
      const inPath = path.join(excelDir, t.inputFile);
      const outPath = path.join(outDir, t.outputFile);
      const { stats } = t.generator.generateSqlFile(inPath, outPath);
      console.log(
        `  ✓ ${t.generator.tableName}: ${stats.insertedRows}/${stats.totalRows} rows -> ${t.outputFile}`
      );
      schemaRows += stats.insertedRows;
      grandTotalRows += stats.insertedRows;

      const sql = fs.readFileSync(outPath, 'utf8');
      schemaParts.push(sql);
      masterParts.push(sql);
    }

    schemaParts.push('\nCOMMIT;\n');
    fs.writeFileSync(path.join(outDir, s.combinedFile), schemaParts.join('\n'), 'utf8');
    console.log(`  => Schema combined (${schemaRows} rows): ${s.combinedFile}`);
  }

  masterParts.push('\nCOMMIT;\n');
  const masterPath = path.join(outDir, 'all_inserts_november_2026.sql');
  fs.writeFileSync(masterPath, masterParts.join('\n'), 'utf8');

  // Generate conditional UPDATE translation script for filter_date = '2026/11' as well
  const updateSql = [
    '-- ========================================================',
    '-- CONDITIONAL UPDATE SCRIPT: ENGLISH -> JAPANESE (2026/11)',
    '-- Use this if rows were already pushed in English.',
    '-- ========================================================',
    'BEGIN;\n',
    generateUpdateSql('analytics.location_os_analytics', '2026/11'),
    generateUpdateSql('analytics_kashiba.location_os_analytics', '2026/11'),
    generateUpdateSql('analytics_kasturagi.location_os_analytics', '2026/11'),
    'COMMIT;\n',
  ].join('\n');
  fs.writeFileSync(path.join(outDir, 'update_english_to_japanese_location_2026_11.sql'), updateSql, 'utf8');

  console.log('\n================================================================');
  console.log(`✔ Grand total rows across all 9 tables: ${grandTotalRows}`);
  console.log(`✔ Untranslated countries: ${untranslated.countries.size} (${[...untranslated.countries].join(', ')})`);
  console.log(`✔ Untranslated regions:   ${untranslated.regions.size} (${[...untranslated.regions].join(', ')})`);
  console.log(`✔ Untranslated cities:    ${untranslated.cities.size} (${[...untranslated.cities].join(', ')})`);
  console.log(`✔ Master SQL file: ${masterPath}`);
  console.log('================================================================');
}

if (require.main === module) {
  runNovember2026();
}

module.exports = runNovember2026;
