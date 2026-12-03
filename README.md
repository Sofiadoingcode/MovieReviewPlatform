# MovieReviewPlatform

A Spring Boot backend for browsing, reviewing and rating movies. The same API runs on three databases: PostgreSQL, MongoDB and Neo4j. AI summaries are generated through the OpenCode API and stored in each database.

## Layout

- `src/` — Spring Boot application (controllers, services, data access, migrations)
- `infra/db/init/` — PostgreSQL schema, seed data, procedures, views, roles
- `infra/docker/` — Docker Compose file for the local stack
- `infra/mongo/` — MongoDB validation schemas
- `infra/spec.yaml` — OpenAPI specification
- `scripts/` — database dump and load scripts
- `dumps/` — database dump files
- `docs/` — setup notes and report material
- `Dockerfile`, `justfile` — image build and task runner

## Setup

Requirements: JDK 17, Docker with Compose v2, `just`, and an OpenCode API key.

1. Copy `.env.example` to `.env` and fill it in. Do not commit `.env`.
2. Start the stack:

   ```bash
   just local
   ```

   The API is at http://localhost:8080. The first start creates the PostgreSQL schema and seed data, then copies it into MongoDB and Neo4j.

3. Log in with `admin` or `user` (password `moviereview-dev`) to get a token from `POST /api/postgres/auth/login`. Only `admin` can create or delete movies.

Stop with `just down`. Delete all local data with `just db-reset`.

## Importing the databases from dumps

Load the dumps instead of re-running the migrations. Run these with the stack up:

| Database | Load | Dump file |
|----------|------|-----------|
| PostgreSQL | `bash scripts/postgres-load.sh` | `dumps/postgres/moviereview.sql` |
| MongoDB | `bash scripts/mongo-load.sh` | `dumps/mongo/moviereview.archive` |
| Neo4j | `bash scripts/neo4j-load.sh` | `dumps/neo4j/neo4j.dump` |

Loading replaces the current data. The Neo4j scripts stop and restart the Neo4j container.

To create the dumps, use the matching `*-dump.sh` scripts.

## Database users

| Role | Used by | Access |
|------|---------|--------|
| `postgres` | administration | full access |
| `moviereview_app` | the API | read and write, no DDL |
| `moviereview_readonly` | migrations | read only |
| `moviereview_restricted` | reporting | catalog and reviews, but not user passwords, subscriptions or the audit log |

The passwords are for local development only.

## Documentation

- `docs/setup.md` — setup steps in more detail
- `infra/spec.yaml` — API reference
