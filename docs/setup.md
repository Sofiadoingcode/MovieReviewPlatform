# Setup

How to get MovieReviewPlatform running locally.

## Prerequisites

- **JDK 17** (the project compiles with `maven.compiler.source/target` 17)
- **Maven 3.9+** (there is no Maven wrapper yet, so use a local `mvn`)
- **Docker** with Docker Compose v2 (`docker compose`)
- Optional: a database client (`psql`, IntelliJ Database tool, DBeaver, …)

## 1. Start the stack

`../infra/docker/docker-compose.local.yml` defines the whole local stack: PostgreSQL, MongoDB,
Neo4j, an Ollama LLM server (with a one-shot `ollama-pull` container that downloads the
model), and the Spring Boot API.

```bash
just up          # or: docker compose -f infra/docker/docker-compose.local.yml up -d --build
```

On the **first** start (empty volumes) PostgreSQL seeds its schema and data through
`/docker-entrypoint-initdb.d`, Ollama downloads the model (`llama3.2:1b`, about 1.3 GB)
in the background, and the API starts on `http://localhost:8080` once the databases are
healthy. The API serves movies without summaries until the model finishes downloading.

On the **first** start (empty volumes) PostgreSQL seeds its schema and data through
`/docker-entrypoint-initdb.d`, and one-shot `migrate-mongo` / `migrate-graph`
containers copy the PostgreSQL data into MongoDB and Neo4j before the API starts.
The runners skip destinations that already hold data, so a repeated
`docker compose up` (or a `down && up` with kept volumes) does not fail. To force a
fresh copy, reset the destinations and re-run:

```bash
just mongo-reset && just migrate-mongo
just migrate-graph
```

Each database is also reachable directly for exploration: PostgreSQL on `5432`
(user `postgres` / `mypassword`, database `moviereview`, schema `moviereview`),
MongoDB on `27017`, Neo4j on `7474` (http) and `7687` (bolt, `neo4j` / `mypassword`),
and Ollama on `11434`.

The whole `infra/db/init/` directory is mounted as `/docker-entrypoint-initdb.d`, so on
the **first** start (when the data volume is empty) PostgreSQL runs every script in it,
sorted by filename:

| File | What it does |
|------|--------------|
| `01-init.sql` | Creates the `moviereview` schema, all tables, foreign keys, indexes, roles and audit triggers |
| `02`–`14` | Seed data: users, movies, actors, creators, genres, watchlists, reviews, subscriptions |
| `15-expire-subscriptions.sql` | Nightly pg_cron job that expires overdue subscriptions |
| `16-movie-ai-summaries.sql` | Table for the AI summaries (idempotent; a no-op on fresh volumes) |
| `17-calculateRatingOnMovie.sql`, `18-trendingMoviesView.sql` | Stored function and trending view |
| `19-movie-search-indexes.sql` | Trigram and review-list indexes for search |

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
`../infra/db/init/15-expire-subscriptions.sql`, and
`../infra/db/init/16-movie-ai-summaries.sql` (the table behind the AI summary feature).
For an existing PostgreSQL volume, apply these scripts as the database owner (they can be
rerun without deleting data):

```bash
docker exec -i moviereview_db psql -v ON_ERROR_STOP=1 -U postgres -d moviereview < infra/db/init/17-calculateRatingOnMovie.sql
docker exec -i moviereview_db psql -v ON_ERROR_STOP=1 -U postgres -d moviereview < infra/db/init/18-trendingMoviesView.sql
docker exec -i moviereview_db psql -v ON_ERROR_STOP=1 -U postgres -d moviereview < infra/db/init/15-expire-subscriptions.sql
docker exec -i moviereview_db psql -v ON_ERROR_STOP=1 -U postgres -d moviereview < infra/db/init/16-movie-ai-summaries.sql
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
- `GET /api/{db}/movies/{movieId}`: the movie details now include an `aiSummary` field
  (see [AI summaries](#ai-summaries-local-model) below).
- `POST /api/{db}/movies/{movieId}/ai-summary`: regenerates and replaces the stored
  summary of one movie with the local model. Only `ADMIN` can call it; it returns the
  updated movie details and fails with `502 Bad Gateway` when the model is unavailable.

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

`01-init.sql` creates two login roles besides the `postgres` superuser (which owns the tables). In docker compose the API and the migration containers connect as `postgres` for simplicity; when you run the API yourself, use `moviereview_app` instead.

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

### AI summaries (local model)

Every movie details response carries an `aiSummary` field. Summaries are generated
on demand by a **local** LLM — there is no external API — and stored so the model runs
only once per movie:

- **First view:** `GET /api/{db}/movies/{movieId}` asks the local Ollama model for a
  two-to-three sentence spoiler-free summary based on the movie's title, year,
  description, genres and actors, stores it in the requested database, and returns it.
  If the model is down or still downloading, the response still contains the movie,
  with `aiSummary: null`, and nothing is stored.
- **Later views:** the stored summary is returned without calling the model.
- `POST /api/{db}/movies/{movieId}/ai-summary` (admin only) regenerates and replaces
  the stored summary, e.g. after switching models via `OLLAMA_MODEL`.

The summaries live in a dedicated entity per database, not on the movie records:

| Database | Storage |
|----------|---------|
| PostgreSQL | `moviereview.movie_ai_summaries` table (FK to `movies`, one row per movie, stores the model name) |
| MongoDB | `movieAiSummaries` collection (referenced by `movieId`, unique index) |
| Neo4j | `(:movie)-[:has_summary]->(:movieAiSummary)` nodes |

Both migrations copy the table, so summaries generated before a re-migration are
carried into MongoDB and Neo4j as well. The model is configurable:

```bash
OLLAMA_MODEL=qwen2.5:1.5b docker compose -f infra/docker/docker-compose.local.yml up -d
```

To run the API **outside** compose (e.g. from your IDE), start the databases and
Ollama with `docker compose up -d postgres mongo neo4j ollama ollama-pull` and use
`OLLAMA_BASE_URL=http://localhost:11434` (the default) — see `.env.example`.

## 2. Build the project

From the repository root:

```bash
mvn clean verify
```



