set shell := ["bash", "-Eeuo", "pipefail", "-c"]
set dotenv-load

compose := "docker compose -f infra/docker/docker-compose.yml"
mongo_container := "moviereview_mongo"
migratorMongo := "com.example.moviereviewplatform.migration.PostgresToMongoMigration"
migratorGraph := "com.example.moviereviewplatform.migration.PostgresToNeo4jMigration"

up:
    {{ compose }} up -d --build

down:
    {{ compose }} down

#migrate dbs
migrate-mongo:
    #!/usr/bin/env bash
    set -Eeuo pipefail
    export MONGO_URI="${MONGO_URI}"
    export MONGO_DATABASE="${MONGO_DATABASE}"
    export DB_USER="${MIGRATION_DB_USER}"
    export DB_PASSWORD="${MIGRATION_DB_PASS}"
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
    export DB_USER="${MIGRATION_DB_USER}"
    export DB_PASSWORD="${MIGRATION_DB_PASS}"
    java="${JAVA_HOME:+$JAVA_HOME/bin/}java"
    "$java" -cp "target/classes:$(cat target/classpath.txt)" {{ migratorGraph }}


