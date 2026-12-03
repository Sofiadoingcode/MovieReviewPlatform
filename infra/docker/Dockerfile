FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /build
COPY pom.xml .
RUN mvn -q -B dependency:go-offline
COPY src ./src
RUN mvn -q -B package -DskipTests

FROM eclipse-temurin:17-jre
RUN apt-get update \
    && apt-get install -y --no-install-recommends curl \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /app

# The MongoDB migration reads infra/mongo/*_MongoDBSchema.json relative to the
# working directory.
COPY --from=build /build/target/moviereviewplatform-*.jar app.jar
COPY infra/mongo /app/infra/mongo
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
