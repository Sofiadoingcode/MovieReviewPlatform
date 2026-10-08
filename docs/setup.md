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

> These credentials are for local development only.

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

This compiles the code and runs the tests (JUnit 5 + Mockito).

## Common tasks

### Stop the database

```bash
cd infra/docker
docker compose down
```

Data is kept in the `pg_volume` Docker volume.

### Reset the database

The init scripts **only run when the volume is empty**. Changing `init.sql` or `seed.sql` has no effect on an existing database. To apply changes, delete the volume and start again:

```bash
cd infra/docker
docker compose down -v
docker compose up -d
```

`-v` deletes all data in the database.

## Troubleshooting

- **Port 5432 already in use**: another Postgres is running locally. Stop it, or change the host port in `docker-compose.yml` (e.g. `"5433:5432"`) and use that port when you connect.
- **`relation "movies" does not exist`**: the client is using the `public` schema. Set the schema to `moviereview` (see [Connection details](#connection-details)).
- **Tables or seed data missing**: an init script probably failed. Check `docker compose logs postgres`, fix the script, then [reset the database](#reset-the-database).

## Related docs

- Database diagrams: `docs/diagrams/` (`erd.png`, `logical-db.png`, `conceptual-db.png`, editable source in `database-mandatory1.drawio`, dbdiagram.io source in `erd.sql`)
