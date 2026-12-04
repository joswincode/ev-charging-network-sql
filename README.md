# Urban EV Charging Network — MySQL Backend

A normalized relational database design and SQL analytics project modeling an urban EV charging network (modeled on Mumbai charging hubs). Built to demonstrate backend data modeling, integrity constraints, and operational SQL querying.

## Database Schema (5 Tables, 3NF)
- **stations**: Charging hub locations and total bay capacity.
- **chargers**: Individual charging units linked to stations, with connector types (`CCS2`, `Type 2`, `CHAdeMO`), pricing, and live hardware status (`Available`, `In_Use`, `Offline`, `Maintenance`).
- **vehicles**: Registered EVs with unique registration numbers and battery capacity.
- **charging_sessions**: Transactional log of charging sessions linking chargers and vehicles, with `CHECK` constraints enforcing valid timestamps and positive energy usage.
- **maintenance_tickets**: Hardware fault logs linked to chargers for operational tracking.

## Key SQL Concepts Demonstrated
- **Normalization & Keys**: 3NF schema using `PRIMARY KEY`, `FOREIGN KEY`, and `UNIQUE` constraints.
- **Data Integrity**: `ENUM` status controls and `CHECK` constraints (`energy_kwh > 0`, `end_time > start_time`).
- **Operational Queries**: Multi-table `INNER JOIN`, `LEFT JOIN ... IS NULL` (finding unused chargers), `WHERE` vs. `HAVING` filtering, peak-hour time extraction, and CRUD updates.

## How to Run (MySQL 8.0.16+)
1. Run `01_schema.sql` to create the database and tables.
2. Run `02_seed_data.sql` to load sample Mumbai hub data and edge cases.
3. Run `03_analysis_queries.sql` to execute analytical and CRUD queries.
