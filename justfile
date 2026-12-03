set shell := ["bash", "-Eeuo", "pipefail", "-c"]
set dotenv-load

compose := "docker compose -f infra/docker/docker-compose.yml --env-file .env"

local:
    {{ compose }} up -d --build --remove-orphans

down:
    {{ compose }} down --remove-orphans

logs:
    {{ compose }} logs -f app

db-reset:
    #!/usr/bin/env bash
    set -Eeuo pipefail
    read -r -p "Delete ALL local database data? [y/N] " answer
    [[ "$answer" == "y" ]] || { echo "Cancelled."; exit 1; }
    {{ compose }} down -v --remove-orphans

mongo-reset:
    #!/usr/bin/env bash
    set -Eeuo pipefail
    db="${MONGO_DATABASE:-moviereview}"
    read -r -p "Drop MongoDB database '$db' in moviereview_mongo? [y/N] " answer
    [[ "$answer" == "y" ]] || { echo "Cancelled."; exit 1; }
    docker exec -i moviereview_mongo mongosh --quiet "$db" --eval 'db.dropDatabase()'

migrate-mongo:
    ./mvnw -q -B compile dependency:build-classpath -Dmdep.outputFile=target/classpath.txt
    java -cp "target/classes:$(cat target/classpath.txt)" com.example.moviereviewplatform.migration.PostgresToMongoMigration

migrate-graph:
    ./mvnw -q -B compile dependency:build-classpath -Dmdep.outputFile=target/classpath.txt
    java -cp "target/classes:$(cat target/classpath.txt)" com.example.moviereviewplatform.migration.PostgresToNeo4jMigration

deploy:
    #!/usr/bin/env bash
    set -Eeuo pipefail
    : "${AZURE_RG:?set AZURE_RG in .env}" "${AZURE_APP:?set AZURE_APP in .env}"
    az containerapp up --name "$AZURE_APP" --resource-group "$AZURE_RG" --source . --ingress external --target-port 8080
