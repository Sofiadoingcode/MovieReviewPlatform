CREATE OR REPLACE FUNCTION moviereview.calculateRatingOnMovie(
    movieid INTEGER
)
RETURNS NUMERIC
LANGUAGE sql
STABLE
AS $$
    SELECT AVG(rating)
    FROM moviereview.reviews
    WHERE movie_id = movieid;
$$;

