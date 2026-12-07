package com.example.moviereviewplatform.support;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.regex.Pattern;
import java.util.stream.Stream;
import org.springframework.test.context.DynamicPropertyRegistry;
import org.springframework.test.context.DynamicPropertySource;
import org.testcontainers.postgresql.PostgreSQLContainer;
import org.testcontainers.utility.MountableFile;

/**
 * One PostgreSQL 18 container for the whole test run. It is created by the same scripts as
 * docker compose (infra/db/init: schema, triggers, procedures, views, roles) but without the
 * seed data, and the application connects to it as the least-privilege role moviereview_app.
 */
public abstract class PostgresIntegrationTest {

    private static final Path INIT_SCRIPTS = Path.of("infra/db/init");
    // 02-users.sql … 14-user_subscriptions.sql only insert seed rows; the tests create their own
    private static final Pattern SEED_SCRIPT = Pattern.compile("(0[2-9]|1[0-4])-.*");

    protected static final PostgreSQLContainer POSTGRES = new PostgreSQLContainer("postgres:18")
            .withDatabaseName("moviereview")
            .withUsername("postgres")
            .withPassword("postgres")
            .withUrlParam("currentSchema", "moviereview");

    static {
        try (Stream<Path> scripts = Files.list(INIT_SCRIPTS)) {
            scripts.filter(script -> !SEED_SCRIPT.matcher(script.getFileName().toString()).matches())
                    .forEach(script -> POSTGRES.withCopyFileToContainer(MountableFile.forHostPath(script),
                            "/docker-entrypoint-initdb.d/" + script.getFileName()));
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
        POSTGRES.start();
    }

    @DynamicPropertySource
    static void postgresProperties(DynamicPropertyRegistry registry) {
        registry.add("spring.datasource.url", POSTGRES::getJdbcUrl);
        registry.add("spring.datasource.username", () -> "moviereview_app");
        registry.add("spring.datasource.password", () -> "app_password");
    }

    public static Connection superuserConnection() throws SQLException {
        return connectAs(POSTGRES.getUsername(), POSTGRES.getPassword());
    }

    public static Connection connectAs(String role, String password) throws SQLException {
        return DriverManager.getConnection(POSTGRES.getJdbcUrl(), role, password);
    }
}
