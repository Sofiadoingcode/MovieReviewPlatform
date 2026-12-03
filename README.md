# MovieReviewPlatform

See the [setup guide](docs/setup.md) to get the project running locally.

Core Features
Users
User registration and login
Movies / TV
Browse movies
Search for movies / TV
View movie / tv details
AI-generated movie summaries (OpenCode API, stored per database)
Genres, actors, directors and release information

Users can:
Add movies / tv to a watchlist
Mark movies as watched
Rate movies
Write reviews
Track watch history

## Database dumps

Each dump script writes to `dumps/`, and each load script restores from it. Run them with the local stack up (`just local`).

| Database | Dump | Load | Files |
|----------|------|------|-------|
| PostgreSQL | `bash scripts/postgres-dump.sh` | `bash scripts/postgres-load.sh` | `dumps/postgres/moviereview.sql` |
| MongoDB | `bash scripts/mongo-dump.sh` | `bash scripts/mongo-load.sh` | `dumps/mongo/moviereview.archive` |
| Neo4j | `bash scripts/neo4j-dump.sh` | `bash scripts/neo4j-load.sh` | `dumps/neo4j/neo4j.dump` |

Load replaces the current data. The Neo4j scripts stop and restart the Neo4j container.