# MovieReviewPlatform

A Spring Boot API for movies and reviews. It runs on PostgreSQL, MongoDB and Neo4j, and generates AI summaries through the OpenCode API.

Full setup steps: [docs/setup.md](docs/setup.md).

## Quick start

1. Copy `.env.example` to `.env` and fill it in.
2. Run `just local`.
3. Open http://localhost:8080. Log in as `admin` (password `moviereview-dev`).

Stop with `just down`. Delete all local data with `just db-reset`.

## Migrating from PostgreSQL

The migrations copy PostgreSQL data into MongoDB and Neo4j once. They never change PostgreSQL.

```bash
just migrate-mongo
just migrate-graph
```

Each migration needs an empty destination. To run it again, empty the destination first: `just mongo-reset` for MongoDB, or `just db-reset` for everything.

## Dumps

Dump and load scripts live in `scripts/`. Dump files go in `dumps/`.

| Database | Dump | Load |
|----------|------|------|
| PostgreSQL | `bash scripts/postgres-dump.sh` | `bash scripts/postgres-load.sh` |
| MongoDB | `bash scripts/mongo-dump.sh` | `bash scripts/mongo-load.sh` |
| Neo4j | `bash scripts/neo4j-dump.sh` | `bash scripts/neo4j-load.sh` |

Loading replaces the current data.

## Layout

- `src/` — Spring Boot application
- `infra/db/init/` — PostgreSQL schema, seed data, roles
- `infra/docker/` — Docker Compose file
- `infra/spec.yaml` — API specification
- `scripts/`, `dumps/`, `docs/`
