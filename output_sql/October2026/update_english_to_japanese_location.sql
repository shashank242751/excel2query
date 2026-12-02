-- ========================================================
-- SQL SCRIPT: CONVERT ENGLISH LOCATIONS TO JAPANESE
-- Matching 9th Month Backup Style (analytics_backup_20261105.sql):
--   Bengaluru -> ベンガルール
--   India     -> インド
--   Karnataka -> カルナータカ
-- ========================================================
BEGIN;

-- ========================================================
-- UPDATES FOR: analytics.location_os_analytics
-- ========================================================

-- 1. Translate Country to Japanese
UPDATE analytics.location_os_analytics SET country = CASE country
  WHEN 'India' THEN 'インド'
  WHEN 'Japan' THEN '日本'
  WHEN 'Lebanon' THEN 'レバノン'
  WHEN 'Singapore' THEN 'シンガポール'
  WHEN 'United States' THEN 'アメリカ'
  WHEN 'Ecuador' THEN 'エクアドル'
  ELSE country
END
WHERE country IN ('India', 'Japan', 'Lebanon', 'Singapore', 'United States', 'Ecuador');

-- 2. Translate Region / Prefecture / State to Japanese
UPDATE analytics.location_os_analytics SET region = CASE region
  WHEN 'Aichi' THEN '愛知'
  WHEN 'Chiba' THEN '千葉'
  WHEN 'Fukui' THEN '福井'
  WHEN 'Fukuoka' THEN '福岡'
  WHEN 'Fukushima' THEN '福島'
  WHEN 'Hiroshima' THEN '広島'
  WHEN 'Hyogo' THEN '兵庫'
  WHEN 'Ishikawa' THEN '石川'
  WHEN 'Kagawa' THEN '香川'
  WHEN 'Kanagawa' THEN '神奈川'
  WHEN 'Karnataka' THEN 'カルナータカ'
  WHEN 'Kyoto' THEN '京都'
  WHEN 'Mie' THEN '三重'
  WHEN 'Nagasaki' THEN '長崎'
  WHEN 'Nara' THEN '奈良'
  WHEN 'Okayama' THEN '岡山'
  WHEN 'Osaka' THEN '大阪'
  WHEN 'Saitama' THEN '埼玉'
  WHEN 'Shizuoka' THEN '静岡'
  WHEN 'Tochigi' THEN '栃木'
  WHEN 'Tokyo' THEN '東京'
  WHEN 'Toyama' THEN '富山'
  WHEN 'Wakayama' THEN '和歌山'
  WHEN 'Alabama' THEN 'アラバマ'
  WHEN 'Florida' THEN 'フロリダ'
  WHEN 'Illinois' THEN 'イリノイ'
  WHEN 'Iowa' THEN 'アイオワ'
  WHEN 'Odisha' THEN 'オリッサ'
  WHEN 'Oregon' THEN 'オレゴン'
  WHEN 'Beirut Governorate' THEN 'ベイルート'
  WHEN 'Guayas' THEN 'グアヤス'
  ELSE region
END
WHERE region IN ('Aichi', 'Chiba', 'Fukui', 'Fukuoka', 'Fukushima', 'Hiroshima', 'Hyogo', 'Ishikawa', 'Kagawa', 'Kanagawa', 'Karnataka', 'Kyoto', 'Mie', 'Nagasaki', 'Nara', 'Okayama', 'Osaka', 'Saitama', 'Shizuoka', 'Tochigi', 'Tokyo', 'Toyama', 'Wakayama', 'Alabama', 'Florida', 'Illinois', 'Iowa', 'Odisha', 'Oregon', 'Beirut Governorate', 'Guayas');

-- 3. Translate Town / City to Japanese
UPDATE analytics.location_os_analytics SET town_city = CASE town_city
  WHEN 'Bengaluru' THEN 'ベンガルール'
  WHEN 'Gose' THEN '御所'
  WHEN 'Nara' THEN '奈良'
  WHEN 'Osaka' THEN '大阪'
  WHEN 'Kyoto' THEN '京都'
  WHEN 'Kobe' THEN '神戸'
  WHEN 'Nagoya' THEN '名古屋'
  WHEN 'Kashiba' THEN '香芝'
  WHEN 'Katsuragi' THEN '葛城'
  WHEN 'Ikoma' THEN '生駒'
  WHEN 'Kashihara' THEN '橿原'
  WHEN 'Yamatotakada' THEN '大和高田'
  WHEN 'Tawaramoto' THEN '田原本'
  WHEN 'Takatori' THEN '高取'
  WHEN 'Sakai' THEN '堺'
  WHEN 'Amagasaki' THEN '尼崎'
  WHEN 'Shinjuku City' THEN '新宿区'
  WHEN 'Chiyoda City' THEN '千代田区'
  WHEN 'Minato City' THEN '港区'
  WHEN 'Setagaya City' THEN '世田谷区'
  WHEN 'Suginami City' THEN '杉並区'
  WHEN 'Koto City' THEN '江東区'
  WHEN 'Shibuya' THEN '渋谷'
  WHEN 'Kitakyushu' THEN '北九州'
  WHEN 'Fukuoka' THEN '福岡'
  WHEN 'Hiroshima' THEN '広島'
  WHEN 'Hamamatsu' THEN '浜松'
  WHEN 'Shizuoka' THEN '静岡'
  WHEN 'Wakayama' THEN '和歌山'
  WHEN 'Yokohama' THEN '横浜'
  WHEN 'Kawasaki' THEN '川崎'
  WHEN 'Sagamihara' THEN '相模原'
  WHEN 'Saitama' THEN 'さいたま'
  WHEN 'Tokorozawa' THEN '所沢'
  WHEN 'Hanno' THEN '飯能'
  WHEN 'Iruma' THEN '入間'
  WHEN 'Chigasaki' THEN '茅ヶ崎'
  WHEN 'Ichihara' THEN '市原'
  WHEN 'Abiko' THEN '我孫子'
  WHEN 'Katsuura' THEN '勝浦'
  WHEN 'Oyama' THEN '小山'
  WHEN 'Iwaki' THEN 'いわき'
  WHEN 'Tsu' THEN '津'
  WHEN 'Yokkaichi' THEN '四日市'
  WHEN 'Inuyama' THEN '犬山'
  WHEN 'Tokai' THEN '東海'
  WHEN 'Kitanagoya' THEN '北名古屋'
  WHEN 'Komatsu' THEN '小松'
  WHEN 'Kanazawa' THEN '金沢'
  WHEN 'Toyama' THEN '富山'
  WHEN 'Fukui' THEN '福井'
  WHEN 'Sabae' THEN '鯖江'
  WHEN 'Echizen' THEN '越前'
  WHEN 'Himeji' THEN '姫路'
  WHEN 'Ashiya' THEN '芦屋'
  WHEN 'Kawanishi' THEN '川西'
  WHEN 'Higashiosaka' THEN '東大阪'
  WHEN 'Hirakata' THEN '枚方'
  WHEN 'Toyonaka' THEN '豊中'
  WHEN 'Tondabayashi' THEN '富田林'
  WHEN 'Kawachinagano' THEN '河内長野'
  WHEN 'Shijonawate' THEN '四條畷'
  WHEN 'Kishiwada' THEN '岸和田'
  WHEN 'Yao' THEN '八尾'
  WHEN 'Tsuyama' THEN '津山'
  WHEN 'Takamatsu' THEN '高松'
  WHEN 'Nagasaki' THEN '長崎'
  WHEN 'Beirut' THEN 'ベイルート'
  WHEN 'Singapore' THEN 'シンガポール'
  WHEN 'Birmingham' THEN 'バーミンガム'
  WHEN 'Boardman' THEN 'ボードマン'
  WHEN 'Council Bluffs' THEN 'カウンシルブラフス'
  WHEN 'Glenview' THEN 'グレンビュー'
  WHEN 'Jacksonville' THEN 'ジャクソンビル'
  WHEN 'Daringibadi' THEN 'ダリンバディ'
  WHEN 'Guayaquil' THEN 'グアヤキル'
  ELSE town_city
END
WHERE town_city IN ('Bengaluru', 'Gose', 'Nara', 'Osaka', 'Kyoto', 'Kobe', 'Nagoya', 'Kashiba', 'Katsuragi', 'Ikoma', 'Kashihara', 'Yamatotakada', 'Tawaramoto', 'Takatori', 'Sakai', 'Amagasaki', 'Shinjuku City', 'Chiyoda City', 'Minato City', 'Setagaya City', 'Suginami City', 'Koto City', 'Shibuya', 'Kitakyushu', 'Fukuoka', 'Hiroshima', 'Hamamatsu', 'Shizuoka', 'Wakayama', 'Yokohama', 'Kawasaki', 'Sagamihara', 'Saitama', 'Tokorozawa', 'Hanno', 'Iruma', 'Chigasaki', 'Ichihara', 'Abiko', 'Katsuura', 'Oyama', 'Iwaki', 'Tsu', 'Yokkaichi', 'Inuyama', 'Tokai', 'Kitanagoya', 'Komatsu', 'Kanazawa', 'Toyama', 'Fukui', 'Sabae', 'Echizen', 'Himeji', 'Ashiya', 'Kawanishi', 'Higashiosaka', 'Hirakata', 'Toyonaka', 'Tondabayashi', 'Kawachinagano', 'Shijonawate', 'Kishiwada', 'Yao', 'Tsuyama', 'Takamatsu', 'Nagasaki', 'Beirut', 'Singapore', 'Birmingham', 'Boardman', 'Council Bluffs', 'Glenview', 'Jacksonville', 'Daringibadi', 'Guayaquil');


-- ========================================================
-- UPDATES FOR: analytics_kashiba.location_os_analytics
-- ========================================================

-- 1. Translate Country to Japanese
UPDATE analytics_kashiba.location_os_analytics SET country = CASE country
  WHEN 'India' THEN 'インド'
  WHEN 'Japan' THEN '日本'
  WHEN 'Lebanon' THEN 'レバノン'
  WHEN 'Singapore' THEN 'シンガポール'
  WHEN 'United States' THEN 'アメリカ'
  WHEN 'Ecuador' THEN 'エクアドル'
  ELSE country
END
WHERE country IN ('India', 'Japan', 'Lebanon', 'Singapore', 'United States', 'Ecuador');

-- 2. Translate Region / Prefecture / State to Japanese
UPDATE analytics_kashiba.location_os_analytics SET region = CASE region
  WHEN 'Aichi' THEN '愛知'
  WHEN 'Chiba' THEN '千葉'
  WHEN 'Fukui' THEN '福井'
  WHEN 'Fukuoka' THEN '福岡'
  WHEN 'Fukushima' THEN '福島'
  WHEN 'Hiroshima' THEN '広島'
  WHEN 'Hyogo' THEN '兵庫'
  WHEN 'Ishikawa' THEN '石川'
  WHEN 'Kagawa' THEN '香川'
  WHEN 'Kanagawa' THEN '神奈川'
  WHEN 'Karnataka' THEN 'カルナータカ'
  WHEN 'Kyoto' THEN '京都'
  WHEN 'Mie' THEN '三重'
  WHEN 'Nagasaki' THEN '長崎'
  WHEN 'Nara' THEN '奈良'
  WHEN 'Okayama' THEN '岡山'
  WHEN 'Osaka' THEN '大阪'
  WHEN 'Saitama' THEN '埼玉'
  WHEN 'Shizuoka' THEN '静岡'
  WHEN 'Tochigi' THEN '栃木'
  WHEN 'Tokyo' THEN '東京'
  WHEN 'Toyama' THEN '富山'
  WHEN 'Wakayama' THEN '和歌山'
  WHEN 'Alabama' THEN 'アラバマ'
  WHEN 'Florida' THEN 'フロリダ'
  WHEN 'Illinois' THEN 'イリノイ'
  WHEN 'Iowa' THEN 'アイオワ'
  WHEN 'Odisha' THEN 'オリッサ'
  WHEN 'Oregon' THEN 'オレゴン'
  WHEN 'Beirut Governorate' THEN 'ベイルート'
  WHEN 'Guayas' THEN 'グアヤス'
  ELSE region
END
WHERE region IN ('Aichi', 'Chiba', 'Fukui', 'Fukuoka', 'Fukushima', 'Hiroshima', 'Hyogo', 'Ishikawa', 'Kagawa', 'Kanagawa', 'Karnataka', 'Kyoto', 'Mie', 'Nagasaki', 'Nara', 'Okayama', 'Osaka', 'Saitama', 'Shizuoka', 'Tochigi', 'Tokyo', 'Toyama', 'Wakayama', 'Alabama', 'Florida', 'Illinois', 'Iowa', 'Odisha', 'Oregon', 'Beirut Governorate', 'Guayas');

-- 3. Translate Town / City to Japanese
UPDATE analytics_kashiba.location_os_analytics SET town_city = CASE town_city
  WHEN 'Bengaluru' THEN 'ベンガルール'
  WHEN 'Gose' THEN '御所'
  WHEN 'Nara' THEN '奈良'
  WHEN 'Osaka' THEN '大阪'
  WHEN 'Kyoto' THEN '京都'
  WHEN 'Kobe' THEN '神戸'
  WHEN 'Nagoya' THEN '名古屋'
  WHEN 'Kashiba' THEN '香芝'
  WHEN 'Katsuragi' THEN '葛城'
  WHEN 'Ikoma' THEN '生駒'
  WHEN 'Kashihara' THEN '橿原'
  WHEN 'Yamatotakada' THEN '大和高田'
  WHEN 'Tawaramoto' THEN '田原本'
  WHEN 'Takatori' THEN '高取'
  WHEN 'Sakai' THEN '堺'
  WHEN 'Amagasaki' THEN '尼崎'
  WHEN 'Shinjuku City' THEN '新宿区'
  WHEN 'Chiyoda City' THEN '千代田区'
  WHEN 'Minato City' THEN '港区'
  WHEN 'Setagaya City' THEN '世田谷区'
  WHEN 'Suginami City' THEN '杉並区'
  WHEN 'Koto City' THEN '江東区'
  WHEN 'Shibuya' THEN '渋谷'
  WHEN 'Kitakyushu' THEN '北九州'
  WHEN 'Fukuoka' THEN '福岡'
  WHEN 'Hiroshima' THEN '広島'
  WHEN 'Hamamatsu' THEN '浜松'
  WHEN 'Shizuoka' THEN '静岡'
  WHEN 'Wakayama' THEN '和歌山'
  WHEN 'Yokohama' THEN '横浜'
  WHEN 'Kawasaki' THEN '川崎'
  WHEN 'Sagamihara' THEN '相模原'
  WHEN 'Saitama' THEN 'さいたま'
  WHEN 'Tokorozawa' THEN '所沢'
  WHEN 'Hanno' THEN '飯能'
  WHEN 'Iruma' THEN '入間'
  WHEN 'Chigasaki' THEN '茅ヶ崎'
  WHEN 'Ichihara' THEN '市原'
  WHEN 'Abiko' THEN '我孫子'
  WHEN 'Katsuura' THEN '勝浦'
  WHEN 'Oyama' THEN '小山'
  WHEN 'Iwaki' THEN 'いわき'
  WHEN 'Tsu' THEN '津'
  WHEN 'Yokkaichi' THEN '四日市'
  WHEN 'Inuyama' THEN '犬山'
  WHEN 'Tokai' THEN '東海'
  WHEN 'Kitanagoya' THEN '北名古屋'
  WHEN 'Komatsu' THEN '小松'
  WHEN 'Kanazawa' THEN '金沢'
  WHEN 'Toyama' THEN '富山'
  WHEN 'Fukui' THEN '福井'
  WHEN 'Sabae' THEN '鯖江'
  WHEN 'Echizen' THEN '越前'
  WHEN 'Himeji' THEN '姫路'
  WHEN 'Ashiya' THEN '芦屋'
  WHEN 'Kawanishi' THEN '川西'
  WHEN 'Higashiosaka' THEN '東大阪'
  WHEN 'Hirakata' THEN '枚方'
  WHEN 'Toyonaka' THEN '豊中'
  WHEN 'Tondabayashi' THEN '富田林'
  WHEN 'Kawachinagano' THEN '河内長野'
  WHEN 'Shijonawate' THEN '四條畷'
  WHEN 'Kishiwada' THEN '岸和田'
  WHEN 'Yao' THEN '八尾'
  WHEN 'Tsuyama' THEN '津山'
  WHEN 'Takamatsu' THEN '高松'
  WHEN 'Nagasaki' THEN '長崎'
  WHEN 'Beirut' THEN 'ベイルート'
  WHEN 'Singapore' THEN 'シンガポール'
  WHEN 'Birmingham' THEN 'バーミンガム'
  WHEN 'Boardman' THEN 'ボードマン'
  WHEN 'Council Bluffs' THEN 'カウンシルブラフス'
  WHEN 'Glenview' THEN 'グレンビュー'
  WHEN 'Jacksonville' THEN 'ジャクソンビル'
  WHEN 'Daringibadi' THEN 'ダリンバディ'
  WHEN 'Guayaquil' THEN 'グアヤキル'
  ELSE town_city
END
WHERE town_city IN ('Bengaluru', 'Gose', 'Nara', 'Osaka', 'Kyoto', 'Kobe', 'Nagoya', 'Kashiba', 'Katsuragi', 'Ikoma', 'Kashihara', 'Yamatotakada', 'Tawaramoto', 'Takatori', 'Sakai', 'Amagasaki', 'Shinjuku City', 'Chiyoda City', 'Minato City', 'Setagaya City', 'Suginami City', 'Koto City', 'Shibuya', 'Kitakyushu', 'Fukuoka', 'Hiroshima', 'Hamamatsu', 'Shizuoka', 'Wakayama', 'Yokohama', 'Kawasaki', 'Sagamihara', 'Saitama', 'Tokorozawa', 'Hanno', 'Iruma', 'Chigasaki', 'Ichihara', 'Abiko', 'Katsuura', 'Oyama', 'Iwaki', 'Tsu', 'Yokkaichi', 'Inuyama', 'Tokai', 'Kitanagoya', 'Komatsu', 'Kanazawa', 'Toyama', 'Fukui', 'Sabae', 'Echizen', 'Himeji', 'Ashiya', 'Kawanishi', 'Higashiosaka', 'Hirakata', 'Toyonaka', 'Tondabayashi', 'Kawachinagano', 'Shijonawate', 'Kishiwada', 'Yao', 'Tsuyama', 'Takamatsu', 'Nagasaki', 'Beirut', 'Singapore', 'Birmingham', 'Boardman', 'Council Bluffs', 'Glenview', 'Jacksonville', 'Daringibadi', 'Guayaquil');


COMMIT;
