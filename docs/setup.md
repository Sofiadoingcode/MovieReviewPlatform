# Setup

You need JDK 17, Docker, `just`, and an OpenCode API key.

## 1. Configure

Copy `.env.example` to `.env` and fill in the values. Never commit `.env`.

## 2. Run locally

```bash
just local
```

The app runs at http://localhost:8080 with PostgreSQL, MongoDB and Neo4j in Docker. Stop with `just down`. Delete the data with `just db-reset`.

Login: `admin` or `user`, password `moviereview-dev`. Only `admin` can create or delete movies.

## 3. Copy data into MongoDB and Neo4j

```bash
just migrate-mongo
just migrate-graph
```

Each copy needs an empty destination. Use `just mongo-reset` or `just db-reset` to empty it.

## 4. Deploy to Azure

Pushing to `main` deploys through `.github/workflows/deploy.yml`. Set these first:

- GitHub secret `AZURE_CREDENTIALS` (service principal JSON)
- GitHub variables `AZURE_RG` and `AZURE_APP`
- Runtime secrets and environment variables on the Container App, from `.env`. Use `SPRING_PROFILES_ACTIVE=cloud`.

Atlas must allow `0.0.0.0/0`. The Azure PostgreSQL server needs `pg_cron` enabled, and the scripts in `infra/db/init/` applied once.

## 5. Tests

Docker must be running. The tests start their own throwaway PostgreSQL 18, MongoDB 8 and Neo4j 5 containers (Testcontainers), built from the scripts in `infra/db/init/` without the seed data, so the local databases are not touched.

```bash
./mvnw verify
```
