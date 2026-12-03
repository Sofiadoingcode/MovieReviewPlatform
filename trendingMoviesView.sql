CREATE OR REPLACE VIEW moviereview.trendingmoviesview AS

SELECT m.id,
       m.title,
       count(*) AS appearances
FROM moviereview.movie_watchlists mw
         JOIN moviereview.movies m ON m.id = mw.movie_id
WHERE mw.added_at >= (CURRENT_TIMESTAMP - '1 day'::interval)
GROUP BY m.id, m.title
ORDER BY (count(*)) DESC;

GRANT SELECT ON moviereview.trendingmoviesview TO moviereview_app, moviereview_readonly;