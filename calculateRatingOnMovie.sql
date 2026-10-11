SET search_path TO moviereview;
DROP FUNCTION IF EXISTS calculateRatingOnMovie;

CREATE FUNCTION calculateRatingOnMovie(
    movieid INTEGER
)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
DECLARE
    review_rating NUMERIC;
    rating_total NUMERIC := 0;
    amount_of_reviews INTEGER := 0;
    rating_final NUMERIC := 0;
BEGIN
    FOR review_rating IN
        SELECT rating
        FROM moviereview.reviews
        WHERE movie_id = movieid
    LOOP
        rating_total := rating_total + review_rating;
        amount_of_reviews := amount_of_reviews + 1;
    END LOOP;

    rating_final := rating_total / amount_of_reviews;
    RETURN rating_final;
END;
$$


