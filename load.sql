-- load.sql

-- sqlite commands
.mode csv
.headers on
.import "data/nuclear energy data/us_nuclear_generating_statistics_1971_2021.csv" raw_us_nuclear_gen_stats
.import "data/nuclear energy data/uranium_production_summary_us.csv" raw_us_uranium_prod

-- cast raw data into final tables
-- us uranium production
INSERT INTO us_uranium_prod
SELECT
    CAST("Year" AS INTEGER),
    CAST("Exploration and development surface drililng" AS REAL),
    CAST("Exploration and development drilling  expenditures" AS REAL),
    CAST("Mine production of uranium" AS REAL),
    CAST("Uranium concentrate production" AS REAL),
    CAST("Uranium concentrate shipments" AS REAL),
    CAST("Employment" AS INTEGER)
FROM raw_us_uranium_prod
WHERE "YEAR" != 'YEAR';
DROP TABLE raw_us_uranium_prod;

-- us gen stat to final table
INSERT INTO us_nuclear_gen_stats
SELECT 
    CAST("YEAR" AS INTEGER),
    CAST("TOTAL ELECTRICITY GENERATION" AS INTEGER),
    CAST("NUCLEAR GENERATION" AS INTEGER),
    CAST("NUCLEAR FUEL SHARE" AS REAL),
    CAST("CAPACITY FACTOR" AS REAL),
    CAST("SUMMER CAPACITY" AS INTEGER)
FROM raw_us_nuclear_gen_stats
WHERE "YEAR" != 'YEAR';  -- skips the header row if imported twice
-- clean up staging table
DROP TABLE raw_us_nuclear_gen_stats;
