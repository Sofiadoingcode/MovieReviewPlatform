# Setup

How to get MovieReviewPlatform running locally.

## Prerequisites

- **JDK 17** (the project compiles with `maven.compiler.source/target` 17)
- **Maven 3.9+** (there is no Maven wrapper yet, so use a local `mvn`)
- **Docker** with Docker Compose v2 (`docker compose`)
- Optional: a database client (`psql`, IntelliJ Database tool, DBeaver, …)

## 1. Start the database

The PostgreSQL database is defined in `infra/docker/docker-compose.yml`.

```bash
cd infra/docker
docker compose up -d
```

This starts a `postgres:18` container named `moviereview_db` on port `5432`.

On the **first** start (when the data volume is empty) Postgres runs the scripts in `/docker-entrypoint-initdb.d` in order:

| Order | File | What it does |
|-------|------|--------------|
| 1 | `infra/docker/init.sql` | Creates the `moviereview` schema, all tables, foreign keys and indexes |
| 2 | `infra/docker/seed.sql` | Inserts sample users, movies, actors, creators, genres, reviews, watchlists and subscriptions |

Check that the container is up and the scripts ran without errors:

```bash
docker compose ps
docker compose logs postgres
```

### Connection details

| Setting  | Value |
|----------|-------|
| Host     | `localhost` |
| Port     | `5432` |
| Database | `moviereview` |
| User     | `postgres` |
| Password | `mypassword` |
| Schema   | `moviereview` |

JDBC URL:

```
jdbc:postgresql://localhost:5432/moviereview?currentSchema=moviereview
```

The tables live in the `moviereview` schema, not `public`. Set the schema (as in the JDBC URL above) or qualify table names, e.g. `moviereview.movies`.

The PostgreSQL setup also installs `calculateRatingOnMovie.sql`, `trendingMoviesView.sql`,
and `infra/docker/15-expire-subscriptions.sql`.
For an existing PostgreSQL volume, apply these scripts as the database owner (they can be
rerun without deleting data):

```bash
docker exec -i moviereview_db psql -v ON_ERROR_STOP=1 -U postgres -d moviereview < calculateRatingOnMovie.sql
docker exec -i moviereview_db psql -v ON_ERROR_STOP=1 -U postgres -d moviereview < trendingMoviesView.sql
docker exec -i moviereview_db psql -v ON_ERROR_STOP=1 -U postgres -d moviereview < infra/docker/15-expire-subscriptions.sql
```

In PowerShell, apply the last script with:

```powershell
Get-Content -Raw infra\docker\15-expire-subscriptions.sql | docker exec -i moviereview_db psql -v ON_ERROR_STOP=1 -U postgres -d moviereview
```

The last script installs the `moviereview.expire_subscriptions()` procedure and updates
the nightly pg_cron job without immediately changing subscription data. The database
owner can also run `CALL moviereview.expire_subscriptions();` manually to expire
overdue active PostgreSQL subscriptions. It does not update MongoDB or Neo4j.

The Neo4j migration copies application data from PostgreSQL; PostgreSQL's `audit_log`
is intentionally not copied and may be empty or populated.

Run these commands from the repository root. Once installed, the authenticated API exposes:

- `GET /api/{db}/movies/{movieId}/average-rating`, where `db` is `postgres`, `mongo`,
  or `neo4j`: returns `movieId` and `averageRating` (null when the movie has no reviews;
  404 if the movie does not exist). Each database calculates the average from its own
  reviews; PostgreSQL uses the stored function, while MongoDB and Neo4j use native
  aggregation queries. MongoDB and Neo4j return floating-point averages, so precision
  may differ from PostgreSQL's numeric result.
- `GET /api/postgres/movies/trending`: returns movie `id`, `title`, and `appearances`
  for watchlist additions in the last 24 hours, ordered by count descending and then ID.

The PostgreSQL integration test is opt-in. Point `STATISTICS_TEST_DB_URL`,
`STATISTICS_TEST_DB_USER`, and `STATISTICS_TEST_DB_PASSWORD` at an **empty, disposable**
database initialized with the schema and these scripts, then run
`mvnw.cmd -Dtest=PostgresMovieStatisticsControllerTest test` on Windows. The test data is
rolled back, but the test expects no existing watchlist entries.

To test the subscription procedure, set `PROCEDURE_TEST_DB_URL`,
`PROCEDURE_TEST_DB_USER`, and `PROCEDURE_TEST_DB_PASSWORD` to an **empty, disposable**
PostgreSQL database initialized with the project scripts, using the database owner.
Run `mvnw.cmd -Dtest=PostgresSubscriptionProcedureTest test` on Windows. The test
fixtures are rolled back.

To run the MongoDB and Neo4j rating integration tests, point
`STATISTICS_TEST_MONGO_URI` and `STATISTICS_TEST_NEO4J_URI` at disposable databases and
set `STATISTICS_TEST_NEO4J_PASSWORD`. Then run
`mvnw.cmd -Dtest=NoSqlMovieRatingControllerTest test` on Windows. The tests insert and
remove their own fixtures.

To run the Neo4j migration schema regression test, set `NEO4J_MIGRATION_TEST_DB_URL`,
`NEO4J_MIGRATION_TEST_DB_USER`, and `NEO4J_MIGRATION_TEST_DB_PASSWORD` to a disposable
PostgreSQL database initialized with the project schema, using the database owner.
Run `mvnw.cmd -Dtest=PostgresToNeo4jMigrationTest test` on Windows. The test rolls back
its changes.

### Database roles

`init.sql` creates two login roles besides the `postgres` superuser (which owns the tables). The application never connects as a superuser.

| Role | Privileges | Used by |
|------|------------|---------|
| `postgres` | Superuser, owns the schema and tables | Initial setup, manual administration |
| `moviereview_app` (password `app_password`) | `SELECT/INSERT/UPDATE/DELETE` on all tables, `USAGE/SELECT` on sequences; no DDL | The Spring Boot API (`DB_USER` / `DB_PASS`) |
| `moviereview_readonly` (password `readonly_password`) | `SELECT` only | Mongo/Neo4j migrations (`MIGRATION_DB_USER` / `MIGRATION_DB_PASS`) |

Copy `.env.example` to `.env` to use these (if you already have a `.env`, add `MIGRATION_DB_USER` / `MIGRATION_DB_PASS` and change `DB_USER` / `DB_PASS` to the `moviereview_app` values — the `just migrate-*` recipes fail without the migration variables). These passwords are for local development only.

**Existing volume:** the roles and the new `users.role` column are only created on the first start of an empty volume. If you already have volumes, run `docker compose down -v` and then `docker compose up -d` once. This deletes **all three** local volumes (PostgreSQL, MongoDB and Neo4j). Afterwards run `just migrate-mongo` and `just migrate-graph` again: Mongo and Neo4j only get user roles through the migrations, and users migrated before this change are treated as `USER` (so `admin` gets 403 on `/api/mongo` and `/api/neo4j` until you re-migrate).

### Seed login

The seeded users `admin` (role `ADMIN`) and `user` (role `USER`) both have the local dev password `moviereview-dev`. Log in via `POST /api/postgres/auth/login`. Only `ADMIN` can create or delete movies.

### Verify the data

```bash
docker exec -it moviereview_db psql -U postgres -d moviereview \
  -c "SET search_path TO moviereview; SELECT id, title, release_year FROM movies;"
```

You should see the five seeded movies (Inception, The Dark Knight, Interstellar, The Matrix, Pulp Fiction).

## 2. Build the project

From the repository root:

```bash
mvn clean verify
```



