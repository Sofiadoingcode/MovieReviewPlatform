SET search_path TO moviereview;

CREATE TABLE IF NOT EXISTS movie_ai_summaries (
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

CREATE TRIGGER IF NOT EXISTS trg_audit_movie_ai_summaries
    AFTER INSERT OR UPDATE OR DELETE ON movie_ai_summaries
    FOR EACH ROW EXECUTE FUNCTION audit_trigger();

GRANT SELECT, INSERT, UPDATE, DELETE ON moviereview.movie_ai_summaries TO moviereview_app;
GRANT SELECT ON moviereview.movie_ai_summaries TO moviereview_readonly;
