/**
 * convert_location_names.js
 * Provides English-to-Japanese translation maps for country, region, and town/city
 * matching the 9th month backup style:
 *   Bengaluru -> ベンガルール
 *   India     -> インド
 *   Karnataka -> カルナータカ
 *
 * Also generates SQL UPDATE statements for all 3 schemas:
 *   - analytics.location_os_analytics
 *   - analytics_kashiba.location_os_analytics
 *   - analytics_kasturagi.location_os_analytics
 */
const fs = require('fs');
const path = require('path');

const countryMap = {
  'Canada': 'カナダ',
  'China': '中国',
  'Ecuador': 'エクアドル',
  'India': 'インド',
  'Japan': '日本',
  'Lebanon': 'レバノン',
  'Netherlands': 'オランダ',
  'Singapore': 'シンガポール',
  'United Kingdom': 'イギリス',
  'United States': 'アメリカ',
};

const regionMap = {
  'Aichi': '愛知',
  'Aomori': '青森',
  'Chiba': '千葉',
  'Ehime': '愛媛',
  'Fukui': '福井',
  'Fukuoka': '福岡',
  'Fukushima': '福島',
  'Hiroshima': '広島',
  'Hokkaido': '北海道',
  'Hyogo': '兵庫',
  'Ishikawa': '石川',
  'Iwate': '岩手',
  'Kagawa': '香川',
  'Kanagawa': '神奈川',
  'Karnataka': 'カルナータカ',
  'Kochi': '高知',
  'Kyoto': '京都',
  'Mie': '三重',
  'Nagasaki': '長崎',
  'Nara': '奈良',
  'Okayama': '岡山',
  'Okinawa': '沖縄',
  'Osaka': '大阪',
  'Saitama': '埼玉',
  'Shiga': '滋賀',
  'Shizuoka': '静岡',
  'Tochigi': '栃木',
  'Tokyo': '東京',
  'Toyama': '富山',
  'Wakayama': '和歌山',
  'Alabama': 'アラバマ',
  'Colorado': 'コロラド',
  'Florida': 'フロリダ',
  'Illinois': 'イリノイ',
  'Iowa': 'アイオワ',
  'Odisha': 'オリッサ',
  'Oregon': 'オレゴン',
  'Texas': 'テキサス',
  'Uttar Pradesh': 'ウッタル・プラデーシュ',
  'Virginia': 'バージニア',
  'Ontario': 'オンタリオ',
  'England': 'イングランド',
  'Scotland': 'スコットランド',
  'Groningen': 'フローニンゲン',
  'Beirut Governorate': 'ベイルート',
  'Guayas': 'グアヤス',
};

const cityMap = {
  // India
  'Bengaluru': 'ベンガルール',
  'Daringibadi': 'ダリンバディ',
  'Kanpur': 'カンプール',
  'Lucknow': 'ラクナウ',
  'Varanasi': 'ワーラーナシー',

  // Japan - Nara
  'Gose': '御所',
  'Nara': '奈良',
  'Kashiba': '香芝',
  'Katsuragi': '葛城',
  'Ikoma': '生駒',
  'Kashihara': '橿原',
  'Yamatotakada': '大和高田',
  'Yamatokoriyama': '大和郡山',
  'Tawaramoto': '田原本',
  'Takatori': '高取',
  'Miyake': '三宅',
  'Sakurai': '桜井',

  // Japan - Osaka
  'Osaka': '大阪',
  'Sakai': '堺',
  'Daito': '大東',
  'Higashiosaka': '東大阪',
  'Hirakata': '枚方',
  'Ikeda': '池田',
  'Izumi': '和泉',
  'Kadoma': '門真',
  'Kanan': '河南',
  'Kawachinagano': '河内長野',
  'Kishiwada': '岸和田',
  'Shijonawate': '四條畷',
  'Tondabayashi': '富田林',
  'Toyonaka': '豊中',
  'Toyono': '豊能',
  'Yao': '八尾',

  // Japan - Kyoto & Shiga & Hyogo & Wakayama & Mie
  'Kyoto': '京都',
  'Joyo': '城陽',
  'Hikone': '彦根',
  'Otsu': '大津',
  'Kobe': '神戸',
  'Amagasaki': '尼崎',
  'Himeji': '姫路',
  'Ashiya': '芦屋',
  'Kawanishi': '川西',
  'Wakayama': '和歌山',
  'Tsu': '津',
  'Yokkaichi': '四日市',
  'Iga': '伊賀',
  'Matsusaka': '松阪',
  'Toba': '鳥羽',

  // Japan - Tokyo & Kanto
  'Shinjuku City': '新宿区',
  'Chiyoda City': '千代田区',
  'Minato City': '港区',
  'Setagaya City': '世田谷区',
  'Suginami City': '杉並区',
  'Koto City': '江東区',
  'Toshima City': '豊島区',
  'Shibuya': '渋谷',
  'Kokubunji': '国分寺',
  'Yokohama': '横浜',
  'Kawasaki': '川崎',
  'Sagamihara': '相模原',
  'Chigasaki': '茅ヶ崎',
  'Saitama': 'さいたま',
  'Tokorozawa': '所沢',
  'Hanno': '飯能',
  'Iruma': '入間',
  'Ichihara': '市原',
  'Abiko': '我孫子',
  'Katsuura': '勝浦',
  'Oyama': '小山',
  'Utsunomiya': '宇都宮',

  // Japan - Chubu, Tohoku, Hokkaido, Chugoku, Shikoku, Kyushu, Okinawa
  'Nagoya': '名古屋',
  'Inuyama': '犬山',
  'Tokai': '東海',
  'Kitanagoya': '北名古屋',
  'Hamamatsu': '浜松',
  'Kikugawa': '菊川',
  'Shizuoka': '静岡',
  'Komatsu': '小松',
  'Kanazawa': '金沢',
  'Toyama': '富山',
  'Fukui': '福井',
  'Sabae': '鯖江',
  'Echizen': '越前',
  'Iwaki': 'いわき',
  'Koriyama': '郡山',
  'Iwaizumi': '岩泉',
  'Sapporo': '札幌',
  'Ebetsu': '江別',
  'Hiroshima': '広島',
  'Fukuyama': '福山',
  'Tsuyama': '津山',
  'Takamatsu': '高松',
  'Kochi': '高知',
  'Uwajima': '宇和島',
  'Kitakyushu': '北九州',
  'Fukuoka': '福岡',
  'Nagasaki': '長崎',
  'Okinawa': '沖縄',
  'Nago': '名護',
  'Misawa': '三沢',

  // Other countries
  'Ashburn': 'アッシュバーン',
  'Beirut': 'ベイルート',
  'Birmingham': 'バーミンガム',
  'Boardman': 'ボードマン',
  'Council Bluffs': 'カウンシルブラフス',
  'Dayton': 'デイトン',
  'East Hawkesbury': 'イーストホークスベリー',
  'Glenview': 'グレンビュー',
  'Groningen': 'フローニンゲン',
  'Guayaquil': 'グアヤキル',
  'Jacksonville': 'ジャクソンビル',
  'Saginaw': 'サギノー',
  'Singapore': 'シンガポール',
};

function translateLocation(city, country, region) {
  return {
    city: cityMap[city] || city,
    country: countryMap[country] || country,
    region: regionMap[region] || region,
  };
}

function generateUpdateSql(tableName, filterDate = null) {
  const whereSuffix = filterDate ? ` AND filter_date = '${filterDate}'` : '';
  let sql = `-- ========================================================\n`;
  sql += `-- UPDATES FOR: ${tableName}${filterDate ? ` (filter_date = '${filterDate}')` : ''}\n`;
  sql += `-- ========================================================\n\n`;

  sql += `-- 1. Translate Country to Japanese\n`;
  sql += `UPDATE ${tableName} SET country = CASE country\n`;
  for (const [en, ja] of Object.entries(countryMap)) {
    sql += `  WHEN '${en}' THEN '${ja}'\n`;
  }
  sql += `  ELSE country\nEND\n`;
  const countryList = Object.keys(countryMap).map((k) => `'${k}'`).join(', ');
  sql += `WHERE country IN (${countryList})${whereSuffix};\n\n`;

  sql += `-- 2. Translate Region / Prefecture / State to Japanese\n`;
  sql += `UPDATE ${tableName} SET region = CASE region\n`;
  for (const [en, ja] of Object.entries(regionMap)) {
    sql += `  WHEN '${en}' THEN '${ja}'\n`;
  }
  sql += `  ELSE region\nEND\n`;
  const regionList = Object.keys(regionMap).map((k) => `'${k}'`).join(', ');
  sql += `WHERE region IN (${regionList})${whereSuffix};\n\n`;

  sql += `-- 3. Translate Town / City to Japanese\n`;
  sql += `UPDATE ${tableName} SET town_city = CASE town_city\n`;
  for (const [en, ja] of Object.entries(cityMap)) {
    sql += `  WHEN '${en}' THEN '${ja}'\n`;
  }
  sql += `  ELSE town_city\nEND\n`;
  const cityList = Object.keys(cityMap).map((k) => `'${k}'`).join(', ');
  sql += `WHERE town_city IN (${cityList})${whereSuffix};\n\n`;

  return sql;
}

if (require.main === module) {
  const filterDate = process.argv[2] || null;
  const fullSql = [
    `-- ========================================================`,
    `-- SQL SCRIPT: CONVERT ENGLISH LOCATIONS TO JAPANESE`,
    `-- Matching 9th Month Backup Style:`,
    `--   Bengaluru -> ベンガルール`,
    `--   India     -> インド`,
    `--   Karnataka -> カルナータカ`,
    `-- ========================================================`,
    `BEGIN;\n`,
    generateUpdateSql('analytics.location_os_analytics', filterDate),
    generateUpdateSql('analytics_kashiba.location_os_analytics', filterDate),
    generateUpdateSql('analytics_kasturagi.location_os_analytics', filterDate),
    `COMMIT;\n`,
  ].join('\n');

  const outDir = path.join(__dirname, 'output_sql', 'November2026');
  if (!fs.existsSync(outDir)) fs.mkdirSync(outDir, { recursive: true });
  const outPath = path.join(outDir, 'update_english_to_japanese_location.sql');
  fs.writeFileSync(outPath, fullSql, 'utf8');
  console.log(`Generated SQL update script at: ${outPath}`);
}

module.exports = {
  countryMap,
  regionMap,
  cityMap,
  translateLocation,
  generateUpdateSql,
};
