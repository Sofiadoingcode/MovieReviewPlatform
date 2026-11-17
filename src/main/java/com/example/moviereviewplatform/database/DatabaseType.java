package com.example.moviereviewplatform.database;

public enum DatabaseType {
    postgres,
    mongo,
    neo4j;

    public static final String API_BASE = "/api/{db:postgres|mongo|neo4j}";
}
