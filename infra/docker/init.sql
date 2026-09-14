CREATE DATABASE IF NOT EXISTS moviereview

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
);

-- Movies
CREATE TABLE movies (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    release_year INTEGER,
    description TEXT
);

-- Actors
CREATE TABLE actors (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    image VARCHAR(500)
);

-- Creators (directors, writers, etc.)
CREATE TABLE creators (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    image VARCHAR(500)
);

-- Subscriptions
CREATE TYPE subscription_type AS ENUM (
    'free',
    'basic',
    'premium'
);

CREATE TABLE subscriptions (
    id SERIAL PRIMARY KEY,
    type subscription_type NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    duration VARCHAR(50),
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

-- Watchlist
CREATE TABLE watchlist (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    movie_id INTEGER NOT NULL,
    name VARCHAR(255),
    image VARCHAR(500),
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    CONSTRAINT fk_watchlist_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_watchlist_movie
        FOREIGN KEY (movie_id)
        REFERENCES movies(id)
        ON DELETE CASCADE,

    CONSTRAINT unique_user_movie
        UNIQUE (user_id, movie_id)
);

-- Reviews
CREATE TABLE reviews (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    movie_id INTEGER NOT NULL,
    rating INTEGER NOT NULL,
    text TEXT,

    CONSTRAINT fk_review_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_review_movie
        FOREIGN KEY (movie_id)
        REFERENCES movies(id)
        ON DELETE CASCADE,

    CONSTRAINT rating_range
        CHECK (rating >= 1 AND rating <= 10),

    CONSTRAINT unique_user_movie_review
        UNIQUE (user_id, movie_id)
);

-- Movie <-> Actor (many-to-many)
CREATE TABLE movie_actors (
    movie_id INTEGER NOT NULL,
    actor_id INTEGER NOT NULL,

    PRIMARY KEY (movie_id, actor_id),

    FOREIGN KEY (movie_id)
        REFERENCES movies(id)
        ON DELETE CASCADE,

    FOREIGN KEY (actor_id)
        REFERENCES actors(id)
        ON DELETE CASCADE
);

-- Movie <-> Creator (many-to-many)
CREATE TABLE movie_creators (
    movie_id INTEGER NOT NULL,
    creator_id INTEGER NOT NULL,

    PRIMARY KEY (movie_id, creator_id),

    FOREIGN KEY (movie_id)
        REFERENCES movies(id)
        ON DELETE CASCADE,

    FOREIGN KEY (creator_id)
        REFERENCES creators(id)
        ON DELETE CASCADE
);