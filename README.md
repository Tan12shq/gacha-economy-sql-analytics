# Gacha Economy & Pull Analytics (SQL Portfolio Project)

An end-to-end relational database and business intelligence project modeling live-service gacha telemetry, pity mechanics, 50/50 featured win rates, and player monetization tiers.

## Project Architecture

```text
gacha-economy-sql-analytics/
├── README.md                 # Project overview, schema design & key insights
└── sql/
    ├── 01_schema.sql         # Relational tables, primary/foreign keys & data types
    ├── 02_seed_data.sql      # Sample multi-region player, banner & transaction data
    └── 03_analysis.sql       # Analytical queries (CTEs, Window Functions, KPIs)
