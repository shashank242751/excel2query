-- ========================================================
-- SELECT DISTINCT QUERIES FOR CITY, REGION, COUNTRY
-- ========================================================

-- 1. Combined DISTINCT (Country, Region, Town/City) for analytics schema:
SELECT DISTINCT 
    country, 
    region, 
    town_city 
FROM analytics.location_os_analytics 
ORDER BY country, region, town_city;


-- 2. Filter specifically for Month 10 (2026/10):
SELECT DISTINCT 
    country, 
    region, 
    town_city 
FROM analytics.location_os_analytics 
WHERE filter_date = '2026/10'
ORDER BY country, region, town_city;


-- 3. Individual DISTINCT queries:
SELECT DISTINCT country FROM analytics.location_os_analytics ORDER BY country;
SELECT DISTINCT region FROM analytics.location_os_analytics ORDER BY region;
SELECT DISTINCT town_city FROM analytics.location_os_analytics ORDER BY town_city;


-- ========================================================
-- FOR analytics_kashiba SCHEMA:
-- ========================================================
SELECT DISTINCT 
    country, 
    region, 
    town_city 
FROM analytics_kashiba.location_os_analytics 
ORDER BY country, region, town_city;

