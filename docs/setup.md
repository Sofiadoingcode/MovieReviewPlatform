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



