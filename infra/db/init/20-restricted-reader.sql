CREATE ROLE moviereview_restricted LOGIN PASSWORD 'restricted_password';

GRANT USAGE ON SCHEMA moviereview TO moviereview_restricted;

GRANT SELECT ON moviereview.movies, moviereview.actors, moviereview.creators, moviereview.genres,
    moviereview.movie_actors, moviereview.movie_creators, moviereview.movie_genres,
    moviereview.reviews, moviereview.subscription_plans, moviereview.movie_ai_summaries
    TO moviereview_restricted;

GRANT SELECT (id, username, role, created_at, updated_at) ON moviereview.users TO moviereview_restricted;
