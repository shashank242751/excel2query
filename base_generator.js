/**
 * BaseGenerator - Base class for parsing Google Analytics / Excel CSV exports
 * and generating PostgreSQL multi-row INSERT queries (1 INSERT per table).
 */
const fs = require('fs');
const path = require('path');

class BaseGenerator {
  /**
   * @param {Object} options
   * @param {string} options.tableName Target database table name (e.g. 'analytics.browser_analytics')
   * @param {string} options.sequenceName Associated PostgreSQL sequence (if auto-increment)
   * @param {boolean} options.hasAutoIncrement Whether the primary key 'id' is auto-incremented
   * @param {Array<string>} options.targetColumns Target column list for the INSERT statement
   * @param {string} [options.targetFilterDate] If specified (e.g. '2026/10'), only rows matching this month are included
   */
  constructor(options) {
    this.tableName = options.tableName;
    this.sequenceName = options.sequenceName || null;
    this.hasAutoIncrement = options.hasAutoIncrement !== undefined ? options.hasAutoIncrement : true;
    this.targetColumns = options.targetColumns || [];
    this.targetFilterDate = options.targetFilterDate || '2026/10';
  }

  parseCsvLine(line) {
    const result = [];
    let current = '';
    let inQuotes = false;
    for (let i = 0; i < line.length; i++) {
      const char = line[i];
      if (char === '"') {
        if (inQuotes && line[i + 1] === '"') {
          current += '"';
          i++;
        } else {
          inQuotes = !inQuotes;
        }
      } else if (char === ',' && !inQuotes) {
        result.push(current.trim());
        current = '';
      } else {
        current += char;
      }
    }
    result.push(current.trim());
    return result;
  }

  loadCsvRows(filePath) {
    const content = fs.readFileSync(filePath, 'utf8');
    const lines = content.split(/\r?\n/);
    const validRows = [];
    let header = null;

    for (const rawLine of lines) {
      const line = rawLine.trim();
      if (!line || line.startsWith('#')) {
        continue;
      }

      const columns = this.parseCsvLine(line);

      if (!header) {
        header = columns;
        continue;
      }

      if (columns.some((c) => /grand total/i.test(c)) || !columns[0]) {
        continue;
      }

      validRows.push({ header, columns });
    }

    return validRows;
  }

  parseDate(rawDate) {
    if (!rawDate) return null;
    const cleaned = String(rawDate).trim();

    if (/^\d{8}$/.test(cleaned)) {
      const yyyy = cleaned.substring(0, 4);
      const mm = cleaned.substring(4, 6);
      const dd = cleaned.substring(6, 8);
      return {
        isoDate: `${yyyy}-${mm}-${dd}`,
        filterDate: `${yyyy}/${mm}`,
        shortDate: `${yyyy.substring(2, 4)}/${mm}`,
      };
    }

    const match = cleaned.match(/^(\d{4})[-/](\d{1,2})[-/](\d{1,2})/);
    if (match) {
      const yyyy = match[1];
      const mm = match[2].padStart(2, '0');
      const dd = match[3].padStart(2, '0');
      return {
        isoDate: `${yyyy}-${mm}-${dd}`,
        filterDate: `${yyyy}/${mm}`,
        shortDate: `${yyyy.substring(2, 4)}/${mm}`,
      };
    }

    return null;
  }

  sqlString(val) {
    if (val === null || val === undefined) return 'NULL';
    const str = String(val).trim();
    if (str.toUpperCase() === 'NULL' || str === '') return 'NULL';
    return `'${str.replace(/'/g, "''")}'`;
  }

  sqlInt(val) {
    if (val === null || val === undefined || val === '') return 0;
    const num = parseInt(val, 10);
    return isNaN(num) ? 0 : num;
  }

  buildMultiRowInsertQuery(rowsValues) {
    if (!rowsValues || rowsValues.length === 0) return '';
    const cols = this.targetColumns.join(', ');
    const valueLines = rowsValues.map((vals) => `  (${vals.join(', ')})`).join(',\n');
    return `INSERT INTO ${this.tableName} (${cols}) VALUES\n${valueLines};`;
  }

  transformRow(row) {
    throw new Error('transformRow() must be implemented by subclass');
  }

  generateQueries(inputFilePath) {
    const rows = this.loadCsvRows(inputFilePath);
    const valueRows = [];
    const skippedNotes = [];
    const stats = {
      totalRows: rows.length,
      insertedRows: 0,
      skippedRows: 0,
    };

    for (let i = 0; i < rows.length; i++) {
      const rawDate = rows[i].columns[0];
      const parsedDate = this.parseDate(rawDate);

      // Filter by targetFilterDate if set (e.g. only keep 2026/10, ignore 2026/11)
      if (this.targetFilterDate && parsedDate && parsedDate.filterDate !== this.targetFilterDate) {
        stats.skippedRows++;
        skippedNotes.push(`Date ${parsedDate.isoDate}: Excluded (not in target month ${this.targetFilterDate})`);
        continue;
      }

      const result = this.transformRow(rows[i], i);
      if (result) {
        if (Array.isArray(result)) {
          valueRows.push(result);
          stats.insertedRows++;
        } else if (result.skipped) {
          stats.skippedRows++;
          if (result.reason) skippedNotes.push(result.reason);
        }
      } else {
        stats.skippedRows++;
      }
    }

    const multiRowQuery = this.buildMultiRowInsertQuery(valueRows);
    return { multiRowQuery, valueRows, skippedNotes, stats };
  }

  generateSqlFile(inputFilePath, outputFilePath) {
    const resolvedInput = path.resolve(inputFilePath);
    const resolvedOutput = path.resolve(outputFilePath);

    const { multiRowQuery, skippedNotes, stats } = this.generateQueries(resolvedInput);

    const outDir = path.dirname(resolvedOutput);
    if (!fs.existsSync(outDir)) {
      fs.mkdirSync(outDir, { recursive: true });
    }

    const headerLines = [
      `-- ========================================================`,
      `-- Target Table: ${this.tableName}`,
      `-- Auto-Increment (id): ${this.hasAutoIncrement ? 'YES (handled automatically by sequence, omitted in insert)' : 'NO'}`,
      `-- Sequence: ${this.sequenceName || 'N/A'}`,
      `-- Source File: ${path.basename(resolvedInput)}`,
      `-- Target Month: ${this.targetFilterDate || 'ALL'}`,
      `-- Total Rows in CSV: ${stats.totalRows}`,
      `-- Inserted Rows in Query: ${stats.insertedRows}`,
      `-- Excluded/Skipped Rows: ${stats.skippedRows}`,
      `-- ========================================================`,
    ];

    if (skippedNotes.length > 0) {
      headerLines.push(`-- Notes on excluded rows (e.g. November rows):`);
      for (const note of skippedNotes) {
        headerLines.push(`--   * ${note}`);
      }
    }

    headerLines.push(`\n`);

    const fileContent = headerLines.join('\n') + multiRowQuery + '\n';
    fs.writeFileSync(resolvedOutput, fileContent, 'utf8');

    return { outputFilePath: resolvedOutput, stats };
  }
}

module.exports = BaseGenerator;
