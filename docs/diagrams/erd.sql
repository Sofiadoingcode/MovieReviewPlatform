Table users {
  id integer [pk, increment]
  username varchar [not null, unique]
  password_hash varchar [not null]
  created_at timestamp [not null]
  updated_at timestamp [not null]
}

Table movies {
  id integer [pk, increment]
  title varchar [not null]
  release_year integer
  description text
  poster_url varchar
  trailer_url varchar
  duration_minutes integer
  created_at timestamp [not null]
  updated_at timestamp [not null]
}

Table actors {
  id integer [pk, increment]
  name varchar [not null]
  image_url varchar
  created_at timestamp [not null]
  updated_at timestamp [not null]
}

Table creators {
  id integer [pk, increment]
  name varchar [not null]
  image_url varchar
  created_at timestamp [not null]
  updated_at timestamp [not null]
}

Table genres {
  id integer [pk, increment]
  name varchar [not null, unique]
}

Table movie_watchlists {
  watchlist_id integer [not null]
  movie_id integer [not null]
  added_at timestamp [not null]

  indexes {
    (watchlist_id, movie_id) [pk]
  }
}

Table movie_actors {
  movie_id integer [not null]
  actor_id integer [not null]

  indexes {
    (movie_id, actor_id) [pk]
  }
}

Table movie_creators {
  movie_id integer [not null]
  creator_id integer [not null]

  indexes {
    (movie_id, creator_id) [pk]
  }
}

Table movie_genres {
  movie_id integer [not null]
  genre_id integer [not null]

  indexes {
    (movie_id, genre_id) [pk]
  }
}

Table reviews {
  id integer [pk, increment]
  user_id integer [not null]
  movie_id integer [not null]
  rating integer [not null]
  text text
  created_at timestamp [not null]
  updated_at timestamp [not null]

  indexes {
    (user_id, movie_id) [unique]
  }
}


Table watchlists {
  id integer [pk, increment]
  user_id integer [not null]
  name varchar [not null]
  created_at timestamp [not null]
  updated_at timestamp [not null]
}

Table subscription_plans {
  id integer [pk, increment]
  name varchar [not null, unique]
  price decimal [not null]
  duration_days integer [not null]
  created_at timestamp [not null]
  updated_at timestamp [not null]
}

Table user_subscriptions {
  id integer [pk, increment]
  user_id integer [not null]
  plan_id integer [not null]
  started_at timestamp [not null]
  expires_at timestamp [not null]
  created_at timestamp [not null]
}

Table audit_log {
  id bigint [pk, increment]
  table_name varchar [not null]
  record_id integer [not null]
  action varchar [not null, note: 'INSERT, UPDATE or DELETE']
  old_data jsonb
  new_data jsonb
  changed_by integer
  changed_at timestamp [not null]

  indexes {
    (table_name, record_id)
    changed_at
  }
}




Ref: movie_actors.movie_id > movies.id
Ref: movie_actors.actor_id > actors.id


Ref: movie_creators.movie_id > movies.id
Ref: movie_creators.creator_id > creators.id

Ref: movie_genres.movie_id > movies.id
Ref: movie_genres.genre_id > genres.id

Ref: reviews.user_id > users.id
Ref: reviews.movie_id > movies.id

Ref: watchlists.user_id > users.id
Ref: movie_watchlists.watchlist_id > watchlists.id
Ref: movie_watchlists.movie_id > movies.id
Ref: user_subscriptions.user_id > users.id
Ref: user_subscriptions.plan_id > subscription_plans.id
Ref: audit_log.changed_by > users.id
