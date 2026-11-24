SET search_path TO moviereview;

INSERT INTO users (username, password_hash, role)
VALUES
    ('admin', '$2a$12$fVFRXcc/RTXZ1u.AmZ/59e2YEb.rhiD7hz81vv4DMEJiMViR5OfFq', 'ADMIN'),
    ('user', '$2a$12$oYtqR3XZajHKgNX6kT/ntuJd52wmQPxYSyFnLENJ9d4SIEm9Kqgri', 'USER'),
    ('alex', '$2b$12$examplehash3', 'USER');

INSERT INTO movies (
    title,
    release_year,
    description,
    poster_url,
    trailer_url,
    duration_minutes
)
VALUES
    (
        'Inception',
        2010,
        'A thief who steals corporate secrets through dream-sharing technology is given the task of planting an idea.',
        'https://example.com/posters/inception.jpg',
        'https://example.com/trailers/inception.mp4',
        148
    ),
    (
        'The Dark Knight',
        2008,
        'Batman faces a criminal mastermind known as the Joker.',
        'https://example.com/posters/dark-knight.jpg',
        'https://example.com/trailers/dark-knight.mp4',
        152
    ),
    (
        'Interstellar',
        2014,
        'A team of explorers travels through a wormhole in space in search of a new home for humanity.',
        'https://example.com/posters/interstellar.jpg',
        'https://example.com/trailers/interstellar.mp4',
        169
    ),
    (
        'The Matrix',
        1999,
        'A hacker discovers that reality is a simulated world.',
        'https://example.com/posters/matrix.jpg',
        'https://example.com/trailers/matrix.mp4',
        136
    ),
    (
        'Pulp Fiction',
        1994,
        'Several interconnected stories unfold around criminals and a mysterious briefcase.',
        'https://example.com/posters/pulp-fiction.jpg',
        'https://example.com/trailers/pulp-fiction.mp4',
        154
    );

INSERT INTO actors (name, image_url)
VALUES
    ('Leonardo DiCaprio', 'https://example.com/actors/leonardo-dicaprio.jpg'),
    ('Joseph Gordon-Levitt', 'https://example.com/actors/joseph-gordon-levitt.jpg'),
    ('Christian Bale', 'https://example.com/actors/christian-bale.jpg'),
    ('Heath Ledger', 'https://example.com/actors/heath-ledger.jpg'),
    ('Matthew McConaughey', 'https://example.com/actors/matthew-mcconaughey.jpg'),
    ('Keanu Reeves', 'https://example.com/actors/keanu-reeves.jpg'),
    ('Laurence Fishburne', 'https://example.com/actors/laurence-fishburne.jpg'),
    ('John Travolta', 'https://example.com/actors/john-travolta.jpg'),
    ('Samuel L. Jackson', 'https://example.com/actors/samuel-l-jackson.jpg');

INSERT INTO creators (name, image_url)
VALUES
    ('Christopher Nolan', 'https://example.com/creators/christopher-nolan.jpg'),
    ('Lana Wachowski', 'https://example.com/creators/lana-wachowski.jpg'),
    ('Lilly Wachowski', 'https://example.com/creators/lilly-wachowski.jpg'),
    ('Quentin Tarantino', 'https://example.com/creators/quentin-tarantino.jpg');

INSERT INTO genres (name)
VALUES
    ('Action'),
    ('Adventure'),
    ('Drama'),
    ('Science Fiction'),
    ('Thriller'),
    ('Crime');

INSERT INTO movie_actors (movie_id, actor_id)
VALUES
    (1, 1),
    (1, 2),
    (2, 3),
    (2, 4),
    (3, 5),
    (4, 6),
    (4, 7),
    (5, 8),
    (5, 9);

INSERT INTO movie_creators (movie_id, creator_id)
VALUES
    (1, 1),
    (2, 1),
    (3, 1),
    (4, 2),
    (4, 3),
    (5, 4);

INSERT INTO movie_genres (movie_id, genre_id)
VALUES
    (1, 1),
    (1, 4),
    (1, 5),
    (2, 1),
    (2, 3),
    (2, 5),
    (2, 6),
    (3, 2),
    (3, 3),
    (3, 4),
    (4, 1),
    (4, 4),
    (4, 5),
    (5, 3),
    (5, 5),
    (5, 6);

INSERT INTO reviews (user_id, movie_id, rating, text)
VALUES
    (1, 1, 9, 'Amazing visuals and a fantastic story.'),
    (1, 2, 10, 'Excellent movie with an incredible performance by Heath Ledger.'),
    (1, 3, 9, 'Great combination of science fiction and emotional storytelling.'),
    (1, 4, 9, 'A classic that still holds up.'),
    (1, 5, 8, 'Great characters and memorable dialogue.'),
    (2, 1, 8, 'Very creative and visually impressive.'),
    (2, 3, 10, 'One of my favorite science fiction movies.'),
    (3, 2, 9, 'Great action and performances.');

INSERT INTO watchlists (user_id, name)
VALUES
    (1, 'Watch Soon'),
    (1, 'Favorites'),
    (1, 'Weekend Movies'),
    (2, 'My Favorites'),
    (2, 'To Watch'),
    (3, 'Movies for Later');

INSERT INTO movie_watchlists (watchlist_id, movie_id, added_at)
VALUES
    (1, 3, CURRENT_TIMESTAMP),
    (1, 4, CURRENT_TIMESTAMP),
    (1, 5, CURRENT_TIMESTAMP),
    (2, 1, CURRENT_TIMESTAMP),
    (2, 2, CURRENT_TIMESTAMP),
    (2, 3, CURRENT_TIMESTAMP),
    (3, 2, CURRENT_TIMESTAMP),
    (3, 5, CURRENT_TIMESTAMP),
    (4, 1, CURRENT_TIMESTAMP),
    (4, 2, CURRENT_TIMESTAMP),
    (5, 3, CURRENT_TIMESTAMP),
    (5, 4, CURRENT_TIMESTAMP),
    (6, 1, CURRENT_TIMESTAMP),
    (6, 4, CURRENT_TIMESTAMP);

INSERT INTO subscription_plans (
    name,
    price,
    duration_days
)
VALUES
    ('Free', 0.00, 30),
    ('Monthly', 9.99, 30),
    ('Yearly', 99.99, 365);

INSERT INTO user_subscriptions (
    user_id,
    plan_id,
    started_at,
    expires_at,
    status
)
VALUES
    (
        1,
        2,
        CURRENT_TIMESTAMP,
        CURRENT_TIMESTAMP + INTERVAL '30 days',
     'ACTIVE'
    ),
    (
        2,
        3,
        CURRENT_TIMESTAMP,
        CURRENT_TIMESTAMP + INTERVAL '365 days',
        'EXPIRED'
    ),
    (
        3,
        1,
        CURRENT_TIMESTAMP,
        CURRENT_TIMESTAMP + INTERVAL '30 days',
     'CANCELLED'
    );
