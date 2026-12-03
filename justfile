set shell := ["bash", "-Eeuo", "pipefail", "-c"]
set dotenv-load

compose := "docker compose -f infra/docker/docker-compose.yml --env-file .env"

local:
    {{ compose }} up -d --build --remove-orphans

cloud-local:
    #!/usr/bin/env bash
    set -Eeuo pipefail
    export POSTGRES_URL="$CLOUD_POSTGRES_URL" POSTGRES_USER="$CLOUD_POSTGRES_USER" POSTGRES_PASSWORD="$CLOUD_POSTGRES_PASSWORD"
    export MONGO_URI="$CLOUD_MONGO_URI" NEO4J_URI="$CLOUD_NEO4J_URI"
    export NEO4J_USER="$CLOUD_NEO4J_USER" NEO4J_PASSWORD="$CLOUD_NEO4J_PASSWORD"
    SPRING_PROFILES_ACTIVE=cloud ./mvnw spring-boot:run

deploy:
    az containerapp up --name "$AZURE_APP" --resource-group "$AZURE_RG" --source . --ingress external --target-port 8080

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

migrate-mongo:
    ./mvnw -q -B compile dependency:build-classpath -Dmdep.outputFile=target/classpath.txt
    java -cp "target/classes:$(cat target/classpath.txt)" com.example.moviereviewplatform.migration.PostgresToMongoMigration

migrate-graph:
    ./mvnw -q -B compile dependency:build-classpath -Dmdep.outputFile=target/classpath.txt
    java -cp "target/classes:$(cat target/classpath.txt)" com.example.moviereviewplatform.migration.PostgresToNeo4jMigration

mongo-reset:
    #!/usr/bin/env bash
    set -Eeuo pipefail
    db="${MONGO_DATABASE:-moviereview}"
    read -r -p "Drop MongoDB database '$db' in moviereview_mongo? [y/N] " answer
    [[ "$answer" == "y" ]] || { echo "Cancelled."; exit 1; }
    docker exec -i moviereview_mongo mongosh --quiet "$db" --eval 'db.dropDatabase()'
