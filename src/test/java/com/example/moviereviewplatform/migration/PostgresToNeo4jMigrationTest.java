package com.example.moviereviewplatform.migration;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.condition.EnabledIfEnvironmentVariable;

import static org.assertj.core.api.Assertions.assertThatCode;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

@EnabledIfEnvironmentVariable(named = "NEO4J_MIGRATION_TEST_DB_URL", matches = ".+")
class PostgresToNeo4jMigrationTest {

    @Test
    void acceptsAuditTableWhetherEmptyOrPopulatedButRejectsUnexpectedTables() throws Exception {
        try (Connection source = DriverManager.getConnection(System.getenv("NEO4J_MIGRATION_TEST_DB_URL"),
                System.getenv("NEO4J_MIGRATION_TEST_DB_USER"),
                System.getenv("NEO4J_MIGRATION_TEST_DB_PASSWORD"))) {
            source.setAutoCommit(false);
            try (Statement sql = source.createStatement()) {
                sql.execute("DELETE FROM moviereview.audit_log");
                assertThatCode(() -> PostgresToNeo4jMigration.checkSourceSchema(source)).doesNotThrowAnyException();

                sql.execute("""
                        INSERT INTO moviereview.audit_log (table_name, record_id, action)
                        VALUES ('movies', 1, 'INSERT')
                        """);
                assertThatCode(() -> PostgresToNeo4jMigration.checkSourceSchema(source)).doesNotThrowAnyException();

                sql.execute("CREATE TABLE moviereview.unexpected_migration_test (id INTEGER)");
                assertThatThrownBy(() -> PostgresToNeo4jMigration.checkSourceSchema(source))
                        .isInstanceOf(IllegalStateException.class)
                        .hasMessageContaining("unexpected_migration_test");
            } finally {
                source.rollback();
            }
        }
    }
}
