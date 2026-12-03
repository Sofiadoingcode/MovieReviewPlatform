set shell := ["bash", "-Eeuo", "pipefail", "-c"]
set dotenv-load

local := "docker compose -f infra/docker/docker-compose.local.yml --env-file .env"
cloud := "docker compose -f infra/docker/docker-compose.cloud.yml --env-file .env"
mongo_container := "moviereview_mongo"
migratorMongo := "com.example.moviereviewplatform.migration.PostgresToMongoMigration"
migratorGraph := "com.example.moviereviewplatform.migration.PostgresToNeo4jMigration"

# everything local (databases in Docker on your Mac)
local:
    {{ local }} up -d --build --remove-orphans

# databases in the cloud, app local
cloud:
    {{ cloud }} up -d --build --remove-orphans

# stop everything (data is kept)
down:
    {{ local }} down --remove-orphans

logs:
    {{ local }} logs -f app

# wipe LOCAL Postgres/Mongo/Neo4j data (keeps the Ollama model) and start again
db-reset:
    #!/usr/bin/env bash
    set -Eeuo pipefail
    read -r -p "Delete ALL local database data? [y/N] " answer
    [[ "$answer" == "y" ]] || { echo "Cancelled."; exit 1; }
    {{ local }} down --remove-orphans
    docker volume rm -f moviereviewplatform_pg_volume moviereviewplatform_mongo_volume moviereviewplatform_neo4j_volume

#migrate dbs (for cloud: just --dotenv-filename .env.cloud migrate-mongo)
migrate-mongo:
    #!/usr/bin/env bash
    set -Eeuo pipefail
    export MONGO_URI="${MONGO_URI}"
    export MONGO_DATABASE="${MONGO_DATABASE}"
    export DB_USER="${DB_USER}"
    export DB_PASSWORD="${DB_PASS}"
    java="${JAVA_HOME:+$JAVA_HOME/bin/}java"
    "$java" -cp "target/classes:$(cat target/classpath.txt)" {{ migratorMongo }}

mongo-reset:
    #!/usr/bin/env bash
    set -Eeuo pipefail
    db="${MONGO_DATABASE:-moviereview}"
    read -r -p "Drop MongoDB database '$db' in {{ mongo_container }}? [y/N] " answer
    [[ "$answer" == "y" ]] || { echo "Cancelled."; exit 1; }
    docker exec -i {{ mongo_container }} mongosh --quiet "$db" --eval 'db.dropDatabase()'

migrate-graph:
    #!/usr/bin/env bash
    set -Eeuo pipefail
    export NEO4J_URI="${NEO4J_URI}"
    export NEO4J_USER="${NEO4J_USER}"
    export NEO4J_PASSWORD="${NEO4J_PASSWORD}"
    export NEO4J_DATABASE="${NEO4J_DATABASE}"
    export DB_USER="${DB_USER}"
    export DB_PASSWORD="${DB_PASS}"
    java="${JAVA_HOME:+$JAVA_HOME/bin/}java"
    "$java" -cp "target/classes:$(cat target/classpath.txt)" {{ migratorGraph }}