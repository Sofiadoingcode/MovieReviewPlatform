CREATE SCHEMA IF NOT EXISTS moviereview;

SET search_path TO moviereview;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(10) NOT NULL DEFAULT 'USER',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_users_role CHECK (role IN ('USER', 'ADMIN'))
);

CREATE TABLE movies (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    release_year INTEGER,
    description TEXT,
    poster_url VARCHAR(500),
    trailer_url VARCHAR(500),
    duration_minutes INTEGER,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_movies_release_year
        CHECK (release_year >= 1888),
    CONSTRAINT chk_movies_duration
        CHECK (duration_minutes > 0)
);

CREATE TABLE movie_ai_summaries (
    id SERIAL PRIMARY KEY,
    movie_id INTEGER NOT NULL,
    summary TEXT NOT NULL,
    model VARCHAR(100) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_movie_ai_summary_movie UNIQUE (movie_id),
    CONSTRAINT fk_movie_ai_summaries_movie
        FOREIGN KEY (movie_id)
        REFERENCES movies(id)
        ON DELETE CASCADE
);

CREATE TABLE audit_log (
    id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER NOT NULL,
    action VARCHAR(10) NOT NULL,
    old_data JSONB,
    new_data JSONB,
    changed_by INTEGER,
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_audit_log_action
        CHECK (action IN ('INSERT', 'UPDATE', 'DELETE')),
    CONSTRAINT fk_audit_log_changed_by
        FOREIGN KEY (changed_by)
        REFERENCES users(id)
        ON DELETE SET NULL
);

CREATE TABLE actors (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    image_url VARCHAR(500),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE creators (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    image_url VARCHAR(500),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE genres (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE watchlists (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_watchlists_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE,
    CONSTRAINT unique_user_watchlist_name
        UNIQUE (user_id, name)
);

CREATE TABLE movie_watchlists (
    watchlist_id INTEGER NOT NULL,
    movie_id INTEGER NOT NULL,
    added_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (watchlist_id, movie_id),
    CONSTRAINT fk_movie_watchlists_watchlist
        FOREIGN KEY (watchlist_id)
        REFERENCES watchlists(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_movie_watchlists_movie
        FOREIGN KEY (movie_id)
        REFERENCES movies(id)
        ON DELETE CASCADE
);

CREATE TABLE movie_actors (
    movie_id INTEGER NOT NULL,
    actor_id INTEGER NOT NULL,
    PRIMARY KEY (movie_id, actor_id),
    CONSTRAINT fk_movie_actors_movie
        FOREIGN KEY (movie_id)
        REFERENCES movies(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_movie_actors_actor
        FOREIGN KEY (actor_id)
        REFERENCES actors(id)
        ON DELETE CASCADE
);

CREATE TABLE movie_creators (
    movie_id INTEGER NOT NULL,
    creator_id INTEGER NOT NULL,
    PRIMARY KEY (movie_id, creator_id),
    CONSTRAINT fk_movie_creators_movie
        FOREIGN KEY (movie_id)
        REFERENCES movies(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_movie_creators_creator
        FOREIGN KEY (creator_id)
        REFERENCES creators(id)
        ON DELETE CASCADE
);

CREATE TABLE movie_genres (
    movie_id INTEGER NOT NULL,
    genre_id INTEGER NOT NULL,
    PRIMARY KEY (movie_id, genre_id),
    CONSTRAINT fk_movie_genres_movie
        FOREIGN KEY (movie_id)
        REFERENCES movies(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_movie_genres_genre
        FOREIGN KEY (genre_id)
        REFERENCES genres(id)
        ON DELETE CASCADE
);

CREATE TABLE reviews (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    movie_id INTEGER NOT NULL,
    rating INTEGER NOT NULL,
    text TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_reviews_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_reviews_movie
        FOREIGN KEY (movie_id)
        REFERENCES movies(id)
        ON DELETE CASCADE,
    CONSTRAINT unique_user_movie_review
        UNIQUE (user_id, movie_id),
    CONSTRAINT chk_reviews_rating
        CHECK (rating BETWEEN 1 AND 10)
);

CREATE TABLE subscription_plans (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    price DECIMAL(10, 2) NOT NULL,
    duration_days INTEGER NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_subscription_plans_price
        CHECK (price >= 0),
    CONSTRAINT chk_subscription_plans_duration
        CHECK (duration_days > 0)
);

CREATE TABLE user_subscriptions (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    plan_id INTEGER NOT NULL,
    started_at TIMESTAMP NOT NULL,
    expires_at TIMESTAMP NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_user_subscriptions_status
        CHECK (status IN ('ACTIVE', 'EXPIRED', 'CANCELLED')),
    CONSTRAINT chk_user_subscriptions_period
        CHECK (expires_at > started_at),
    CONSTRAINT fk_user_subscriptions_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_user_subscriptions_plan
        FOREIGN KEY (plan_id)
        REFERENCES subscription_plans(id)
        ON DELETE RESTRICT
);

CREATE INDEX idx_movie_watchlists_movie_id
    ON movie_watchlists(movie_id);

CREATE INDEX idx_movie_actors_actor_id
    ON movie_actors(actor_id);

CREATE INDEX idx_movie_creators_creator_id
    ON movie_creators(creator_id);

CREATE INDEX idx_movie_genres_genre_id
    ON movie_genres(genre_id);

CREATE INDEX idx_reviews_movie_id
    ON reviews(movie_id);

CREATE INDEX idx_reviews_user_id
    ON reviews(user_id);

CREATE INDEX idx_watchlists_user_id
    ON watchlists(user_id);

CREATE INDEX idx_user_subscriptions_user_id
    ON user_subscriptions(user_id);

CREATE INDEX idx_user_subscriptions_plan_id
    ON user_subscriptions(plan_id);

CREATE INDEX idx_user_subscriptions_active_expiry
    ON user_subscriptions(expires_at)
    WHERE status = 'ACTIVE';


CREATE INDEX idx_audit_log_table_record
    ON audit_log(table_name, record_id);

CREATE INDEX idx_audit_log_changed_at
    ON audit_log(changed_at);

CREATE FUNCTION audit_trigger()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE
    v_old JSONB;
    v_new JSONB;
    v_changed_by INTEGER;
BEGIN
    IF TG_OP IN ('UPDATE', 'DELETE') THEN
        v_old := to_jsonb(OLD);
    END IF;
    IF TG_OP IN ('INSERT', 'UPDATE') THEN
        v_new := to_jsonb(NEW);
    END IF;

    IF TG_TABLE_NAME = 'users' THEN
        v_old := v_old - 'password_hash';
        v_new := v_new - 'password_hash';
    END IF;

    v_changed_by := NULLIF(current_setting('app.current_user_id', true), '')::INTEGER;

    IF v_changed_by IS NOT NULL
        AND NOT EXISTS (SELECT 1 FROM users WHERE id = v_changed_by) THEN
        v_changed_by := NULL;
    END IF;

    INSERT INTO audit_log (table_name, record_id, action, old_data, new_data, changed_by)
    VALUES (
        TG_TABLE_NAME,
        (COALESCE(v_new, v_old)->>'id')::INTEGER,
        TG_OP,
        v_old,
        v_new,
        v_changed_by
    );

    RETURN NULL;
END;
$$;

CREATE TRIGGER trg_audit_users
    AFTER INSERT OR UPDATE OR DELETE ON users
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();

CREATE TRIGGER trg_audit_movies
    AFTER INSERT OR UPDATE OR DELETE ON movies
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();

CREATE TRIGGER trg_audit_movie_ai_summaries
    AFTER INSERT OR UPDATE OR DELETE ON movie_ai_summaries
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();

CREATE TRIGGER trg_audit_actors
    AFTER INSERT OR UPDATE OR DELETE ON actors
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();

CREATE TRIGGER trg_audit_creators
    AFTER INSERT OR UPDATE OR DELETE ON creators
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();

CREATE TRIGGER trg_audit_genres
    AFTER INSERT OR UPDATE OR DELETE ON genres
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();

CREATE TRIGGER trg_audit_reviews
    AFTER INSERT OR UPDATE OR DELETE ON reviews
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();

CREATE TRIGGER trg_audit_watchlists
    AFTER INSERT OR UPDATE OR DELETE ON watchlists
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();

CREATE TRIGGER trg_audit_subscription_plans
    AFTER INSERT OR UPDATE OR DELETE ON subscription_plans
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();

CREATE TRIGGER trg_audit_user_subscriptions
    AFTER INSERT OR UPDATE OR DELETE ON user_subscriptions
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();
-- Database roles (least privilege). Tables are owned by the superuser (postgres),
-- so these roles cannot drop or alter them.

-- moviereview_app: used by the Spring Boot API; read/write data, no DDL
CREATE ROLE moviereview_app LOGIN PASSWORD 'app_password';
GRANT USAGE ON SCHEMA moviereview TO moviereview_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA moviereview TO moviereview_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA moviereview TO moviereview_app;
ALTER DEFAULT PRIVILEGES IN SCHEMA moviereview
    GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO moviereview_app;
ALTER DEFAULT PRIVILEGES IN SCHEMA moviereview
    GRANT USAGE, SELECT ON SEQUENCES TO moviereview_app;

-- moviereview_readonly: used by the Mongo/Neo4j migrations; read-only
CREATE ROLE moviereview_readonly LOGIN PASSWORD 'readonly_password';
GRANT USAGE ON SCHEMA moviereview TO moviereview_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA moviereview TO moviereview_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA moviereview
    GRANT SELECT ON TABLES TO moviereview_readonly;

-- Scheduled event: expire ACTIVE subscriptions nightly at 02:00
CREATE EXTENSION IF NOT EXISTS pg_cron;
