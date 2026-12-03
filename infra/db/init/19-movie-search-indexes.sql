SET search_path TO moviereview, public;

CREATE EXTENSION IF NOT EXISTS pg_trgm;

CREATE INDEX IF NOT EXISTS idx_movies_title_trgm
    ON moviereview.movies USING gin (lower(title) gin_trgm_ops);

CREATE INDEX IF NOT EXISTS idx_movies_description_trgm
    ON moviereview.movies USING gin (lower(description) gin_trgm_ops);

CREATE INDEX IF NOT EXISTS idx_reviews_movie_created_id
    ON moviereview.reviews (movie_id, created_at DESC, id DESC);

DROP INDEX IF EXISTS moviereview.idx_reviews_movie_id;
