-- staging table for us_nuclear_stats csv
CREATE TABLE raw_us_nuclear_gen_stats (
    "YEAR" TEXT,
    "TOTAL ELECTRICITY GENERATION" TEXT,
    "NUCLEAR GENERATION" TEXT,
    "NUCLEAR FUEL SHARE" TEXT,
    "CAPACITY FACTOR" TEXT,
    "SUMMER CAPACITY" TEXT
);
-- staging for uranium_production_summary csv
CREATE TABLE raw_us_uranium_prod (
    "Year" TEXT,
    "Exploration and development surface drililng" TEXT,
    "Exploration and development drilling  expenditures" TEXT,
    "Mine production of uranium" TEXT,
    "Uranium concentrate production" TEXT,
    "Uranium concentrate shipments" TEXT,
    "Employment" TEXT
);
-- clean table of us uranium production
CREATE TABLE us_uranium_prod (
    year INTEGER PRIMARY KEY,
    drilling_depth REAL NOT NULL,
    drilling_expense REAL NOT NULL,
    production_amount REAL NOT NULL,
    concentrate_production REAL NOT NULL,
    concentrate_shipments REAL NOT NULL,
    employment INTEGER NOT NULL
);
-- clean table of us nuclear energy generation
CREATE TABLE us_nuclear_gen_stats (
    year INTEGER PRIMARY KEY,
    total_generation INTEGER NOT NULL,
    nuclear_generation INTEGER NOT NULL,
    nuclear_fuel_share REAL NOT NULL,
    capacity_factor REAL NOT NULL,
    summer_capacity INTEGER NOT NULL
);
