set shell := ["bash", "-Eeuo", "pipefail", "-c"]
set dotenv-load

compose := "docker compose -f infra/docker/docker-compose.yml"
mongo_container := "moviereview_mongo"
migrator := "com.example.moviereviewplatform.migration.PostgresToMongoMigration"

up:
    {{ compose }} up -d

down:
    {{ compose }} down

#migrate dbs
migrate:
    #!/usr/bin/env bash
    set -Eeuo pipefail
    export MONGO_URI="${MONGO_URI}"
    export MONGO_DATABASE="${MONGO_DATABASE}"
    java="${JAVA_HOME:+$JAVA_HOME/bin/}java"
    "$java" -cp "target/classes:$(cat target/classpath.txt)" {{ migrator }}

mongo-reset:
    #!/usr/bin/env bash
    set -Eeuo pipefail
    db="${MONGO_DATABASE:-moviereview}"
    read -r -p "Drop MongoDB database '$db' in {{ mongo_container }}? [y/N] " answer
    [[ "$answer" == "y" ]] || { echo "Cancelled."; exit 1; }
    docker exec -i {{ mongo_container }} mongosh --quiet "$db" --eval 'db.dropDatabase()'
