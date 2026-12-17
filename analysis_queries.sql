-- SQLite-compatible queries for the standardized analysis table.
-- Import data/sample_real_estate_synthetic.csv as table: real_estate
-- Replace with official-data extract only after mapping its fields correctly.

CREATE TABLE IF NOT EXISTS real_estate (
    year INTEGER NOT NULL,
    region TEXT NOT NULL,
    housing_type TEXT NOT NULL,
    price_index REAL NOT NULL,
    observations INTEGER
);

-- 1. Annual national-style average across the regions in this file
SELECT year, ROUND(AVG(price_index), 2) AS mean_price_index
FROM real_estate
GROUP BY year
ORDER BY year;

-- 2. Regional summary
SELECT region,
       ROUND(AVG(price_index), 2) AS avg_index,
       ROUND(MIN(price_index), 2) AS min_index,
       ROUND(MAX(price_index), 2) AS max_index
FROM real_estate
GROUP BY region
ORDER BY avg_index DESC;

-- 3. Year-over-year percentage change by region
WITH yearly AS (
    SELECT region, year, AVG(price_index) AS annual_index
    FROM real_estate
    GROUP BY region, year
),
lagged AS (
    SELECT region, year, annual_index,
           LAG(annual_index) OVER (PARTITION BY region ORDER BY year) AS previous_index
    FROM yearly
)
SELECT region, year, ROUND(100.0 * (annual_index / previous_index - 1), 2) AS yoy_change_pct
FROM lagged
WHERE previous_index IS NOT NULL
ORDER BY region, year;

-- 4. Regional index in the latest year in the loaded data
SELECT region, ROUND(AVG(price_index), 2) AS latest_index
FROM real_estate
WHERE year = (SELECT MAX(year) FROM real_estate)
GROUP BY region
ORDER BY latest_index DESC;

-- 5. Data quality check
SELECT region, year, COUNT(*) AS row_count
FROM real_estate
GROUP BY region, year
HAVING COUNT(*) > 1;
