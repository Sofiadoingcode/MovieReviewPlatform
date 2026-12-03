package com.example.moviereviewplatform.database;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.UUID;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.condition.EnabledIfEnvironmentVariable;

import static org.assertj.core.api.Assertions.assertThat;

@EnabledIfEnvironmentVariable(named = "PROCEDURE_TEST_DB_URL", matches = ".+")
class PostgresSubscriptionProcedureTest {

    @Test
    void expiresOnlyDueActiveSubscriptionsAndCanBeRepeated() throws Exception {
        try (Connection connection = connect()) {
            connection.setAutoCommit(false);
            try (Statement sql = connection.createStatement()) {
                sql.execute("SET LOCAL search_path TO moviereview, public");
                int user = insertId(connection,
                        "INSERT INTO users (username, password_hash) VALUES (?, 'unused') RETURNING id");
                int plan = insertId(connection,
                        "INSERT INTO subscription_plans (name, price, duration_days) VALUES (?, 1, 1) RETURNING id");
                int overdue = subscription(connection, user, plan, "ACTIVE", -3600);
                int due = subscription(connection, user, plan, "ACTIVE", 0);
                int future = subscription(connection, user, plan, "ACTIVE", 3600);
                int cancelled = subscription(connection, user, plan, "CANCELLED", -3600);
                int expired = subscription(connection, user, plan, "EXPIRED", -3600);

                sql.execute("SET LOCAL search_path TO public");
                sql.execute("CALL moviereview.expire_subscriptions()");
                assertThat(status(connection, overdue)).isEqualTo("EXPIRED");
                assertThat(status(connection, due)).isEqualTo("EXPIRED");
                assertThat(status(connection, future)).isEqualTo("ACTIVE");
                assertThat(status(connection, cancelled)).isEqualTo("CANCELLED");
                assertThat(status(connection, expired)).isEqualTo("EXPIRED");

                sql.execute("CALL moviereview.expire_subscriptions()");
                try (PreparedStatement query = connection.prepareStatement("""
                        SELECT count(*) FROM moviereview.audit_log
                        WHERE table_name = 'user_subscriptions' AND action = 'UPDATE'
                          AND record_id IN (?, ?)
                        """)) {
                    query.setInt(1, overdue);
                    query.setInt(2, due);
                    try (ResultSet events = query.executeQuery()) {
                        events.next();
                        assertThat(events.getInt(1)).isEqualTo(2);
                    }
                }
            } finally {
                connection.rollback();
            }
        }
    }

    @Test
    void scheduledJobCallsProcedureAndReadonlyRoleCannotExecuteIt() throws Exception {
        try (Connection connection = connect(); Statement sql = connection.createStatement()) {
            try (ResultSet job = sql.executeQuery("""
                    SELECT schedule, command, active FROM cron.job
                    WHERE jobname = 'expire-subscriptions'
                    """)) {
                assertThat(job.next()).isTrue();
                assertThat(job.getString("schedule")).isEqualTo("0 2 * * *");
                assertThat(job.getString("command")).isEqualTo("CALL moviereview.expire_subscriptions()");
                assertThat(job.getBoolean("active")).isTrue();
                assertThat(job.next()).isFalse();
            }
            try (ResultSet privileges = sql.executeQuery("""
                    SELECT has_function_privilege('moviereview_readonly',
                        'moviereview.expire_subscriptions()', 'EXECUTE')
                    """)) {
                privileges.next();
                assertThat(privileges.getBoolean(1)).isFalse();
            }
        }
    }

    private Connection connect() throws Exception {
        return DriverManager.getConnection(System.getenv("PROCEDURE_TEST_DB_URL"),
                System.getenv("PROCEDURE_TEST_DB_USER"), System.getenv("PROCEDURE_TEST_DB_PASSWORD"));
    }

    private int insertId(Connection connection, String query) throws Exception {
        try (PreparedStatement statement = connection.prepareStatement(query)) {
            statement.setString(1, "procedure-test-" + UUID.randomUUID());
            try (ResultSet result = statement.executeQuery()) {
                result.next();
                return result.getInt(1);
            }
        }
    }

    private int subscription(Connection connection, int user, int plan, String status, int expiryOffset)
            throws Exception {
        try (PreparedStatement statement = connection.prepareStatement("""
                INSERT INTO user_subscriptions (user_id, plan_id, status, started_at, expires_at)
                VALUES (?, ?, ?, CURRENT_TIMESTAMP - INTERVAL '2 days',
                        CURRENT_TIMESTAMP + (? * INTERVAL '1 second'))
                RETURNING id
                """)) {
            statement.setInt(1, user);
            statement.setInt(2, plan);
            statement.setString(3, status);
            statement.setInt(4, expiryOffset);
            try (ResultSet result = statement.executeQuery()) {
                result.next();
                return result.getInt(1);
            }
        }
    }

    private String status(Connection connection, int id) throws Exception {
        try (PreparedStatement statement = connection.prepareStatement(
                "SELECT status FROM moviereview.user_subscriptions WHERE id = ?")) {
            statement.setInt(1, id);
            try (ResultSet result = statement.executeQuery()) {
                result.next();
                return result.getString(1);
            }
        }
    }
}
