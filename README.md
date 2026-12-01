# Celestial Bodies Database

A PostgreSQL database of galaxies, stars, planets, moons and asteroids, built as part of the [freeCodeCamp](https://www.freecodecamp.org/) **Relational Databases** certification.

## Overview

The `universe` database models a small slice of the cosmos. Each table is linked to the one above it, from galaxy down to moon:

```mermaid
erDiagram
    galaxy ||--o{ star : contains
    star ||--o{ planet : hosts
    star ||--o{ asteroid : hosts
    planet ||--o{ moon : orbited_by
```

## Tables

| Table | Rows | Key columns |
|-------|------|-------------|
| `galaxy` | 7 | `galaxy_id`, `name`, `constellation`, `description`, `designations`, `our_galaxy` |
| `star` | 8 | `star_id`, `name`, `distance_in_lightyears`, `star_class`, `galaxy_id` (FK) |
| `planet` | 17 | `planet_id`, `name`, `has_life`, `distance_in_lightyears`, `star_id` (FK) |
| `moon` | 21 | `moon_id`, `name`, `diameter_in_km`, `temprature_in_celcius`, `planet_id` (FK) |
| `asteroid` | 4 | `asteroid_id`, `name`, `diameter_in_km`, `is_hazardous`, `star_id` (FK) |

Every table has a serial primary key (`<table>_id`) and a `UNIQUE`, `NOT NULL` `name` column.

## Getting Started

### Prerequisites

- PostgreSQL 12 or later
- A `freecodecamp` database user (the dump sets this as the owner)

### Restore the database

```bash
psql --username=freecodecamp --dbname=postgres < universe.sql
```

The dump starts with `DROP DATABASE universe;`. On a first run, when the database doesn't exist yet, that line prints an error you can ignore, and the rest of the script still runs.

### Connect

```bash
psql --username=freecodecamp --dbname=universe
```

## Example Queries

Planets and the star they orbit:

```sql
SELECT p.name AS planet, s.name AS star
FROM planet p
JOIN star s USING (star_id);
```

Moons of Saturn:

```sql
SELECT m.name
FROM moon m
JOIN planet p USING (planet_id)
WHERE p.name = 'Saturn';
```

Number of stars in each galaxy:

```sql
SELECT g.name, COUNT(s.star_id) AS stars
FROM galaxy g
LEFT JOIN star s USING (galaxy_id)
GROUP BY g.name
ORDER BY stars DESC;
```

## Project Files

- `universe.sql`: full database dump (schema and data), created with `pg_dump`

## Acknowledgements

Built for the freeCodeCamp *Build a Celestial Bodies Database* certification project.
