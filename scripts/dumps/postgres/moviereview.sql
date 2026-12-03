--
-- PostgreSQL database dump
--

\restrict yFkb787pvrYcKvNu2DCOt40ufGmC60CmtSwWyeTjFg2ihvl6KLkeRP89M1WRGHE

-- Dumped from database version 18.7 (Debian 18.7-1.pgdg13+5)
-- Dumped by pg_dump version 18.7 (Debian 18.7-1.pgdg13+5)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

ALTER TABLE IF EXISTS ONLY moviereview.watchlists DROP CONSTRAINT IF EXISTS fk_watchlists_user;
ALTER TABLE IF EXISTS ONLY moviereview.user_subscriptions DROP CONSTRAINT IF EXISTS fk_user_subscriptions_user;
ALTER TABLE IF EXISTS ONLY moviereview.user_subscriptions DROP CONSTRAINT IF EXISTS fk_user_subscriptions_plan;
ALTER TABLE IF EXISTS ONLY moviereview.reviews DROP CONSTRAINT IF EXISTS fk_reviews_user;
ALTER TABLE IF EXISTS ONLY moviereview.reviews DROP CONSTRAINT IF EXISTS fk_reviews_movie;
ALTER TABLE IF EXISTS ONLY moviereview.movie_watchlists DROP CONSTRAINT IF EXISTS fk_movie_watchlists_watchlist;
ALTER TABLE IF EXISTS ONLY moviereview.movie_watchlists DROP CONSTRAINT IF EXISTS fk_movie_watchlists_movie;
ALTER TABLE IF EXISTS ONLY moviereview.movie_genres DROP CONSTRAINT IF EXISTS fk_movie_genres_movie;
ALTER TABLE IF EXISTS ONLY moviereview.movie_genres DROP CONSTRAINT IF EXISTS fk_movie_genres_genre;
ALTER TABLE IF EXISTS ONLY moviereview.movie_creators DROP CONSTRAINT IF EXISTS fk_movie_creators_movie;
ALTER TABLE IF EXISTS ONLY moviereview.movie_creators DROP CONSTRAINT IF EXISTS fk_movie_creators_creator;
ALTER TABLE IF EXISTS ONLY moviereview.movie_ai_summaries DROP CONSTRAINT IF EXISTS fk_movie_ai_summaries_movie;
ALTER TABLE IF EXISTS ONLY moviereview.movie_actors DROP CONSTRAINT IF EXISTS fk_movie_actors_movie;
ALTER TABLE IF EXISTS ONLY moviereview.movie_actors DROP CONSTRAINT IF EXISTS fk_movie_actors_actor;
ALTER TABLE IF EXISTS ONLY moviereview.audit_log DROP CONSTRAINT IF EXISTS fk_audit_log_changed_by;
DROP TRIGGER IF EXISTS trg_audit_watchlists ON moviereview.watchlists;
DROP TRIGGER IF EXISTS trg_audit_users ON moviereview.users;
DROP TRIGGER IF EXISTS trg_audit_user_subscriptions ON moviereview.user_subscriptions;
DROP TRIGGER IF EXISTS trg_audit_subscription_plans ON moviereview.subscription_plans;
DROP TRIGGER IF EXISTS trg_audit_reviews ON moviereview.reviews;
DROP TRIGGER IF EXISTS trg_audit_movies ON moviereview.movies;
DROP TRIGGER IF EXISTS trg_audit_movie_ai_summaries ON moviereview.movie_ai_summaries;
DROP TRIGGER IF EXISTS trg_audit_genres ON moviereview.genres;
DROP TRIGGER IF EXISTS trg_audit_creators ON moviereview.creators;
DROP TRIGGER IF EXISTS trg_audit_actors ON moviereview.actors;
DROP INDEX IF EXISTS moviereview.idx_watchlists_user_id;
DROP INDEX IF EXISTS moviereview.idx_user_subscriptions_user_id;
DROP INDEX IF EXISTS moviereview.idx_user_subscriptions_plan_id;
DROP INDEX IF EXISTS moviereview.idx_user_subscriptions_active_expiry;
DROP INDEX IF EXISTS moviereview.idx_reviews_user_id;
DROP INDEX IF EXISTS moviereview.idx_reviews_movie_created_id;
DROP INDEX IF EXISTS moviereview.idx_movies_title_trgm;
DROP INDEX IF EXISTS moviereview.idx_movies_description_trgm;
DROP INDEX IF EXISTS moviereview.idx_movie_watchlists_movie_id;
DROP INDEX IF EXISTS moviereview.idx_movie_genres_genre_id;
DROP INDEX IF EXISTS moviereview.idx_movie_creators_creator_id;
DROP INDEX IF EXISTS moviereview.idx_movie_actors_actor_id;
DROP INDEX IF EXISTS moviereview.idx_audit_log_table_record;
DROP INDEX IF EXISTS moviereview.idx_audit_log_changed_at;
ALTER TABLE IF EXISTS ONLY moviereview.watchlists DROP CONSTRAINT IF EXISTS watchlists_pkey;
ALTER TABLE IF EXISTS ONLY moviereview.users DROP CONSTRAINT IF EXISTS users_username_key;
ALTER TABLE IF EXISTS ONLY moviereview.users DROP CONSTRAINT IF EXISTS users_pkey;
ALTER TABLE IF EXISTS ONLY moviereview.user_subscriptions DROP CONSTRAINT IF EXISTS user_subscriptions_pkey;
ALTER TABLE IF EXISTS ONLY moviereview.watchlists DROP CONSTRAINT IF EXISTS unique_user_watchlist_name;
ALTER TABLE IF EXISTS ONLY moviereview.reviews DROP CONSTRAINT IF EXISTS unique_user_movie_review;
ALTER TABLE IF EXISTS ONLY moviereview.movie_ai_summaries DROP CONSTRAINT IF EXISTS unique_movie_ai_summary_movie;
ALTER TABLE IF EXISTS ONLY moviereview.subscription_plans DROP CONSTRAINT IF EXISTS subscription_plans_pkey;
ALTER TABLE IF EXISTS ONLY moviereview.subscription_plans DROP CONSTRAINT IF EXISTS subscription_plans_name_key;
ALTER TABLE IF EXISTS ONLY moviereview.reviews DROP CONSTRAINT IF EXISTS reviews_pkey;
ALTER TABLE IF EXISTS ONLY moviereview.movies DROP CONSTRAINT IF EXISTS movies_pkey;
ALTER TABLE IF EXISTS ONLY moviereview.movie_watchlists DROP CONSTRAINT IF EXISTS movie_watchlists_pkey;
ALTER TABLE IF EXISTS ONLY moviereview.movie_genres DROP CONSTRAINT IF EXISTS movie_genres_pkey;
ALTER TABLE IF EXISTS ONLY moviereview.movie_creators DROP CONSTRAINT IF EXISTS movie_creators_pkey;
ALTER TABLE IF EXISTS ONLY moviereview.movie_ai_summaries DROP CONSTRAINT IF EXISTS movie_ai_summaries_pkey;
ALTER TABLE IF EXISTS ONLY moviereview.movie_actors DROP CONSTRAINT IF EXISTS movie_actors_pkey;
ALTER TABLE IF EXISTS ONLY moviereview.genres DROP CONSTRAINT IF EXISTS genres_pkey;
ALTER TABLE IF EXISTS ONLY moviereview.genres DROP CONSTRAINT IF EXISTS genres_name_key;
ALTER TABLE IF EXISTS ONLY moviereview.creators DROP CONSTRAINT IF EXISTS creators_pkey;
ALTER TABLE IF EXISTS ONLY moviereview.audit_log DROP CONSTRAINT IF EXISTS audit_log_pkey;
ALTER TABLE IF EXISTS ONLY moviereview.actors DROP CONSTRAINT IF EXISTS actors_pkey;
ALTER TABLE IF EXISTS moviereview.watchlists ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS moviereview.users ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS moviereview.user_subscriptions ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS moviereview.subscription_plans ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS moviereview.reviews ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS moviereview.movies ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS moviereview.movie_ai_summaries ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS moviereview.genres ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS moviereview.creators ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS moviereview.audit_log ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS moviereview.actors ALTER COLUMN id DROP DEFAULT;
DROP SEQUENCE IF EXISTS moviereview.watchlists_id_seq;
DROP TABLE IF EXISTS moviereview.watchlists;
DROP SEQUENCE IF EXISTS moviereview.users_id_seq;
DROP TABLE IF EXISTS moviereview.users;
DROP SEQUENCE IF EXISTS moviereview.user_subscriptions_id_seq;
DROP TABLE IF EXISTS moviereview.user_subscriptions;
DROP VIEW IF EXISTS moviereview.trendingmoviesview;
DROP SEQUENCE IF EXISTS moviereview.subscription_plans_id_seq;
DROP TABLE IF EXISTS moviereview.subscription_plans;
DROP SEQUENCE IF EXISTS moviereview.reviews_id_seq;
DROP TABLE IF EXISTS moviereview.reviews;
DROP SEQUENCE IF EXISTS moviereview.movies_id_seq;
DROP TABLE IF EXISTS moviereview.movies;
DROP TABLE IF EXISTS moviereview.movie_watchlists;
DROP TABLE IF EXISTS moviereview.movie_genres;
DROP TABLE IF EXISTS moviereview.movie_creators;
DROP SEQUENCE IF EXISTS moviereview.movie_ai_summaries_id_seq;
DROP TABLE IF EXISTS moviereview.movie_ai_summaries;
DROP TABLE IF EXISTS moviereview.movie_actors;
DROP SEQUENCE IF EXISTS moviereview.genres_id_seq;
DROP TABLE IF EXISTS moviereview.genres;
DROP SEQUENCE IF EXISTS moviereview.creators_id_seq;
DROP TABLE IF EXISTS moviereview.creators;
DROP SEQUENCE IF EXISTS moviereview.audit_log_id_seq;
DROP TABLE IF EXISTS moviereview.audit_log;
DROP SEQUENCE IF EXISTS moviereview.actors_id_seq;
DROP TABLE IF EXISTS moviereview.actors;
DROP PROCEDURE IF EXISTS moviereview.expire_subscriptions();
DROP FUNCTION IF EXISTS moviereview.calculateratingonmovie(movieid integer);
DROP FUNCTION IF EXISTS moviereview.audit_trigger();
DROP EXTENSION IF EXISTS pg_trgm;
DROP SCHEMA IF EXISTS moviereview;
DROP EXTENSION IF EXISTS pg_cron;
--
-- Name: pg_cron; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_cron WITH SCHEMA pg_catalog;


--
-- Name: EXTENSION pg_cron; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION pg_cron IS 'Job scheduler for PostgreSQL';


--
-- Name: moviereview; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA moviereview;


--
-- Name: pg_trgm; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_trgm WITH SCHEMA moviereview;


--
-- Name: EXTENSION pg_trgm; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION pg_trgm IS 'text similarity measurement and index searching based on trigrams';


--
-- Name: audit_trigger(); Type: FUNCTION; Schema: moviereview; Owner: -
--

CREATE FUNCTION moviereview.audit_trigger() RETURNS trigger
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


--
-- Name: calculateratingonmovie(integer); Type: FUNCTION; Schema: moviereview; Owner: -
--

CREATE FUNCTION moviereview.calculateratingonmovie(movieid integer) RETURNS numeric
    LANGUAGE sql STABLE
    AS $$
    SELECT AVG(rating)
    FROM moviereview.reviews
    WHERE movie_id = movieid;
$$;


--
-- Name: expire_subscriptions(); Type: PROCEDURE; Schema: moviereview; Owner: -
--

CREATE PROCEDURE moviereview.expire_subscriptions()
    LANGUAGE plpgsql
    SET search_path TO 'moviereview', 'pg_temp'
    AS $$
BEGIN
    UPDATE moviereview.user_subscriptions
    SET status = 'EXPIRED'
    WHERE status = 'ACTIVE' AND expires_at <= CURRENT_TIMESTAMP;
END;
$$;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: actors; Type: TABLE; Schema: moviereview; Owner: -
--

CREATE TABLE moviereview.actors (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    image_url character varying(500),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: actors_id_seq; Type: SEQUENCE; Schema: moviereview; Owner: -
--

CREATE SEQUENCE moviereview.actors_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: actors_id_seq; Type: SEQUENCE OWNED BY; Schema: moviereview; Owner: -
--

ALTER SEQUENCE moviereview.actors_id_seq OWNED BY moviereview.actors.id;


--
-- Name: audit_log; Type: TABLE; Schema: moviereview; Owner: -
--

CREATE TABLE moviereview.audit_log (
    id bigint NOT NULL,
    table_name character varying(100) NOT NULL,
    record_id integer NOT NULL,
    action character varying(10) NOT NULL,
    old_data jsonb,
    new_data jsonb,
    changed_by integer,
    changed_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_audit_log_action CHECK (((action)::text = ANY ((ARRAY['INSERT'::character varying, 'UPDATE'::character varying, 'DELETE'::character varying])::text[])))
);


--
-- Name: audit_log_id_seq; Type: SEQUENCE; Schema: moviereview; Owner: -
--

CREATE SEQUENCE moviereview.audit_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: audit_log_id_seq; Type: SEQUENCE OWNED BY; Schema: moviereview; Owner: -
--

ALTER SEQUENCE moviereview.audit_log_id_seq OWNED BY moviereview.audit_log.id;


--
-- Name: creators; Type: TABLE; Schema: moviereview; Owner: -
--

CREATE TABLE moviereview.creators (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    image_url character varying(500),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: creators_id_seq; Type: SEQUENCE; Schema: moviereview; Owner: -
--

CREATE SEQUENCE moviereview.creators_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: creators_id_seq; Type: SEQUENCE OWNED BY; Schema: moviereview; Owner: -
--

ALTER SEQUENCE moviereview.creators_id_seq OWNED BY moviereview.creators.id;


--
-- Name: genres; Type: TABLE; Schema: moviereview; Owner: -
--

CREATE TABLE moviereview.genres (
    id integer NOT NULL,
    name character varying(100) NOT NULL
);


--
-- Name: genres_id_seq; Type: SEQUENCE; Schema: moviereview; Owner: -
--

CREATE SEQUENCE moviereview.genres_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: genres_id_seq; Type: SEQUENCE OWNED BY; Schema: moviereview; Owner: -
--

ALTER SEQUENCE moviereview.genres_id_seq OWNED BY moviereview.genres.id;


--
-- Name: movie_actors; Type: TABLE; Schema: moviereview; Owner: -
--

CREATE TABLE moviereview.movie_actors (
    movie_id integer NOT NULL,
    actor_id integer NOT NULL
);


--
-- Name: movie_ai_summaries; Type: TABLE; Schema: moviereview; Owner: -
--

CREATE TABLE moviereview.movie_ai_summaries (
    id integer NOT NULL,
    movie_id integer NOT NULL,
    summary text NOT NULL,
    model character varying(100) NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: movie_ai_summaries_id_seq; Type: SEQUENCE; Schema: moviereview; Owner: -
--

CREATE SEQUENCE moviereview.movie_ai_summaries_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: movie_ai_summaries_id_seq; Type: SEQUENCE OWNED BY; Schema: moviereview; Owner: -
--

ALTER SEQUENCE moviereview.movie_ai_summaries_id_seq OWNED BY moviereview.movie_ai_summaries.id;


--
-- Name: movie_creators; Type: TABLE; Schema: moviereview; Owner: -
--

CREATE TABLE moviereview.movie_creators (
    movie_id integer NOT NULL,
    creator_id integer NOT NULL
);


--
-- Name: movie_genres; Type: TABLE; Schema: moviereview; Owner: -
--

CREATE TABLE moviereview.movie_genres (
    movie_id integer NOT NULL,
    genre_id integer NOT NULL
);


--
-- Name: movie_watchlists; Type: TABLE; Schema: moviereview; Owner: -
--

CREATE TABLE moviereview.movie_watchlists (
    watchlist_id integer NOT NULL,
    movie_id integer NOT NULL,
    added_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: movies; Type: TABLE; Schema: moviereview; Owner: -
--

CREATE TABLE moviereview.movies (
    id integer NOT NULL,
    title character varying(255) NOT NULL,
    release_year integer,
    description text,
    poster_url character varying(500),
    trailer_url character varying(500),
    duration_minutes integer,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_movies_duration CHECK ((duration_minutes > 0)),
    CONSTRAINT chk_movies_release_year CHECK ((release_year >= 1888))
);


--
-- Name: movies_id_seq; Type: SEQUENCE; Schema: moviereview; Owner: -
--

CREATE SEQUENCE moviereview.movies_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: movies_id_seq; Type: SEQUENCE OWNED BY; Schema: moviereview; Owner: -
--

ALTER SEQUENCE moviereview.movies_id_seq OWNED BY moviereview.movies.id;


--
-- Name: reviews; Type: TABLE; Schema: moviereview; Owner: -
--

CREATE TABLE moviereview.reviews (
    id integer NOT NULL,
    user_id integer NOT NULL,
    movie_id integer NOT NULL,
    rating integer NOT NULL,
    text text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_reviews_rating CHECK (((rating >= 1) AND (rating <= 10)))
);


--
-- Name: reviews_id_seq; Type: SEQUENCE; Schema: moviereview; Owner: -
--

CREATE SEQUENCE moviereview.reviews_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: reviews_id_seq; Type: SEQUENCE OWNED BY; Schema: moviereview; Owner: -
--

ALTER SEQUENCE moviereview.reviews_id_seq OWNED BY moviereview.reviews.id;


--
-- Name: subscription_plans; Type: TABLE; Schema: moviereview; Owner: -
--

CREATE TABLE moviereview.subscription_plans (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    price numeric(10,2) NOT NULL,
    duration_days integer NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_subscription_plans_duration CHECK ((duration_days > 0)),
    CONSTRAINT chk_subscription_plans_price CHECK ((price >= (0)::numeric))
);


--
-- Name: subscription_plans_id_seq; Type: SEQUENCE; Schema: moviereview; Owner: -
--

CREATE SEQUENCE moviereview.subscription_plans_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: subscription_plans_id_seq; Type: SEQUENCE OWNED BY; Schema: moviereview; Owner: -
--

ALTER SEQUENCE moviereview.subscription_plans_id_seq OWNED BY moviereview.subscription_plans.id;


--
-- Name: trendingmoviesview; Type: VIEW; Schema: moviereview; Owner: -
--

CREATE VIEW moviereview.trendingmoviesview AS
 SELECT m.id,
    m.title,
    count(*) AS appearances
   FROM (moviereview.movie_watchlists mw
     JOIN moviereview.movies m ON ((m.id = mw.movie_id)))
  WHERE (mw.added_at >= (CURRENT_TIMESTAMP - '1 day'::interval))
  GROUP BY m.id, m.title
  ORDER BY (count(*)) DESC;


--
-- Name: user_subscriptions; Type: TABLE; Schema: moviereview; Owner: -
--

CREATE TABLE moviereview.user_subscriptions (
    id integer NOT NULL,
    user_id integer NOT NULL,
    plan_id integer NOT NULL,
    started_at timestamp without time zone NOT NULL,
    expires_at timestamp without time zone NOT NULL,
    status character varying(20) DEFAULT 'ACTIVE'::character varying NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_user_subscriptions_period CHECK ((expires_at > started_at)),
    CONSTRAINT chk_user_subscriptions_status CHECK (((status)::text = ANY ((ARRAY['ACTIVE'::character varying, 'EXPIRED'::character varying, 'CANCELLED'::character varying])::text[])))
);


--
-- Name: user_subscriptions_id_seq; Type: SEQUENCE; Schema: moviereview; Owner: -
--

CREATE SEQUENCE moviereview.user_subscriptions_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: user_subscriptions_id_seq; Type: SEQUENCE OWNED BY; Schema: moviereview; Owner: -
--

ALTER SEQUENCE moviereview.user_subscriptions_id_seq OWNED BY moviereview.user_subscriptions.id;


--
-- Name: users; Type: TABLE; Schema: moviereview; Owner: -
--

CREATE TABLE moviereview.users (
    id integer NOT NULL,
    username character varying(100) NOT NULL,
    password_hash character varying(255) NOT NULL,
    role character varying(10) DEFAULT 'USER'::character varying NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_users_role CHECK (((role)::text = ANY ((ARRAY['USER'::character varying, 'ADMIN'::character varying])::text[])))
);


--
-- Name: users_id_seq; Type: SEQUENCE; Schema: moviereview; Owner: -
--

CREATE SEQUENCE moviereview.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: moviereview; Owner: -
--

ALTER SEQUENCE moviereview.users_id_seq OWNED BY moviereview.users.id;


--
-- Name: watchlists; Type: TABLE; Schema: moviereview; Owner: -
--

CREATE TABLE moviereview.watchlists (
    id integer NOT NULL,
    user_id integer NOT NULL,
    name character varying(255) NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: watchlists_id_seq; Type: SEQUENCE; Schema: moviereview; Owner: -
--

CREATE SEQUENCE moviereview.watchlists_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: watchlists_id_seq; Type: SEQUENCE OWNED BY; Schema: moviereview; Owner: -
--

ALTER SEQUENCE moviereview.watchlists_id_seq OWNED BY moviereview.watchlists.id;


--
-- Name: actors id; Type: DEFAULT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.actors ALTER COLUMN id SET DEFAULT nextval('moviereview.actors_id_seq'::regclass);


--
-- Name: audit_log id; Type: DEFAULT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.audit_log ALTER COLUMN id SET DEFAULT nextval('moviereview.audit_log_id_seq'::regclass);


--
-- Name: creators id; Type: DEFAULT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.creators ALTER COLUMN id SET DEFAULT nextval('moviereview.creators_id_seq'::regclass);


--
-- Name: genres id; Type: DEFAULT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.genres ALTER COLUMN id SET DEFAULT nextval('moviereview.genres_id_seq'::regclass);


--
-- Name: movie_ai_summaries id; Type: DEFAULT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.movie_ai_summaries ALTER COLUMN id SET DEFAULT nextval('moviereview.movie_ai_summaries_id_seq'::regclass);


--
-- Name: movies id; Type: DEFAULT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.movies ALTER COLUMN id SET DEFAULT nextval('moviereview.movies_id_seq'::regclass);


--
-- Name: reviews id; Type: DEFAULT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.reviews ALTER COLUMN id SET DEFAULT nextval('moviereview.reviews_id_seq'::regclass);


--
-- Name: subscription_plans id; Type: DEFAULT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.subscription_plans ALTER COLUMN id SET DEFAULT nextval('moviereview.subscription_plans_id_seq'::regclass);


--
-- Name: user_subscriptions id; Type: DEFAULT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.user_subscriptions ALTER COLUMN id SET DEFAULT nextval('moviereview.user_subscriptions_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.users ALTER COLUMN id SET DEFAULT nextval('moviereview.users_id_seq'::regclass);


--
-- Name: watchlists id; Type: DEFAULT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.watchlists ALTER COLUMN id SET DEFAULT nextval('moviereview.watchlists_id_seq'::regclass);


--
-- Data for Name: job; Type: TABLE DATA; Schema: cron; Owner: -
--

COPY cron.job (jobid, schedule, command, nodename, nodeport, database, username, active, jobname) FROM stdin;
1	0 2 * * *	CALL moviereview.expire_subscriptions()	localhost	5432	moviereview	postgres	t	expire-subscriptions
\.


--
-- Data for Name: job_run_details; Type: TABLE DATA; Schema: cron; Owner: -
--

COPY cron.job_run_details (jobid, runid, job_pid, database, username, command, status, return_message, start_time, end_time) FROM stdin;
\.


--
-- Data for Name: actors; Type: TABLE DATA; Schema: moviereview; Owner: -
--

COPY moviereview.actors (id, name, image_url, created_at, updated_at) FROM stdin;
1	Leonardo DiCaprio	https://example.com/actors/leonardo-dicaprio.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
2	Joseph Gordon-Levitt	https://example.com/actors/joseph-gordon-levitt.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
3	Christian Bale	https://example.com/actors/christian-bale.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
4	Heath Ledger	https://example.com/actors/heath-ledger.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
5	Matthew McConaughey	https://example.com/actors/matthew-mcconaughey.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
6	Keanu Reeves	https://example.com/actors/keanu-reeves.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
7	Laurence Fishburne	https://example.com/actors/laurence-fishburne.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
8	John Travolta	https://example.com/actors/john-travolta.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
9	Samuel L. Jackson	https://example.com/actors/samuel-l-jackson.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
10	Tom Hanks	https://example.com/actors/tom-hanks.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
11	Gary Sinise	https://example.com/actors/gary-sinise.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
12	Morgan Freeman	https://example.com/actors/morgan-freeman.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
13	Tim Robbins	https://example.com/actors/tim-robbins.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
14	Marlon Brando	https://example.com/actors/marlon-brando.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
15	Al Pacino	https://example.com/actors/al-pacino.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
16	Robert Duvall	https://example.com/actors/robert-duvall.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
17	James Earl Jones	https://example.com/actors/james-earl-jones.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
18	Elijah Wood	https://example.com/actors/elijah-wood.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
19	Ian McKellen	https://example.com/actors/ian-mckellen.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
20	Viggo Mortensen	https://example.com/actors/viggo-mortensen.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
21	Sam Worthington	https://example.com/actors/sam-worthington.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
22	Zoe Saldana	https://example.com/actors/zoe-saldana.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
23	Kate Winslet	https://example.com/actors/kate-winslet.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
24	Billy Zane	https://example.com/actors/billy-zane.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
25	Robert Downey Jr.	https://example.com/actors/robert-downey-jr.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
26	Mark Ruffalo	https://example.com/actors/mark-ruffalo.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
27	Chris Evans	https://example.com/actors/chris-evans.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
28	Chris Hemsworth	https://example.com/actors/chris-hemsworth.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
29	Jeremy Renner	https://example.com/actors/jeremy-renner.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
30	Scarlett Johansson	https://example.com/actors/scarlett-johansson.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
31	Tom Hiddleston	https://example.com/actors/tom-hiddleston.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
32	Chadwick Boseman	https://example.com/actors/chadwick-boseman.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
33	Benedict Cumberbatch	https://example.com/actors/benedict-cumberbatch.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
34	Chris Pratt	https://example.com/actors/chris-pratt.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
35	Vin Diesel	https://example.com/actors/vin-diesel.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
36	Karen Gillan	https://example.com/actors/karen-gillan.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
37	Dave Bautista	https://example.com/actors/dave-bautista.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
38	Paul Rudd	https://example.com/actors/paul-rudd.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
39	Brie Larson	https://example.com/actors/brie-larson.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
40	Jude Law	https://example.com/actors/jude-law.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
41	Jason Momoa	https://example.com/actors/jason-momoa.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
42	Ezra Miller	https://example.com/actors/ezra-miller.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
43	Gal Gadot	https://example.com/actors/gal-gadot.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
44	Ben Affleck	https://example.com/actors/ben-affleck.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
45	Henry Cavill	https://example.com/actors/henry-cavill.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
46	Roy Scheider	https://example.com/actors/roy-scheider.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
47	Robert Shaw	https://example.com/actors/robert-shaw.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
48	Henry Thomas	https://example.com/actors/henry-thomas.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
49	Jeff Goldblum	https://example.com/actors/jeff-goldblum.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
50	Laura Dern	https://example.com/actors/laura-dern.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
51	James Spader	https://example.com/actors/james-spader.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
52	Paige O'Hara	https://example.com/actors/paige-ohara.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
53	Jodi Benson	https://example.com/actors/jodi-benson.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
54	Idina Menzel	https://example.com/actors/idina-menzel.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
55	Kristen Bell	https://example.com/actors/kristen-bell.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
56	Dwayne Johnson	https://example.com/actors/dwayne-johnson.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
57	Auli'i Cravalho	https://example.com/actors/auli-i-cravalho.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
58	Mandy Moore	https://example.com/actors/mandy-moore.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
59	Zachary Levi	https://example.com/actors/zachary-levi.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
60	Tim Allen	https://example.com/actors/tim-allen.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
61	Craig T. Nelson	https://example.com/actors/craig-t-nelson.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
62	Holly Hunter	https://example.com/actors/holly-hunter.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
63	John Ratzenberger	https://example.com/actors/john-ratzenberger.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
64	Patton Oswalt	https://example.com/actors/patton-oswalt.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
65	Lou Romano	https://example.com/actors/lou-romano.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
66	Ed Asner	https://example.com/actors/ed-asner.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
67	Christopher Plummer	https://example.com/actors/christopher-plummer.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
68	Mike Myers	https://example.com/actors/mike-myers.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
69	Eddie Murphy	https://example.com/actors/eddie-murphy.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
70	Cameron Diaz	https://example.com/actors/cameron-diaz.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
71	Antonio Banderas	https://example.com/actors/antonio-banderas.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
72	Gene Wilder	https://example.com/actors/gene-wilder.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
73	Clint Eastwood	https://example.com/actors/clint-eastwood.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
74	Paul Newman	https://example.com/actors/paul-newman.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
75	Robert Redford	https://example.com/actors/robert-redford.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
76	Gary Cooper	https://example.com/actors/gary-cooper.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
77	John Wayne	https://example.com/actors/john-wayne.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
78	James Stewart	https://example.com/actors/james-stewart.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
79	Cary Grant	https://example.com/actors/cary-grant.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
80	Humphrey Bogart	https://example.com/actors/humphrey-bogart.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
81	Ingrid Bergman	https://example.com/actors/ingrid-bergman.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
82	Vivien Leigh	https://example.com/actors/vivien-leigh.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
83	Clark Gable	https://example.com/actors/clark-gable.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
84	Orson Welles	https://example.com/actors/orson-welles.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
85	James Mason	https://example.com/actors/james-mason.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
86	Kim Novak	https://example.com/actors/kim-novak.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
87	Anthony Perkins	https://example.com/actors/anthony-perkins.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
88	Janet Leigh	https://example.com/actors/janet-leigh.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
89	Grace Kelly	https://example.com/actors/grace-kelly.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
90	Jack Nicholson	https://example.com/actors/jack-nicholson.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
91	Faye Dunaway	https://example.com/actors/faye-dunaway.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
92	Sally Field	https://example.com/actors/sally-field.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
93	Arnold Schwarzenegger	https://example.com/actors/arnold-schwarzenegger.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
94	Linda Hamilton	https://example.com/actors/linda-hamilton.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
95	Edward Furlong	https://example.com/actors/edward-furlong.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
96	Sean Astin	https://example.com/actors/sean-astin.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
97	Dominic Monaghan	https://example.com/actors/dominic-monaghan.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
98	Billy Boyd	https://example.com/actors/billy-boyd.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
99	Giovanni Ribisi	https://example.com/actors/giovanni-ribisi.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
100	Michelle Yeoh	https://example.com/actors/michelle-yeoh.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
101	Matt Damon	https://example.com/actors/matt-damon.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
102	Edward Norton	https://example.com/actors/edward-norton.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
103	Daniel Radcliffe	https://example.com/actors/daniel-radcliffe.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
104	Toby Maguire	https://example.com/actors/toby-maguire.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
105	Kirsten Dunst	https://example.com/actors/kirsten-dunst.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
106	Andrew Garfield	https://example.com/actors/andrew-garfield.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
107	Emma Stone	https://example.com/actors/emma-stone.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
108	Tom Holland	https://example.com/actors/tom-holland.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
109	Michael B. Jordan	https://example.com/actors/michael-b-jordan.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
110	Letitia Wright	https://example.com/actors/letitia-wright.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
111	Mahershala Ali	https://example.com/actors/mahershala-ali.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
112	Lupita Nyongo	https://example.com/actors/lupita-nyongo.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
113	Oscar Isaac	https://example.com/actors/oscar-isaac.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
114	Rachel McAdams	https://example.com/actors/rachel-mcadams.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
115	Chiwetel Ejiofor	https://example.com/actors/chiwetel-ejiofor.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
116	Ryan Gosling	https://example.com/actors/ryan-gosling.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
117	Margot Robbie	https://example.com/actors/margot-robbie.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
118	Timothee Chalamet	https://example.com/actors/timothee-chalamet.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
119	Cillian Murphy	https://example.com/actors/cillian-murphy.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
120	Robert Pattinson	https://example.com/actors/robert-pattinson.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
121	Adam Driver	https://example.com/actors/adam-driver.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
122	Song Kang-ho	https://example.com/actors/song-kang-ho.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
123	Lee Sun-kyun	https://example.com/actors/lee-sun-kyun.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
124	Ha-joon Cho	https://example.com/actors/ha-joon-cho.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
125	Juno Temple	https://example.com/actors/juno-temple.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
126	Daisy Ridley	https://example.com/actors/daisy-ridley.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
127	John Boyega	https://example.com/actors/john-boyega.jpg	2026-12-03 13:04:09.622345	2026-12-03 13:04:09.622345
\.


--
-- Data for Name: audit_log; Type: TABLE DATA; Schema: moviereview; Owner: -
--

COPY moviereview.audit_log (id, table_name, record_id, action, old_data, new_data, changed_by, changed_at) FROM stdin;
1	users	1	INSERT	\N	{"id": 1, "role": "ADMIN", "username": "admin", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
2	users	2	INSERT	\N	{"id": 2, "role": "USER", "username": "user", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
3	users	3	INSERT	\N	{"id": 3, "role": "USER", "username": "alex", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
4	users	4	INSERT	\N	{"id": 4, "role": "USER", "username": "Nexus541", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
5	users	5	INSERT	\N	{"id": 5, "role": "USER", "username": "Mike_Hernandez", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
6	users	6	INSERT	\N	{"id": 6, "role": "USER", "username": "Drew_Wilson", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
7	users	7	INSERT	\N	{"id": 7, "role": "USER", "username": "richardtho87", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
8	users	8	INSERT	\N	{"id": 8, "role": "USER", "username": "sys64", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
9	users	9	INSERT	\N	{"id": 9, "role": "USER", "username": "admin571", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
10	users	10	INSERT	\N	{"id": 10, "role": "USER", "username": "Lisa_Perez", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
11	users	11	INSERT	\N	{"id": 11, "role": "USER", "username": "code_hacker", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
12	users	12	INSERT	\N	{"id": 12, "role": "USER", "username": "script_master", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
13	users	13	INSERT	\N	{"id": 13, "role": "USER", "username": "digital_talker", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
14	users	14	INSERT	\N	{"id": 14, "role": "USER", "username": "Blake_Robinson", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
15	users	15	INSERT	\N	{"id": 15, "role": "USER", "username": "bin_talker", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
16	users	16	INSERT	\N	{"id": 16, "role": "USER", "username": "tech219", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
17	users	17	INSERT	\N	{"id": 17, "role": "USER", "username": "net_master", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
18	users	18	INSERT	\N	{"id": 18, "role": "USER", "username": "sarahyou92", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
19	users	19	INSERT	\N	{"id": 19, "role": "USER", "username": "code833", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
20	users	20	INSERT	\N	{"id": 20, "role": "USER", "username": "Phoenix845", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
21	users	21	INSERT	\N	{"id": 21, "role": "USER", "username": "christophermar4", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
22	users	22	INSERT	\N	{"id": 22, "role": "USER", "username": "danieltho52", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
23	users	23	INSERT	\N	{"id": 23, "role": "USER", "username": "git438", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
24	users	24	INSERT	\N	{"id": 24, "role": "USER", "username": "Force452", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
25	users	25	INSERT	\N	{"id": 25, "role": "USER", "username": "danielwhi31", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
26	users	26	INSERT	\N	{"id": 26, "role": "USER", "username": "taylorbro50", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
27	users	27	INSERT	\N	{"id": 27, "role": "USER", "username": "Thunder627", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
28	users	28	INSERT	\N	{"id": 28, "role": "USER", "username": "Ninja411", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
29	users	29	INSERT	\N	{"id": 29, "role": "USER", "username": "bin_ninja", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
30	users	30	INSERT	\N	{"id": 30, "role": "USER", "username": "Thunder489", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
31	users	31	INSERT	\N	{"id": 31, "role": "USER", "username": "jamiewhi23", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
32	users	32	INSERT	\N	{"id": 32, "role": "USER", "username": "jessicasan24", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
33	users	33	INSERT	\N	{"id": 33, "role": "USER", "username": "jordanher95", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
34	users	34	INSERT	\N	{"id": 34, "role": "USER", "username": "app_guru", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
35	users	35	INSERT	\N	{"id": 35, "role": "USER", "username": "security_guru", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
36	users	36	INSERT	\N	{"id": 36, "role": "USER", "username": "Vortex721", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
497	genres	14	INSERT	\N	{"id": 14, "name": "Science Fiction"}	\N	2026-12-03 13:04:09.674413
37	users	37	INSERT	\N	{"id": 37, "role": "USER", "username": "app_master", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
38	users	38	INSERT	\N	{"id": 38, "role": "USER", "username": "williamand60", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
39	users	39	INSERT	\N	{"id": 39, "role": "USER", "username": "sys_admin", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
40	users	40	INSERT	\N	{"id": 40, "role": "USER", "username": "sys316", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
41	users	41	INSERT	\N	{"id": 41, "role": "USER", "username": "app_talker", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
42	users	42	INSERT	\N	{"id": 42, "role": "USER", "username": "MysteryX47", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
43	users	43	INSERT	\N	{"id": 43, "role": "USER", "username": "api_hacker", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
44	users	44	INSERT	\N	{"id": 44, "role": "USER", "username": "Daniel_Jackson", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
45	users	45	INSERT	\N	{"id": 45, "role": "USER", "username": "sys_hacker", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
46	users	46	INSERT	\N	{"id": 46, "role": "USER", "username": "app_boss", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
47	users	47	INSERT	\N	{"id": 47, "role": "USER", "username": "api484", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
48	users	48	INSERT	\N	{"id": 48, "role": "USER", "username": "data_hacker", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
49	users	49	INSERT	\N	{"id": 49, "role": "USER", "username": "nancytho2", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
50	users	50	INSERT	\N	{"id": 50, "role": "USER", "username": "sys_editor", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
51	users	51	INSERT	\N	{"id": 51, "role": "USER", "username": "Storm328", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
52	users	52	INSERT	\N	{"id": 52, "role": "USER", "username": "Alex_Jackson", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
53	users	53	INSERT	\N	{"id": 53, "role": "USER", "username": "jamesmoo29", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
54	users	54	INSERT	\N	{"id": 54, "role": "USER", "username": "sys_chief", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
55	users	55	INSERT	\N	{"id": 55, "role": "USER", "username": "sys4", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
56	users	56	INSERT	\N	{"id": 56, "role": "USER", "username": "data346", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
57	users	57	INSERT	\N	{"id": 57, "role": "USER", "username": "net_hacker", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
58	users	58	INSERT	\N	{"id": 58, "role": "USER", "username": "cyber_talker", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
59	users	59	INSERT	\N	{"id": 59, "role": "USER", "username": "Sarah_Lopez", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
60	users	60	INSERT	\N	{"id": 60, "role": "USER", "username": "christopherdav39", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
61	users	61	INSERT	\N	{"id": 61, "role": "USER", "username": "digital0", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
62	users	62	INSERT	\N	{"id": 62, "role": "USER", "username": "Sarah_Young", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
63	users	63	INSERT	\N	{"id": 63, "role": "USER", "username": "Viper985", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
64	users	64	INSERT	\N	{"id": 64, "role": "USER", "username": "root823", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
65	users	65	INSERT	\N	{"id": 65, "role": "USER", "username": "net457", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
66	users	66	INSERT	\N	{"id": 66, "role": "USER", "username": "app94", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
67	users	67	INSERT	\N	{"id": 67, "role": "USER", "username": "jamesand39", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
68	users	68	INSERT	\N	{"id": 68, "role": "USER", "username": "Dragon915", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
69	users	69	INSERT	\N	{"id": 69, "role": "USER", "username": "nettech79", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
70	users	70	INSERT	\N	{"id": 70, "role": "USER", "username": "Shadow844", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
71	users	71	INSERT	\N	{"id": 71, "role": "USER", "username": "app_hacker", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
72	users	72	INSERT	\N	{"id": 72, "role": "USER", "username": "security0", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
498	genres	15	INSERT	\N	{"id": 15, "name": "Short"}	\N	2026-12-03 13:04:09.674413
73	users	73	INSERT	\N	{"id": 73, "role": "USER", "username": "Echo768", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
74	users	74	INSERT	\N	{"id": 74, "role": "USER", "username": "creator_dev", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
75	users	75	INSERT	\N	{"id": 75, "role": "USER", "username": "Blaze639", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
76	users	76	INSERT	\N	{"id": 76, "role": "USER", "username": "Creator456", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
77	users	77	INSERT	\N	{"id": 77, "role": "USER", "username": "sys_defender", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
78	users	78	INSERT	\N	{"id": 78, "role": "USER", "username": "RoyalKing88", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
79	users	79	INSERT	\N	{"id": 79, "role": "USER", "username": "config_guru", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
80	users	80	INSERT	\N	{"id": 80, "role": "USER", "username": "Nexus919", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
81	users	81	INSERT	\N	{"id": 81, "role": "USER", "username": "app_security", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
82	users	82	INSERT	\N	{"id": 82, "role": "USER", "username": "Ryan_Smith", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
83	users	83	INSERT	\N	{"id": 83, "role": "USER", "username": "server_admin", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
84	users	84	INSERT	\N	{"id": 84, "role": "USER", "username": "gamemaster123", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
85	users	85	INSERT	\N	{"id": 85, "role": "USER", "username": "Cipher501", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
86	users	86	INSERT	\N	{"id": 86, "role": "USER", "username": "sys_wizard", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
87	users	87	INSERT	\N	{"id": 87, "role": "USER", "username": "dev_master", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
88	users	88	INSERT	\N	{"id": 88, "role": "USER", "username": "Phoenix203", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
89	users	89	INSERT	\N	{"id": 89, "role": "USER", "username": "code_master", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
90	users	90	INSERT	\N	{"id": 90, "role": "USER", "username": "python_dev", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
91	users	91	INSERT	\N	{"id": 91, "role": "USER", "username": "MysticForce99", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
92	users	92	INSERT	\N	{"id": 92, "role": "USER", "username": "admin_boss", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
93	users	93	INSERT	\N	{"id": 93, "role": "USER", "username": "tech_master", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
94	users	94	INSERT	\N	{"id": 94, "role": "USER", "username": "digital_master", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
95	users	95	INSERT	\N	{"id": 95, "role": "USER", "username": "ultimateadmin", "created_at": "2026-12-03T13:04:09.57193", "updated_at": "2026-12-03T13:04:09.57193"}	\N	2026-12-03 13:04:09.57193
96	movies	1	INSERT	\N	{"id": 1, "title": "Inception", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/inception.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A thief who steals corporate secrets through dream-sharing technology is given the task of planting an idea.", "trailer_url": "https://example.com/trailers/inception.mp4", "release_year": 2010, "duration_minutes": 148}	\N	2026-12-03 13:04:09.596025
97	movies	2	INSERT	\N	{"id": 2, "title": "The Dark Knight", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/dark-knight.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Batman faces a criminal mastermind known as the Joker.", "trailer_url": "https://example.com/trailers/dark-knight.mp4", "release_year": 2008, "duration_minutes": 152}	\N	2026-12-03 13:04:09.596025
98	movies	3	INSERT	\N	{"id": 3, "title": "Interstellar", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/interstellar.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A team of explorers travels through a wormhole in space in search of a new home for humanity.", "trailer_url": "https://example.com/trailers/interstellar.mp4", "release_year": 2014, "duration_minutes": 169}	\N	2026-12-03 13:04:09.596025
99	movies	4	INSERT	\N	{"id": 4, "title": "The Matrix", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/matrix.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A hacker discovers that reality is a simulated world.", "trailer_url": "https://example.com/trailers/matrix.mp4", "release_year": 1999, "duration_minutes": 136}	\N	2026-12-03 13:04:09.596025
100	movies	5	INSERT	\N	{"id": 5, "title": "Pulp Fiction", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/pulp-fiction.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Several interconnected stories unfold around criminals and a mysterious briefcase.", "trailer_url": "https://example.com/trailers/pulp-fiction.mp4", "release_year": 1994, "duration_minutes": 154}	\N	2026-12-03 13:04:09.596025
101	movies	6	INSERT	\N	{"id": 6, "title": "Forrest Gump", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/forrest-gump.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "The life story of a man with a low IQ but a high sense of morality and strong character.", "trailer_url": "https://example.com/trailers/forrest-gump.mp4", "release_year": 1994, "duration_minutes": 142}	\N	2026-12-03 13:04:09.596025
102	movies	7	INSERT	\N	{"id": 7, "title": "The Shawshank Redemption", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/shawshank.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Two imprisoned men bond over a number of years, finding solace and eventual redemption through acts of common decency.", "trailer_url": "https://example.com/trailers/shawshank.mp4", "release_year": 1994, "duration_minutes": 142}	\N	2026-12-03 13:04:09.596025
103	movies	8	INSERT	\N	{"id": 8, "title": "The Godfather", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/godfather.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "The aging patriarch of an organized crime dynasty transfers control of his clandestine empire to his youngest and least likely son.", "trailer_url": "https://example.com/trailers/godfather.mp4", "release_year": 1972, "duration_minutes": 175}	\N	2026-12-03 13:04:09.596025
104	movies	9	INSERT	\N	{"id": 9, "title": "The Godfather Part II", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/godfather2.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "The continuation of the saga of the Corleone crime family, paralleling the rise of Vito Corleone and the fall of Michael Corleone.", "trailer_url": "https://example.com/trailers/godfather2.mp4", "release_year": 1974, "duration_minutes": 202}	\N	2026-12-03 13:04:09.596025
105	movies	10	INSERT	\N	{"id": 10, "title": "The Lord of the Rings: The Fellowship of the Ring", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/lotr1.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A hobbit is tasked with taking the One Ring to the fires of Mount Doom to destroy it.", "trailer_url": "https://example.com/trailers/lotr1.mp4", "release_year": 2001, "duration_minutes": 178}	\N	2026-12-03 13:04:09.596025
106	movies	11	INSERT	\N	{"id": 11, "title": "The Lord of the Rings: The Two Towers", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/lotr2.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "While Frodo and Sam continue towards Mount Doom, the rest of the Fellowship fights off the forces of Saruman.", "trailer_url": "https://example.com/trailers/lotr2.mp4", "release_year": 2002, "duration_minutes": 179}	\N	2026-12-03 13:04:09.596025
107	movies	12	INSERT	\N	{"id": 12, "title": "The Lord of the Rings: The Return of the King", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/lotr3.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "The final assault on Mordor begins as Middle-earth hangs in the balance. Will the Ring be destroyed?", "trailer_url": "https://example.com/trailers/lotr3.mp4", "release_year": 2003, "duration_minutes": 201}	\N	2026-12-03 13:04:09.596025
108	movies	13	INSERT	\N	{"id": 13, "title": "Avatar", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/avatar.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A paraplegic Marine dispatched to the moon Pandora on a unique mission becomes torn between following his orders and protecting the world he feels is his home.", "trailer_url": "https://example.com/trailers/avatar.mp4", "release_year": 2009, "duration_minutes": 162}	\N	2026-12-03 13:04:09.596025
109	movies	14	INSERT	\N	{"id": 14, "title": "Avatar: The Way of Water", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/avatar2.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Jake Sully and Neytiri have formed a family and are doing everything to stay together. When an ancient threat resurfaces, they travel to the shallow seas of Pandora to protect their family.", "trailer_url": "https://example.com/trailers/avatar2.mp4", "release_year": 2022, "duration_minutes": 192}	\N	2026-12-03 13:04:09.596025
110	movies	15	INSERT	\N	{"id": 15, "title": "Titanic", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/titanic.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A seventeen-year-old aristocrat falls in love with a kind but poor artist aboard the luxurious Titanic, which is doomed to sink.", "trailer_url": "https://example.com/trailers/titanic.mp4", "release_year": 1997, "duration_minutes": 194}	\N	2026-12-03 13:04:09.596025
111	movies	16	INSERT	\N	{"id": 16, "title": "Avengers: Endgame", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/endgame.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "The Avengers assemble once more to reverse Thanos' actions and restore balance to the universe.", "trailer_url": "https://example.com/trailers/endgame.mp4", "release_year": 2019, "duration_minutes": 181}	\N	2026-12-03 13:04:09.596025
112	movies	17	INSERT	\N	{"id": 17, "title": "Avengers: Infinity War", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/infinitywar.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "The Avengers and their allies must be willing to sacrifice all in an attempt to defeat the powerful Thanos before his blitz of destruction and ruin puts an end to the universe.", "trailer_url": "https://example.com/trailers/infinitywar.mp4", "release_year": 2018, "duration_minutes": 149}	\N	2026-12-03 13:04:09.596025
113	movies	18	INSERT	\N	{"id": 18, "title": "The Avengers", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/avengers.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "The Avengers unite to fight an alien invasion.", "trailer_url": "https://example.com/trailers/avengers.mp4", "release_year": 2012, "duration_minutes": 143}	\N	2026-12-03 13:04:09.596025
114	movies	19	INSERT	\N	{"id": 19, "title": "Avengers: Age of Ultron", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/ultron.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "The Avengers fight to stop an artificial intelligence called Ultron from destroying the world.", "trailer_url": "https://example.com/trailers/ultron.mp4", "release_year": 2015, "duration_minutes": 141}	\N	2026-12-03 13:04:09.596025
115	movies	20	INSERT	\N	{"id": 20, "title": "Iron Man", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/ironman.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "After being held captive in an Afghan cave, billionaire engineer Tony Stark creates a unique weaponized suit of armor to fight evil.", "trailer_url": "https://example.com/trailers/ironman.mp4", "release_year": 2008, "duration_minutes": 126}	\N	2026-12-03 13:04:09.596025
116	movies	21	INSERT	\N	{"id": 21, "title": "The Amazing Spider-Man", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/amazingspiderman.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Peter Parker finds himself with superhuman powers and uses them to fight crime as Spider-Man.", "trailer_url": "https://example.com/trailers/amazingspiderman.mp4", "release_year": 2012, "duration_minutes": 136}	\N	2026-12-03 13:04:09.596025
499	genres	16	INSERT	\N	{"id": 16, "name": "Thriller"}	\N	2026-12-03 13:04:09.674413
117	movies	22	INSERT	\N	{"id": 22, "title": "Spider-Man: Homecoming", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/homecoming.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Peter Parker balances his life as an ordinary high school student and his superhero alter ego Spider-Man.", "trailer_url": "https://example.com/trailers/homecoming.mp4", "release_year": 2017, "duration_minutes": 133}	\N	2026-12-03 13:04:09.596025
118	movies	23	INSERT	\N	{"id": 23, "title": "Spider-Man: No Way Home", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/nowayname.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "With Spider-Man's identity now revealed, Peter asks Doctor Strange for help. When Strange's spell goes wrong, dangerous villains from other worlds start appearing.", "trailer_url": "https://example.com/trailers/nowayname.mp4", "release_year": 2021, "duration_minutes": 159}	\N	2026-12-03 13:04:09.596025
119	movies	24	INSERT	\N	{"id": 24, "title": "Captain America: The First Avenger", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/captainamerica1.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Steve Rogers, a weak man from Brooklyn, is enhanced to the peak of human perfection and becomes a superhero to fight in World War II.", "trailer_url": "https://example.com/trailers/captainamerica1.mp4", "release_year": 2011, "duration_minutes": 124}	\N	2026-12-03 13:04:09.596025
120	movies	25	INSERT	\N	{"id": 25, "title": "Captain America: The Winter Soldier", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/wintersoldier.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Steve Rogers must uncover the truth behind a political conspiracy while fighting a mysterious assassin known as the Winter Soldier.", "trailer_url": "https://example.com/trailers/wintersoldier.mp4", "release_year": 2014, "duration_minutes": 136}	\N	2026-12-03 13:04:09.596025
121	movies	26	INSERT	\N	{"id": 26, "title": "Thor", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/thor.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "An arrogant god is cast down from Asgard and must learn to become worthy of his power.", "trailer_url": "https://example.com/trailers/thor.mp4", "release_year": 2011, "duration_minutes": 115}	\N	2026-12-03 13:04:09.596025
122	movies	27	INSERT	\N	{"id": 27, "title": "Thor: The Dark World", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/thordarkworld.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Thor must protect the Nine Realms from destruction at the hands of an ancient enemy.", "trailer_url": "https://example.com/trailers/thordarkworld.mp4", "release_year": 2013, "duration_minutes": 112}	\N	2026-12-03 13:04:09.596025
123	movies	28	INSERT	\N	{"id": 28, "title": "Thor: Ragnarok", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/ragnarok.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Thor must save his people from the destruction of Asgard by fighting the goddess of death, Hela.", "trailer_url": "https://example.com/trailers/ragnarok.mp4", "release_year": 2017, "duration_minutes": 130}	\N	2026-12-03 13:04:09.596025
124	movies	29	INSERT	\N	{"id": 29, "title": "Black Panther", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/blackpanther.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "T'Challa, king of Wakanda, must defend his nation from threats both foreign and domestic.", "trailer_url": "https://example.com/trailers/blackpanther.mp4", "release_year": 2018, "duration_minutes": 134}	\N	2026-12-03 13:04:09.596025
125	movies	30	INSERT	\N	{"id": 30, "title": "Doctor Strange", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/doctorstrange.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A neurosurgeon discovers the existence of alternate dimensions and the hidden world of magic.", "trailer_url": "https://example.com/trailers/doctorstrange.mp4", "release_year": 2016, "duration_minutes": 115}	\N	2026-12-03 13:04:09.596025
126	movies	31	INSERT	\N	{"id": 31, "title": "Guardians of the Galaxy", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/gotg.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A group of misfits must come together to stop a fanatical villain from obtaining a powerful artifact.", "trailer_url": "https://example.com/trailers/gotg.mp4", "release_year": 2014, "duration_minutes": 121}	\N	2026-12-03 13:04:09.596025
127	movies	32	INSERT	\N	{"id": 32, "title": "Ant-Man", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/antman.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A burglar is given the chance to become a superhero with a suit that can shrink him to the size of an ant.", "trailer_url": "https://example.com/trailers/antman.mp4", "release_year": 2015, "duration_minutes": 117}	\N	2026-12-03 13:04:09.596025
128	movies	33	INSERT	\N	{"id": 33, "title": "Captain Marvel", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/captainmarvel.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "An Air Force pilot discovers that she is one of the universe's most powerful beings.", "trailer_url": "https://example.com/trailers/captainmarvel.mp4", "release_year": 2019, "duration_minutes": 123}	\N	2026-12-03 13:04:09.596025
129	movies	34	INSERT	\N	{"id": 34, "title": "Black Widow", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/blackwidow.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Natasha Romanoff must confront her past as a Russian spy.", "trailer_url": "https://example.com/trailers/blackwidow.mp4", "release_year": 2021, "duration_minutes": 134}	\N	2026-12-03 13:04:09.596025
130	movies	35	INSERT	\N	{"id": 35, "title": "Wonder Woman", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/wonderwoman.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "An Amazonian princess uses her superhuman powers to stop World War I.", "trailer_url": "https://example.com/trailers/wonderwoman.mp4", "release_year": 2017, "duration_minutes": 141}	\N	2026-12-03 13:04:09.596025
131	movies	36	INSERT	\N	{"id": 36, "title": "Aquaman", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/aquaman.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Arthur Curry must embrace his destiny as the King of the Seas.", "trailer_url": "https://example.com/trailers/aquaman.mp4", "release_year": 2018, "duration_minutes": 143}	\N	2026-12-03 13:04:09.596025
132	movies	37	INSERT	\N	{"id": 37, "title": "The Flash", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/flash.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Barry Allen discovers he can run at superhuman speeds and uses his powers to fight crime.", "trailer_url": "https://example.com/trailers/flash.mp4", "release_year": 2023, "duration_minutes": 144}	\N	2026-12-03 13:04:09.596025
133	movies	38	INSERT	\N	{"id": 38, "title": "Batman Begins", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/batmanbegins.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Bruce Wayne transforms into Batman to fight crime in Gotham City.", "trailer_url": "https://example.com/trailers/batmanbegins.mp4", "release_year": 2005, "duration_minutes": 140}	\N	2026-12-03 13:04:09.596025
134	movies	39	INSERT	\N	{"id": 39, "title": "The Dark Knight Rises", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/darkknightrises.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Batman faces a new threat when the mercenary Bane comes to Gotham City.", "trailer_url": "https://example.com/trailers/darkknightrises.mp4", "release_year": 2012, "duration_minutes": 165}	\N	2026-12-03 13:04:09.596025
135	movies	40	INSERT	\N	{"id": 40, "title": "Man of Steel", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/manofsteel.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Clark Kent discovers his alien origins and must use his powers to save Earth.", "trailer_url": "https://example.com/trailers/manofsteel.mp4", "release_year": 2013, "duration_minutes": 143}	\N	2026-12-03 13:04:09.596025
136	movies	41	INSERT	\N	{"id": 41, "title": "Batman v Superman: Dawn of Justice", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/batmanvsuperman.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Batman and Superman must put aside their differences to fight a greater threat.", "trailer_url": "https://example.com/trailers/batmanvsuperman.mp4", "release_year": 2016, "duration_minutes": 151}	\N	2026-12-03 13:04:09.596025
137	movies	42	INSERT	\N	{"id": 42, "title": "Justice League", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/justiceleague.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A group of superheroes unite to save the world from an ancient threat.", "trailer_url": "https://example.com/trailers/justiceleague.mp4", "release_year": 2017, "duration_minutes": 120}	\N	2026-12-03 13:04:09.596025
138	movies	43	INSERT	\N	{"id": 43, "title": "Jaws", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/jaws.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A police chief hunts a massive great white shark terrorizing a small beach town.", "trailer_url": "https://example.com/trailers/jaws.mp4", "release_year": 1975, "duration_minutes": 124}	\N	2026-12-03 13:04:09.596025
139	movies	44	INSERT	\N	{"id": 44, "title": "E.T. the Extra-Terrestrial", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/et.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A boy finds an extraterrestrial and helps it return home.", "trailer_url": "https://example.com/trailers/et.mp4", "release_year": 1982, "duration_minutes": 115}	\N	2026-12-03 13:04:09.596025
140	movies	45	INSERT	\N	{"id": 45, "title": "Jurassic Park", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/jurassicpark.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Scientists bring dinosaurs back to life on a tropical island, with terrifying consequences.", "trailer_url": "https://example.com/trailers/jurassicpark.mp4", "release_year": 1993, "duration_minutes": 127}	\N	2026-12-03 13:04:09.596025
141	movies	46	INSERT	\N	{"id": 46, "title": "The Lion King", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/lionking.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A young lion must reclaim his kingdom after his father's death.", "trailer_url": "https://example.com/trailers/lionking.mp4", "release_year": 1994, "duration_minutes": 88}	\N	2026-12-03 13:04:09.596025
142	movies	47	INSERT	\N	{"id": 47, "title": "Aladdin", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/aladdin.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A street orphan finds a magical lamp and dreams of becoming a prince.", "trailer_url": "https://example.com/trailers/aladdin.mp4", "release_year": 1992, "duration_minutes": 90}	\N	2026-12-03 13:04:09.596025
143	movies	48	INSERT	\N	{"id": 48, "title": "The Beauty and the Beast", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/beautyandthebeast.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A young woman falls in love with a cursed prince.", "trailer_url": "https://example.com/trailers/beautyandthebeast.mp4", "release_year": 1991, "duration_minutes": 91}	\N	2026-12-03 13:04:09.596025
144	movies	49	INSERT	\N	{"id": 49, "title": "Cinderella", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/cinderella.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A young woman's dreams of a better life come true with the help of magic.", "trailer_url": "https://example.com/trailers/cinderella.mp4", "release_year": 1950, "duration_minutes": 75}	\N	2026-12-03 13:04:09.596025
145	movies	50	INSERT	\N	{"id": 50, "title": "Snow White and the Seven Dwarfs", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/snowwhite.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A princess escapes her evil stepmother with the help of seven dwarfs.", "trailer_url": "https://example.com/trailers/snowwhite.mp4", "release_year": 1937, "duration_minutes": 83}	\N	2026-12-03 13:04:09.596025
146	movies	51	INSERT	\N	{"id": 51, "title": "Sleeping Beauty", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/sleepingbeauty.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A princess is cursed to sleep for a hundred years.", "trailer_url": "https://example.com/trailers/sleepingbeauty.mp4", "release_year": 1959, "duration_minutes": 75}	\N	2026-12-03 13:04:09.596025
147	movies	52	INSERT	\N	{"id": 52, "title": "The Little Mermaid", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/littlemermaid.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A young mermaid dreams of becoming human and exploring the world.", "trailer_url": "https://example.com/trailers/littlemermaid.mp4", "release_year": 1989, "duration_minutes": 83}	\N	2026-12-03 13:04:09.596025
148	movies	53	INSERT	\N	{"id": 53, "title": "Frozen", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/frozen.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Two sisters must work together to restore summer to their kingdom.", "trailer_url": "https://example.com/trailers/frozen.mp4", "release_year": 2013, "duration_minutes": 102}	\N	2026-12-03 13:04:09.596025
149	movies	54	INSERT	\N	{"id": 54, "title": "Moana", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/moana.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A young woman sails across the ocean to save her people.", "trailer_url": "https://example.com/trailers/moana.mp4", "release_year": 2016, "duration_minutes": 107}	\N	2026-12-03 13:04:09.596025
150	movies	55	INSERT	\N	{"id": 55, "title": "Tangled", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/tangled.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A princess with magical hair escapes her tower and discovers the world.", "trailer_url": "https://example.com/trailers/tangled.mp4", "release_year": 2010, "duration_minutes": 100}	\N	2026-12-03 13:04:09.596025
151	movies	56	INSERT	\N	{"id": 56, "title": "Toy Story", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/toystory.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A cowboy doll and a space ranger fight for the affection of their owner.", "trailer_url": "https://example.com/trailers/toystory.mp4", "release_year": 1995, "duration_minutes": 81}	\N	2026-12-03 13:04:09.596025
152	movies	57	INSERT	\N	{"id": 57, "title": "Toy Story 2", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/toystory2.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Woody is stolen and his friends must rescue him.", "trailer_url": "https://example.com/trailers/toystory2.mp4", "release_year": 1999, "duration_minutes": 92}	\N	2026-12-03 13:04:09.596025
153	movies	58	INSERT	\N	{"id": 58, "title": "Toy Story 3", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/toystory3.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Woody and his friends face a new adventure when Andy prepares to leave for college.", "trailer_url": "https://example.com/trailers/toystory3.mp4", "release_year": 2010, "duration_minutes": 103}	\N	2026-12-03 13:04:09.596025
154	movies	59	INSERT	\N	{"id": 59, "title": "Toy Story 4", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/toystory4.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Woody and Buzz go on a road trip to find a new owner for Bonnie's toy.", "trailer_url": "https://example.com/trailers/toystory4.mp4", "release_year": 2019, "duration_minutes": 100}	\N	2026-12-03 13:04:09.596025
155	movies	60	INSERT	\N	{"id": 60, "title": "Finding Nemo", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/findingnemo.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A father fish searches the ocean for his son.", "trailer_url": "https://example.com/trailers/findingnemo.mp4", "release_year": 2003, "duration_minutes": 100}	\N	2026-12-03 13:04:09.596025
156	movies	61	INSERT	\N	{"id": 61, "title": "Finding Dory", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/findingdory.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Dory searches for her family while helping Nemo's father.", "trailer_url": "https://example.com/trailers/findingdory.mp4", "release_year": 2016, "duration_minutes": 97}	\N	2026-12-03 13:04:09.596025
157	movies	62	INSERT	\N	{"id": 62, "title": "The Incredibles", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/incredibles.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A superhero family must save the world from a villain.", "trailer_url": "https://example.com/trailers/incredibles.mp4", "release_year": 2004, "duration_minutes": 115}	\N	2026-12-03 13:04:09.596025
158	movies	63	INSERT	\N	{"id": 63, "title": "Incredibles 2", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/incredibles2.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "The superhero family faces new challenges in a changing world.", "trailer_url": "https://example.com/trailers/incredibles2.mp4", "release_year": 2018, "duration_minutes": 118}	\N	2026-12-03 13:04:09.596025
159	movies	64	INSERT	\N	{"id": 64, "title": "Inside Out", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/insideout.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A girl's emotions guide her through a difficult time moving to a new city.", "trailer_url": "https://example.com/trailers/insideout.mp4", "release_year": 2015, "duration_minutes": 98}	\N	2026-12-03 13:04:09.596025
160	movies	65	INSERT	\N	{"id": 65, "title": "Coco", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/coco.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A young musician travels to the Land of the Dead to find his family's legacy.", "trailer_url": "https://example.com/trailers/coco.mp4", "release_year": 2017, "duration_minutes": 105}	\N	2026-12-03 13:04:09.596025
161	movies	66	INSERT	\N	{"id": 66, "title": "The Good Dinosaur", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/gooddinosaur.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A young dinosaur goes on a journey to find his way home.", "trailer_url": "https://example.com/trailers/gooddinosaur.mp4", "release_year": 2015, "duration_minutes": 93}	\N	2026-12-03 13:04:09.596025
162	movies	67	INSERT	\N	{"id": 67, "title": "Cars", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/cars.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A race car gets stranded in a small town and learns about life and friendship.", "trailer_url": "https://example.com/trailers/cars.mp4", "release_year": 2006, "duration_minutes": 116}	\N	2026-12-03 13:04:09.596025
163	movies	68	INSERT	\N	{"id": 68, "title": "Ratatouille", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/ratatouille.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A rat who dreams of cooking forms an unlikely alliance with a garbage boy.", "trailer_url": "https://example.com/trailers/ratatouille.mp4", "release_year": 2007, "duration_minutes": 111}	\N	2026-12-03 13:04:09.596025
164	movies	69	INSERT	\N	{"id": 69, "title": "Wall-E", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/walle.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A lonely robot falls in love with another robot and goes on an epic adventure.", "trailer_url": "https://example.com/trailers/walle.mp4", "release_year": 2008, "duration_minutes": 98}	\N	2026-12-03 13:04:09.596025
165	movies	70	INSERT	\N	{"id": 70, "title": "Up", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/up.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "An old man and a young boy go on an adventure to find Paradise Falls.", "trailer_url": "https://example.com/trailers/up.mp4", "release_year": 2009, "duration_minutes": 96}	\N	2026-12-03 13:04:09.596025
166	movies	71	INSERT	\N	{"id": 71, "title": "Monsters Inc.", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/monstersinc.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Two monsters discover a child in their world and must protect her.", "trailer_url": "https://example.com/trailers/monstersinc.mp4", "release_year": 2001, "duration_minutes": 92}	\N	2026-12-03 13:04:09.596025
500	genres	17	INSERT	\N	{"id": 17, "name": "War"}	\N	2026-12-03 13:04:09.674413
167	movies	72	INSERT	\N	{"id": 72, "title": "Monsters University", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/monstersuniversity.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Mike and Sulley meet in college and discover their friendship.", "trailer_url": "https://example.com/trailers/monstersuniversity.mp4", "release_year": 2013, "duration_minutes": 110}	\N	2026-12-03 13:04:09.596025
168	movies	73	INSERT	\N	{"id": 73, "title": "A Bug's Life", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/abugslife.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "An ant must save his colony from grasshoppers.", "trailer_url": "https://example.com/trailers/abugslife.mp4", "release_year": 1998, "duration_minutes": 95}	\N	2026-12-03 13:04:09.596025
169	movies	74	INSERT	\N	{"id": 74, "title": "Brave", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/brave.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A princess must save her mother from a curse she created.", "trailer_url": "https://example.com/trailers/brave.mp4", "release_year": 2012, "duration_minutes": 93}	\N	2026-12-03 13:04:09.596025
170	movies	75	INSERT	\N	{"id": 75, "title": "The Good, the Bad and the Ugly", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/goodbadugly.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Three gunslingers search for buried treasure during the Civil War.", "trailer_url": "https://example.com/trailers/goodbadugly.mp4", "release_year": 1966, "duration_minutes": 161}	\N	2026-12-03 13:04:09.596025
171	movies	76	INSERT	\N	{"id": 76, "title": "Butch Cassidy and the Sundance Kid", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/butchcassidy.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Two outlaws flee to South America after robbing trains and banks.", "trailer_url": "https://example.com/trailers/butchcassidy.mp4", "release_year": 1969, "duration_minutes": 110}	\N	2026-12-03 13:04:09.596025
172	movies	77	INSERT	\N	{"id": 77, "title": "High Noon", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/highnoon.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A marshal must face four gunslinger alone while the town abandons him.", "trailer_url": "https://example.com/trailers/highnoon.mp4", "release_year": 1952, "duration_minutes": 85}	\N	2026-12-03 13:04:09.596025
173	movies	78	INSERT	\N	{"id": 78, "title": "True Grit", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/truegrit.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A young girl hires a U.S. Marshal to track down her father's killer.", "trailer_url": "https://example.com/trailers/truegrit.mp4", "release_year": 2010, "duration_minutes": 110}	\N	2026-12-03 13:04:09.596025
174	movies	79	INSERT	\N	{"id": 79, "title": "3:10 to Yuma", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/310toyuma.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A rancher must escort a dangerous outlaw to a train.", "trailer_url": "https://example.com/trailers/310toyuma.mp4", "release_year": 2007, "duration_minutes": 110}	\N	2026-12-03 13:04:09.596025
175	movies	80	INSERT	\N	{"id": 80, "title": "Singin' in the Rain", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/singinintrain.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A dancer and an actor navigate the beginning of Hollywood's sound era.", "trailer_url": "https://example.com/trailers/singinintrain.mp4", "release_year": 1952, "duration_minutes": 103}	\N	2026-12-03 13:04:09.596025
176	movies	81	INSERT	\N	{"id": 81, "title": "Casablanca", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/casablanca.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A cafe owner must choose between love and doing what's right.", "trailer_url": "https://example.com/trailers/casablanca.mp4", "release_year": 1942, "duration_minutes": 102}	\N	2026-12-03 13:04:09.596025
177	movies	82	INSERT	\N	{"id": 82, "title": "Gone with the Wind", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/gonewiththewind.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A woman's life is turned upside down during the American Civil War.", "trailer_url": "https://example.com/trailers/gonewiththewind.mp4", "release_year": 1939, "duration_minutes": 238}	\N	2026-12-03 13:04:09.596025
178	movies	83	INSERT	\N	{"id": 83, "title": "Citizen Kane", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/citizenkane.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A journalist investigates the life of a newspaper tycoon.", "trailer_url": "https://example.com/trailers/citizenkane.mp4", "release_year": 1941, "duration_minutes": 119}	\N	2026-12-03 13:04:09.596025
179	movies	84	INSERT	\N	{"id": 84, "title": "Vertigo", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/vertigo.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A retired detective becomes obsessed with a mysterious woman.", "trailer_url": "https://example.com/trailers/vertigo.mp4", "release_year": 1958, "duration_minutes": 128}	\N	2026-12-03 13:04:09.596025
180	movies	85	INSERT	\N	{"id": 85, "title": "Psycho", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/psycho.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A woman stays at a motel run by a mother-obsessed man.", "trailer_url": "https://example.com/trailers/psycho.mp4", "release_year": 1960, "duration_minutes": 109}	\N	2026-12-03 13:04:09.596025
181	movies	86	INSERT	\N	{"id": 86, "title": "Rear Window", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/rearwindow.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "An apartment dweller watches his neighbors and believes he witnesses a crime.", "trailer_url": "https://example.com/trailers/rearwindow.mp4", "release_year": 1954, "duration_minutes": 112}	\N	2026-12-03 13:04:09.596025
182	movies	87	INSERT	\N	{"id": 87, "title": "Sunset Boulevard", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/sunsetboulevard.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A struggling screenwriter becomes entangled with a faded silent film star.", "trailer_url": "https://example.com/trailers/sunsetboulevard.mp4", "release_year": 1950, "duration_minutes": 110}	\N	2026-12-03 13:04:09.596025
183	movies	88	INSERT	\N	{"id": 88, "title": "Chinatown", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/chinatown.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A private investigator uncovers a web of corruption in Los Angeles.", "trailer_url": "https://example.com/trailers/chinatown.mp4", "release_year": 1974, "duration_minutes": 130}	\N	2026-12-03 13:04:09.596025
184	movies	89	INSERT	\N	{"id": 89, "title": "Saving Private Ryan", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/savingprivateryan.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "American soldiers undertake a mission to bring home Private James Ryan after D-Day.", "trailer_url": "https://example.com/trailers/savingprivateryan.mp4", "release_year": 1998, "duration_minutes": 169}	\N	2026-12-03 13:04:09.596025
185	movies	90	INSERT	\N	{"id": 90, "title": "Schindler's List", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/schindlerslist.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A businessman saves over a thousand Polish-Jewish refugees during the Holocaust.", "trailer_url": "https://example.com/trailers/schindlerslist.mp4", "release_year": 1993, "duration_minutes": 195}	\N	2026-12-03 13:04:09.596025
186	movies	91	INSERT	\N	{"id": 91, "title": "Apocalypse Now", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/apocalypsenow.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A special forces officer is sent to assassinate a renegade colonel in Cambodia.", "trailer_url": "https://example.com/trailers/apocalypsenow.mp4", "release_year": 1979, "duration_minutes": 147}	\N	2026-12-03 13:04:09.596025
187	movies	92	INSERT	\N	{"id": 92, "title": "The Silence of the Lambs", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/silenceofthelamps.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "An FBI trainee seeks help from an imprisoned genius cannibal to catch a serial killer.", "trailer_url": "https://example.com/trailers/silenceofthelamps.mp4", "release_year": 1991, "duration_minutes": 118}	\N	2026-12-03 13:04:09.596025
188	movies	93	INSERT	\N	{"id": 93, "title": "Se7en", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/se7en.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Two detectives hunt a serial killer who uses the seven deadly sins as his motives.", "trailer_url": "https://example.com/trailers/se7en.mp4", "release_year": 1995, "duration_minutes": 127}	\N	2026-12-03 13:04:09.596025
189	movies	94	INSERT	\N	{"id": 94, "title": "Dances with Wolves", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/danceswithwolves.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "An American officer befriends a tribe of Sioux Indians.", "trailer_url": "https://example.com/trailers/danceswithwolves.mp4", "release_year": 1990, "duration_minutes": 181}	\N	2026-12-03 13:04:09.596025
190	movies	95	INSERT	\N	{"id": 95, "title": "Terminator 2: Judgment Day", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/terminator2.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A cyborg from the future must protect John Connor from another cyborg.", "trailer_url": "https://example.com/trailers/terminator2.mp4", "release_year": 1991, "duration_minutes": 137}	\N	2026-12-03 13:04:09.596025
191	movies	96	INSERT	\N	{"id": 96, "title": "Back to the Future", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/backtothefuture.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A teenager is transported back in time and must ensure his parents fall in love.", "trailer_url": "https://example.com/trailers/backtothefuture.mp4", "release_year": 1985, "duration_minutes": 116}	\N	2026-12-03 13:04:09.596025
192	movies	97	INSERT	\N	{"id": 97, "title": "The Sixth Sense", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/sixthsense.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A psychologist treats a boy who can see dead people.", "trailer_url": "https://example.com/trailers/sixthsense.mp4", "release_year": 1999, "duration_minutes": 107}	\N	2026-12-03 13:04:09.596025
193	movies	98	INSERT	\N	{"id": 98, "title": "Gladiator", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/gladiator.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A slave-turned-gladiator seeks revenge against the emperor who betrayed him.", "trailer_url": "https://example.com/trailers/gladiator.mp4", "release_year": 2000, "duration_minutes": 155}	\N	2026-12-03 13:04:09.596025
194	movies	99	INSERT	\N	{"id": 99, "title": "The Green Mile", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/greenmile.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A corrections officer supervises the death row block at a Southern penitentiary.", "trailer_url": "https://example.com/trailers/greenmile.mp4", "release_year": 1999, "duration_minutes": 189}	\N	2026-12-03 13:04:09.596025
195	movies	100	INSERT	\N	{"id": 100, "title": "The Pursuit of Happyness", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/pursuitofhappyness.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A struggling salesman takes custody of his son as he battles homelessness.", "trailer_url": "https://example.com/trailers/pursuitofhappyness.mp4", "release_year": 2006, "duration_minutes": 117}	\N	2026-12-03 13:04:09.596025
196	movies	101	INSERT	\N	{"id": 101, "title": "The Matrix", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/matrix2.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A computer hacker learns about the true nature of his reality and his role in the war against its controllers.", "trailer_url": "https://example.com/trailers/matrix2.mp4", "release_year": 1999, "duration_minutes": 136}	\N	2026-12-03 13:04:09.596025
197	movies	102	INSERT	\N	{"id": 102, "title": "Interstellar", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/interstellar2.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A team of explorers travel through a wormhole in space in an attempt to ensure humanity's survival.", "trailer_url": "https://example.com/trailers/interstellar2.mp4", "release_year": 2014, "duration_minutes": 169}	\N	2026-12-03 13:04:09.596025
198	movies	103	INSERT	\N	{"id": 103, "title": "Dune", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/dune.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Paul Atreides, a brilliant young man, must travel to the dangerous planet Dune to ensure the future of his family and people.", "trailer_url": "https://example.com/trailers/dune.mp4", "release_year": 2021, "duration_minutes": 166}	\N	2026-12-03 13:04:09.596025
199	movies	104	INSERT	\N	{"id": 104, "title": "Dune: Part Two", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/dunepart2.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Paul Atreides begins his revenge against the conspirators who destroyed his family.", "trailer_url": "https://example.com/trailers/dunepart2.mp4", "release_year": 2024, "duration_minutes": 166}	\N	2026-12-03 13:04:09.596025
501	genres	18	INSERT	\N	{"id": 18, "name": "Western"}	\N	2026-12-03 13:04:09.674413
200	movies	105	INSERT	\N	{"id": 105, "title": "Oppenheimer", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/oppenheimer.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "The story of American scientist J. Robert Oppenheimer and his role in the development of the atomic bomb.", "trailer_url": "https://example.com/trailers/oppenheimer.mp4", "release_year": 2023, "duration_minutes": 180}	\N	2026-12-03 13:04:09.596025
201	movies	106	INSERT	\N	{"id": 106, "title": "Barbie", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/barbie.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Barbie and Ken are having an existential crisis in the colorful yet seemingly perfect world of Barbie Land.", "trailer_url": "https://example.com/trailers/barbie.mp4", "release_year": 2023, "duration_minutes": 114}	\N	2026-12-03 13:04:09.596025
202	movies	107	INSERT	\N	{"id": 107, "title": "Killers of the Flower Moon", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/killersoftheflowermoon.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Members of the Osage Nation are murdered under mysterious circumstances in the 1920s after oil is discovered on their land.", "trailer_url": "https://example.com/trailers/killersoftheflowermoon.mp4", "release_year": 2023, "duration_minutes": 206}	\N	2026-12-03 13:04:09.596025
203	movies	108	INSERT	\N	{"id": 108, "title": "Parasite", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/parasite.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Greed and class discrimination threaten the newly formed symbiotic relationship between the wealthy Park family and the destitute Kim clan.", "trailer_url": "https://example.com/trailers/parasite.mp4", "release_year": 2019, "duration_minutes": 132}	\N	2026-12-03 13:04:09.596025
204	movies	109	INSERT	\N	{"id": 109, "title": "Oldboy", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/oldboy.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "An ordinary man is kidnapped and imprisoned in a cell for 15 years without knowing why.", "trailer_url": "https://example.com/trailers/oldboy.mp4", "release_year": 2003, "duration_minutes": 120}	\N	2026-12-03 13:04:09.596025
205	movies	110	INSERT	\N	{"id": 110, "title": "Spirited Away", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/spiritedaway.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "During her family's move, a sullen girl wanders into a world ruled by gods, witches, and spirits.", "trailer_url": "https://example.com/trailers/spiritedaway.mp4", "release_year": 2001, "duration_minutes": 125}	\N	2026-12-03 13:04:09.596025
206	movies	111	INSERT	\N	{"id": 111, "title": "Howl's Moving Castle", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/howlsmovingcastle.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A young woman is cursed and enters the world of an eccentric wizard who may be her only hope of breaking the spell.", "trailer_url": "https://example.com/trailers/howlsmovingcastle.mp4", "release_year": 2004, "duration_minutes": 119}	\N	2026-12-03 13:04:09.596025
207	movies	112	INSERT	\N	{"id": 112, "title": "Grave of the Fireflies", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/graveofthefireflies.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Two siblings strive to survive in Japan during World War II.", "trailer_url": "https://example.com/trailers/graveofthefireflies.mp4", "release_year": 1988, "duration_minutes": 89}	\N	2026-12-03 13:04:09.596025
208	movies	113	INSERT	\N	{"id": 113, "title": "Princess Mononoke", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/princessmononoke.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "On a journey to find the cure for a Tatarigami curse, Ashitaka finds himself in the middle of a war between humans and forest gods.", "trailer_url": "https://example.com/trailers/princessmononoke.mp4", "release_year": 1997, "duration_minutes": 134}	\N	2026-12-03 13:04:09.596025
209	movies	114	INSERT	\N	{"id": 114, "title": "Your Name", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/yourname.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Two strangers find themselves linked in a bizarre yet profound way.", "trailer_url": "https://example.com/trailers/yourname.mp4", "release_year": 2016, "duration_minutes": 106}	\N	2026-12-03 13:04:09.596025
210	movies	115	INSERT	\N	{"id": 115, "title": "A Silent Voice", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/asilentvoice.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A young man is told he has only months to live and seeks redemption by trying to help a deaf girl he bullied.", "trailer_url": "https://example.com/trailers/asilentvoice.mp4", "release_year": 2016, "duration_minutes": 130}	\N	2026-12-03 13:04:09.596025
211	movies	116	INSERT	\N	{"id": 116, "title": "The Apartment", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/theapartment.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A corporate climber lets higher-ups use his apartment for affairs to get ahead, but complications arise when he falls for his boss's mistress.", "trailer_url": "https://example.com/trailers/theapartment.mp4", "release_year": 1960, "duration_minutes": 125}	\N	2026-12-03 13:04:09.596025
212	movies	117	INSERT	\N	{"id": 117, "title": "Some Like It Hot", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/somelikeithoT.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "After witnessing a mafia murder, two musicians hide by joining an all-girl orchestra.", "trailer_url": "https://example.com/trailers/somelikeithoT.mp4", "release_year": 1959, "duration_minutes": 120}	\N	2026-12-03 13:04:09.596025
213	movies	118	INSERT	\N	{"id": 118, "title": "It Happened One Night", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/ithappenedonenight.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "An heiress and a reporter share a cross-country adventure as she flees her wedding.", "trailer_url": "https://example.com/trailers/ithappenedonenight.mp4", "release_year": 1934, "duration_minutes": 105}	\N	2026-12-03 13:04:09.596025
214	movies	119	INSERT	\N	{"id": 119, "title": "Breakfast at Tiffany's", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/breakfastattiffanys.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A New York socialite befriends a lonely writer who lives in the same apartment building.", "trailer_url": "https://example.com/trailers/breakfastattiffanys.mp4", "release_year": 1961, "duration_minutes": 115}	\N	2026-12-03 13:04:09.596025
250	actors	8	INSERT	\N	{"id": 8, "name": "John Travolta", "image_url": "https://example.com/actors/john-travolta.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
215	movies	120	INSERT	\N	{"id": 120, "title": "Audrey Hepburn Film", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/audreyhepburn.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A princess and a reporter spend a magical night in Rome.", "trailer_url": "https://example.com/trailers/audreyhepburn.mp4", "release_year": 1954, "duration_minutes": 118}	\N	2026-12-03 13:04:09.596025
216	movies	121	INSERT	\N	{"id": 121, "title": "Singin' in the Rain", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/singinintrain2.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Two best friends and a chorus girl navigate the transition from silent film to talking pictures.", "trailer_url": "https://example.com/trailers/singinintrain2.mp4", "release_year": 1952, "duration_minutes": 103}	\N	2026-12-03 13:04:09.596025
217	movies	122	INSERT	\N	{"id": 122, "title": "The Sound of Music", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/thesoundofmusic.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A young woman leaves the convent to become a nanny to a large family and brings music and joy to their lives.", "trailer_url": "https://example.com/trailers/thesoundofmusic.mp4", "release_year": 1965, "duration_minutes": 174}	\N	2026-12-03 13:04:09.596025
218	movies	123	INSERT	\N	{"id": 123, "title": "My Fair Lady", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/myfairlady.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A linguistics professor bets his colleague that he can transform a flower girl into a duchess.", "trailer_url": "https://example.com/trailers/myfairlady.mp4", "release_year": 1964, "duration_minutes": 173}	\N	2026-12-03 13:04:09.596025
219	movies	124	INSERT	\N	{"id": 124, "title": "La Dolce Vita", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/ladolcevita.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A journalist and his friends experience the decadence of Rome in the 1950s.", "trailer_url": "https://example.com/trailers/ladolcevita.mp4", "release_year": 1960, "duration_minutes": 161}	\N	2026-12-03 13:04:09.596025
220	movies	125	INSERT	\N	{"id": 125, "title": "8.5", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/8half.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A acclaimed film director faces a creative crisis and retreats into fantasy and memories.", "trailer_url": "https://example.com/trailers/8half.mp4", "release_year": 1963, "duration_minutes": 138}	\N	2026-12-03 13:04:09.596025
221	movies	126	INSERT	\N	{"id": 126, "title": "The Leopard", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/theleopard.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "An aging nobleman navigates the political upheaval in Sicily during the 1860 unification of Italy.", "trailer_url": "https://example.com/trailers/theleopard.mp4", "release_year": 1963, "duration_minutes": 205}	\N	2026-12-03 13:04:09.596025
222	movies	127	INSERT	\N	{"id": 127, "title": "Hiroshima Mon Amour", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/hiroshimamonamour.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A French actress and a Japanese architect fall into an affair while she is in Japan filming a movie.", "trailer_url": "https://example.com/trailers/hiroshimamonamour.mp4", "release_year": 1959, "duration_minutes": 90}	\N	2026-12-03 13:04:09.596025
223	movies	128	INSERT	\N	{"id": 128, "title": "Breathless", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/breathless.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A small-time criminal flees from police while pursuing a beautiful American woman in Paris.", "trailer_url": "https://example.com/trailers/breathless.mp4", "release_year": 1960, "duration_minutes": 90}	\N	2026-12-03 13:04:09.596025
224	movies	129	INSERT	\N	{"id": 129, "title": "The 400 Blows", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/the400blows.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A neglected boy wanders the streets of Paris and faces the consequences of his behavior.", "trailer_url": "https://example.com/trailers/the400blows.mp4", "release_year": 1959, "duration_minutes": 99}	\N	2026-12-03 13:04:09.596025
225	movies	130	INSERT	\N	{"id": 130, "title": "Stalker", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/stalker.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A guide leads a writer and a scientist through a mysterious zone to find a room that grants wishes.", "trailer_url": "https://example.com/trailers/stalker.mp4", "release_year": 1979, "duration_minutes": 163}	\N	2026-12-03 13:04:09.596025
226	movies	131	INSERT	\N	{"id": 131, "title": "Mirror", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/mirror.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A man dying in his forties recalls his past, including memories from childhood and dreams.", "trailer_url": "https://example.com/trailers/mirror.mp4", "release_year": 1975, "duration_minutes": 105}	\N	2026-12-03 13:04:09.596025
227	movies	132	INSERT	\N	{"id": 132, "title": "Solaris", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/solaris.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A psychologist is sent to a space station orbiting a strange planet to investigate the mysterious disappearance of a crew member.", "trailer_url": "https://example.com/trailers/solaris.mp4", "release_year": 1972, "duration_minutes": 167}	\N	2026-12-03 13:04:09.596025
228	movies	133	INSERT	\N	{"id": 133, "title": "Come and See", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/comeandsee.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A young Soviet boy joins the partisans and experiences the horrors of World War II.", "trailer_url": "https://example.com/trailers/comeandsee.mp4", "release_year": 1985, "duration_minutes": 142}	\N	2026-12-03 13:04:09.596025
229	movies	134	INSERT	\N	{"id": 134, "title": "The Seventh Seal", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/theseventhseal.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A knight plays chess with Death during the Black Plague.", "trailer_url": "https://example.com/trailers/theseventhseal.mp4", "release_year": 1957, "duration_minutes": 96}	\N	2026-12-03 13:04:09.596025
230	movies	135	INSERT	\N	{"id": 135, "title": "Wild Strawberries", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/wildstrawberries.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "An elderly professor takes a final journey, reflecting on his life and human connections.", "trailer_url": "https://example.com/trailers/wildstrawberries.mp4", "release_year": 1957, "duration_minutes": 91}	\N	2026-12-03 13:04:09.596025
492	genres	9	INSERT	\N	{"id": 9, "name": "Film-Noir"}	\N	2026-12-03 13:04:09.674413
231	movies	136	INSERT	\N	{"id": 136, "title": "Persona", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/persona.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A nurse is assigned to care for a famous actress who has stopped speaking and lost the ability to communicate.", "trailer_url": "https://example.com/trailers/persona.mp4", "release_year": 1966, "duration_minutes": 83}	\N	2026-12-03 13:04:09.596025
232	movies	137	INSERT	\N	{"id": 137, "title": "Andrei Rublev", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/andreyrublev.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "The life and times of a legendary Russian icon painter during a tumultuous period in Russian history.", "trailer_url": "https://example.com/trailers/andreyrublev.mp4", "release_year": 1966, "duration_minutes": 205}	\N	2026-12-03 13:04:09.596025
233	movies	138	INSERT	\N	{"id": 138, "title": "Synecdoche, New York", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/synecdoche.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A theater director begins to construct a replica of New York inside a warehouse as his personal life collapses.", "trailer_url": "https://example.com/trailers/synecdoche.mp4", "release_year": 2008, "duration_minutes": 124}	\N	2026-12-03 13:04:09.596025
234	movies	139	INSERT	\N	{"id": 139, "title": "Mulholland Drive", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/mulhollanddrive.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "After a car accident, an aspiring actress befriends a woman who cannot remember her identity.", "trailer_url": "https://example.com/trailers/mulhollanddrive.mp4", "release_year": 2001, "duration_minutes": 147}	\N	2026-12-03 13:04:09.596025
235	movies	140	INSERT	\N	{"id": 140, "title": "Eternal Sunshine of the Spotless Mind", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/eternalsunshinespotlessmind.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A man learns about a procedure to erase memories of his ex-girlfriend and decides to undergo it.", "trailer_url": "https://example.com/trailers/eternalsunshinespotlessmind.mp4", "release_year": 2004, "duration_minutes": 108}	\N	2026-12-03 13:04:09.596025
236	movies	141	INSERT	\N	{"id": 141, "title": "Memento", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/memento.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A man with no short-term memory must tattoo clues on his body to find his wife's murderer.", "trailer_url": "https://example.com/trailers/memento.mp4", "release_year": 2000, "duration_minutes": 113}	\N	2026-12-03 13:04:09.596025
237	movies	142	INSERT	\N	{"id": 142, "title": "The Prestige", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/theprestige.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Two magicians engage in a battle of wits after a tragic accident during a stage performance.", "trailer_url": "https://example.com/trailers/theprestige.mp4", "release_year": 2006, "duration_minutes": 130}	\N	2026-12-03 13:04:09.596025
238	movies	143	INSERT	\N	{"id": 143, "title": "Requiem for a Dream", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/requiemforadream.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Four different people struggle with their addiction to drugs and other pursuits.", "trailer_url": "https://example.com/trailers/requiemforadream.mp4", "release_year": 2000, "duration_minutes": 102}	\N	2026-12-03 13:04:09.596025
239	movies	144	INSERT	\N	{"id": 144, "title": "Trainspotting", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/trainspotting.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Renton and his group of heroin-addicted friends struggle to escape the Edinburgh drug scene.", "trailer_url": "https://example.com/trailers/trainspotting.mp4", "release_year": 1996, "duration_minutes": 94}	\N	2026-12-03 13:04:09.596025
240	movies	145	INSERT	\N	{"id": 145, "title": "Boyhood", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/boyhood.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "Twelve years in the life of a boy are chronicled as his parents face the challenges of love and parenting.", "trailer_url": "https://example.com/trailers/boyhood.mp4", "release_year": 2014, "duration_minutes": 165}	\N	2026-12-03 13:04:09.596025
241	movies	146	INSERT	\N	{"id": 146, "title": "Birdman", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/birdman.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A washed-up actor attempts to revive his career by starring in a Broadway production.", "trailer_url": "https://example.com/trailers/birdman.mp4", "release_year": 2014, "duration_minutes": 119}	\N	2026-12-03 13:04:09.596025
242	movies	147	INSERT	\N	{"id": 147, "title": "Whiplash", "created_at": "2026-12-03T13:04:09.596025", "poster_url": "https://example.com/posters/whiplash.jpg", "updated_at": "2026-12-03T13:04:09.596025", "description": "A promising young drummer enrolls at a cut-throat music conservatory where his dreams of greatness are mentored by an instructor.", "trailer_url": "https://example.com/trailers/whiplash.mp4", "release_year": 2014, "duration_minutes": 107}	\N	2026-12-03 13:04:09.596025
243	actors	1	INSERT	\N	{"id": 1, "name": "Leonardo DiCaprio", "image_url": "https://example.com/actors/leonardo-dicaprio.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
244	actors	2	INSERT	\N	{"id": 2, "name": "Joseph Gordon-Levitt", "image_url": "https://example.com/actors/joseph-gordon-levitt.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
245	actors	3	INSERT	\N	{"id": 3, "name": "Christian Bale", "image_url": "https://example.com/actors/christian-bale.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
246	actors	4	INSERT	\N	{"id": 4, "name": "Heath Ledger", "image_url": "https://example.com/actors/heath-ledger.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
247	actors	5	INSERT	\N	{"id": 5, "name": "Matthew McConaughey", "image_url": "https://example.com/actors/matthew-mcconaughey.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
248	actors	6	INSERT	\N	{"id": 6, "name": "Keanu Reeves", "image_url": "https://example.com/actors/keanu-reeves.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
249	actors	7	INSERT	\N	{"id": 7, "name": "Laurence Fishburne", "image_url": "https://example.com/actors/laurence-fishburne.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
251	actors	9	INSERT	\N	{"id": 9, "name": "Samuel L. Jackson", "image_url": "https://example.com/actors/samuel-l-jackson.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
252	actors	10	INSERT	\N	{"id": 10, "name": "Tom Hanks", "image_url": "https://example.com/actors/tom-hanks.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
253	actors	11	INSERT	\N	{"id": 11, "name": "Gary Sinise", "image_url": "https://example.com/actors/gary-sinise.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
254	actors	12	INSERT	\N	{"id": 12, "name": "Morgan Freeman", "image_url": "https://example.com/actors/morgan-freeman.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
255	actors	13	INSERT	\N	{"id": 13, "name": "Tim Robbins", "image_url": "https://example.com/actors/tim-robbins.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
256	actors	14	INSERT	\N	{"id": 14, "name": "Marlon Brando", "image_url": "https://example.com/actors/marlon-brando.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
257	actors	15	INSERT	\N	{"id": 15, "name": "Al Pacino", "image_url": "https://example.com/actors/al-pacino.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
258	actors	16	INSERT	\N	{"id": 16, "name": "Robert Duvall", "image_url": "https://example.com/actors/robert-duvall.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
259	actors	17	INSERT	\N	{"id": 17, "name": "James Earl Jones", "image_url": "https://example.com/actors/james-earl-jones.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
260	actors	18	INSERT	\N	{"id": 18, "name": "Elijah Wood", "image_url": "https://example.com/actors/elijah-wood.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
261	actors	19	INSERT	\N	{"id": 19, "name": "Ian McKellen", "image_url": "https://example.com/actors/ian-mckellen.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
262	actors	20	INSERT	\N	{"id": 20, "name": "Viggo Mortensen", "image_url": "https://example.com/actors/viggo-mortensen.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
263	actors	21	INSERT	\N	{"id": 21, "name": "Sam Worthington", "image_url": "https://example.com/actors/sam-worthington.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
264	actors	22	INSERT	\N	{"id": 22, "name": "Zoe Saldana", "image_url": "https://example.com/actors/zoe-saldana.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
265	actors	23	INSERT	\N	{"id": 23, "name": "Kate Winslet", "image_url": "https://example.com/actors/kate-winslet.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
266	actors	24	INSERT	\N	{"id": 24, "name": "Billy Zane", "image_url": "https://example.com/actors/billy-zane.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
267	actors	25	INSERT	\N	{"id": 25, "name": "Robert Downey Jr.", "image_url": "https://example.com/actors/robert-downey-jr.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
268	actors	26	INSERT	\N	{"id": 26, "name": "Mark Ruffalo", "image_url": "https://example.com/actors/mark-ruffalo.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
269	actors	27	INSERT	\N	{"id": 27, "name": "Chris Evans", "image_url": "https://example.com/actors/chris-evans.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
270	actors	28	INSERT	\N	{"id": 28, "name": "Chris Hemsworth", "image_url": "https://example.com/actors/chris-hemsworth.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
271	actors	29	INSERT	\N	{"id": 29, "name": "Jeremy Renner", "image_url": "https://example.com/actors/jeremy-renner.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
272	actors	30	INSERT	\N	{"id": 30, "name": "Scarlett Johansson", "image_url": "https://example.com/actors/scarlett-johansson.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
273	actors	31	INSERT	\N	{"id": 31, "name": "Tom Hiddleston", "image_url": "https://example.com/actors/tom-hiddleston.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
274	actors	32	INSERT	\N	{"id": 32, "name": "Chadwick Boseman", "image_url": "https://example.com/actors/chadwick-boseman.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
275	actors	33	INSERT	\N	{"id": 33, "name": "Benedict Cumberbatch", "image_url": "https://example.com/actors/benedict-cumberbatch.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
276	actors	34	INSERT	\N	{"id": 34, "name": "Chris Pratt", "image_url": "https://example.com/actors/chris-pratt.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
277	actors	35	INSERT	\N	{"id": 35, "name": "Vin Diesel", "image_url": "https://example.com/actors/vin-diesel.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
278	actors	36	INSERT	\N	{"id": 36, "name": "Karen Gillan", "image_url": "https://example.com/actors/karen-gillan.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
279	actors	37	INSERT	\N	{"id": 37, "name": "Dave Bautista", "image_url": "https://example.com/actors/dave-bautista.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
280	actors	38	INSERT	\N	{"id": 38, "name": "Paul Rudd", "image_url": "https://example.com/actors/paul-rudd.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
281	actors	39	INSERT	\N	{"id": 39, "name": "Brie Larson", "image_url": "https://example.com/actors/brie-larson.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
282	actors	40	INSERT	\N	{"id": 40, "name": "Jude Law", "image_url": "https://example.com/actors/jude-law.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
283	actors	41	INSERT	\N	{"id": 41, "name": "Jason Momoa", "image_url": "https://example.com/actors/jason-momoa.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
284	actors	42	INSERT	\N	{"id": 42, "name": "Ezra Miller", "image_url": "https://example.com/actors/ezra-miller.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
285	actors	43	INSERT	\N	{"id": 43, "name": "Gal Gadot", "image_url": "https://example.com/actors/gal-gadot.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
286	actors	44	INSERT	\N	{"id": 44, "name": "Ben Affleck", "image_url": "https://example.com/actors/ben-affleck.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
287	actors	45	INSERT	\N	{"id": 45, "name": "Henry Cavill", "image_url": "https://example.com/actors/henry-cavill.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
288	actors	46	INSERT	\N	{"id": 46, "name": "Roy Scheider", "image_url": "https://example.com/actors/roy-scheider.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
289	actors	47	INSERT	\N	{"id": 47, "name": "Robert Shaw", "image_url": "https://example.com/actors/robert-shaw.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
290	actors	48	INSERT	\N	{"id": 48, "name": "Henry Thomas", "image_url": "https://example.com/actors/henry-thomas.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
291	actors	49	INSERT	\N	{"id": 49, "name": "Jeff Goldblum", "image_url": "https://example.com/actors/jeff-goldblum.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
292	actors	50	INSERT	\N	{"id": 50, "name": "Laura Dern", "image_url": "https://example.com/actors/laura-dern.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
293	actors	51	INSERT	\N	{"id": 51, "name": "James Spader", "image_url": "https://example.com/actors/james-spader.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
294	actors	52	INSERT	\N	{"id": 52, "name": "Paige O'Hara", "image_url": "https://example.com/actors/paige-ohara.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
295	actors	53	INSERT	\N	{"id": 53, "name": "Jodi Benson", "image_url": "https://example.com/actors/jodi-benson.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
296	actors	54	INSERT	\N	{"id": 54, "name": "Idina Menzel", "image_url": "https://example.com/actors/idina-menzel.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
297	actors	55	INSERT	\N	{"id": 55, "name": "Kristen Bell", "image_url": "https://example.com/actors/kristen-bell.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
298	actors	56	INSERT	\N	{"id": 56, "name": "Dwayne Johnson", "image_url": "https://example.com/actors/dwayne-johnson.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
299	actors	57	INSERT	\N	{"id": 57, "name": "Auli'i Cravalho", "image_url": "https://example.com/actors/auli-i-cravalho.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
300	actors	58	INSERT	\N	{"id": 58, "name": "Mandy Moore", "image_url": "https://example.com/actors/mandy-moore.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
301	actors	59	INSERT	\N	{"id": 59, "name": "Zachary Levi", "image_url": "https://example.com/actors/zachary-levi.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
302	actors	60	INSERT	\N	{"id": 60, "name": "Tim Allen", "image_url": "https://example.com/actors/tim-allen.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
303	actors	61	INSERT	\N	{"id": 61, "name": "Craig T. Nelson", "image_url": "https://example.com/actors/craig-t-nelson.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
304	actors	62	INSERT	\N	{"id": 62, "name": "Holly Hunter", "image_url": "https://example.com/actors/holly-hunter.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
305	actors	63	INSERT	\N	{"id": 63, "name": "John Ratzenberger", "image_url": "https://example.com/actors/john-ratzenberger.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
306	actors	64	INSERT	\N	{"id": 64, "name": "Patton Oswalt", "image_url": "https://example.com/actors/patton-oswalt.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
307	actors	65	INSERT	\N	{"id": 65, "name": "Lou Romano", "image_url": "https://example.com/actors/lou-romano.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
308	actors	66	INSERT	\N	{"id": 66, "name": "Ed Asner", "image_url": "https://example.com/actors/ed-asner.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
309	actors	67	INSERT	\N	{"id": 67, "name": "Christopher Plummer", "image_url": "https://example.com/actors/christopher-plummer.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
310	actors	68	INSERT	\N	{"id": 68, "name": "Mike Myers", "image_url": "https://example.com/actors/mike-myers.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
493	genres	10	INSERT	\N	{"id": 10, "name": "Horror"}	\N	2026-12-03 13:04:09.674413
311	actors	69	INSERT	\N	{"id": 69, "name": "Eddie Murphy", "image_url": "https://example.com/actors/eddie-murphy.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
312	actors	70	INSERT	\N	{"id": 70, "name": "Cameron Diaz", "image_url": "https://example.com/actors/cameron-diaz.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
313	actors	71	INSERT	\N	{"id": 71, "name": "Antonio Banderas", "image_url": "https://example.com/actors/antonio-banderas.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
314	actors	72	INSERT	\N	{"id": 72, "name": "Gene Wilder", "image_url": "https://example.com/actors/gene-wilder.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
315	actors	73	INSERT	\N	{"id": 73, "name": "Clint Eastwood", "image_url": "https://example.com/actors/clint-eastwood.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
316	actors	74	INSERT	\N	{"id": 74, "name": "Paul Newman", "image_url": "https://example.com/actors/paul-newman.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
317	actors	75	INSERT	\N	{"id": 75, "name": "Robert Redford", "image_url": "https://example.com/actors/robert-redford.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
318	actors	76	INSERT	\N	{"id": 76, "name": "Gary Cooper", "image_url": "https://example.com/actors/gary-cooper.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
319	actors	77	INSERT	\N	{"id": 77, "name": "John Wayne", "image_url": "https://example.com/actors/john-wayne.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
320	actors	78	INSERT	\N	{"id": 78, "name": "James Stewart", "image_url": "https://example.com/actors/james-stewart.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
321	actors	79	INSERT	\N	{"id": 79, "name": "Cary Grant", "image_url": "https://example.com/actors/cary-grant.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
322	actors	80	INSERT	\N	{"id": 80, "name": "Humphrey Bogart", "image_url": "https://example.com/actors/humphrey-bogart.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
323	actors	81	INSERT	\N	{"id": 81, "name": "Ingrid Bergman", "image_url": "https://example.com/actors/ingrid-bergman.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
324	actors	82	INSERT	\N	{"id": 82, "name": "Vivien Leigh", "image_url": "https://example.com/actors/vivien-leigh.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
325	actors	83	INSERT	\N	{"id": 83, "name": "Clark Gable", "image_url": "https://example.com/actors/clark-gable.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
326	actors	84	INSERT	\N	{"id": 84, "name": "Orson Welles", "image_url": "https://example.com/actors/orson-welles.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
327	actors	85	INSERT	\N	{"id": 85, "name": "James Mason", "image_url": "https://example.com/actors/james-mason.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
328	actors	86	INSERT	\N	{"id": 86, "name": "Kim Novak", "image_url": "https://example.com/actors/kim-novak.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
329	actors	87	INSERT	\N	{"id": 87, "name": "Anthony Perkins", "image_url": "https://example.com/actors/anthony-perkins.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
330	actors	88	INSERT	\N	{"id": 88, "name": "Janet Leigh", "image_url": "https://example.com/actors/janet-leigh.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
331	actors	89	INSERT	\N	{"id": 89, "name": "Grace Kelly", "image_url": "https://example.com/actors/grace-kelly.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
332	actors	90	INSERT	\N	{"id": 90, "name": "Jack Nicholson", "image_url": "https://example.com/actors/jack-nicholson.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
333	actors	91	INSERT	\N	{"id": 91, "name": "Faye Dunaway", "image_url": "https://example.com/actors/faye-dunaway.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
334	actors	92	INSERT	\N	{"id": 92, "name": "Sally Field", "image_url": "https://example.com/actors/sally-field.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
335	actors	93	INSERT	\N	{"id": 93, "name": "Arnold Schwarzenegger", "image_url": "https://example.com/actors/arnold-schwarzenegger.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
336	actors	94	INSERT	\N	{"id": 94, "name": "Linda Hamilton", "image_url": "https://example.com/actors/linda-hamilton.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
337	actors	95	INSERT	\N	{"id": 95, "name": "Edward Furlong", "image_url": "https://example.com/actors/edward-furlong.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
338	actors	96	INSERT	\N	{"id": 96, "name": "Sean Astin", "image_url": "https://example.com/actors/sean-astin.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
339	actors	97	INSERT	\N	{"id": 97, "name": "Dominic Monaghan", "image_url": "https://example.com/actors/dominic-monaghan.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
340	actors	98	INSERT	\N	{"id": 98, "name": "Billy Boyd", "image_url": "https://example.com/actors/billy-boyd.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
341	actors	99	INSERT	\N	{"id": 99, "name": "Giovanni Ribisi", "image_url": "https://example.com/actors/giovanni-ribisi.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
342	actors	100	INSERT	\N	{"id": 100, "name": "Michelle Yeoh", "image_url": "https://example.com/actors/michelle-yeoh.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
343	actors	101	INSERT	\N	{"id": 101, "name": "Matt Damon", "image_url": "https://example.com/actors/matt-damon.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
344	actors	102	INSERT	\N	{"id": 102, "name": "Edward Norton", "image_url": "https://example.com/actors/edward-norton.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
345	actors	103	INSERT	\N	{"id": 103, "name": "Daniel Radcliffe", "image_url": "https://example.com/actors/daniel-radcliffe.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
346	actors	104	INSERT	\N	{"id": 104, "name": "Toby Maguire", "image_url": "https://example.com/actors/toby-maguire.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
347	actors	105	INSERT	\N	{"id": 105, "name": "Kirsten Dunst", "image_url": "https://example.com/actors/kirsten-dunst.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
348	actors	106	INSERT	\N	{"id": 106, "name": "Andrew Garfield", "image_url": "https://example.com/actors/andrew-garfield.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
349	actors	107	INSERT	\N	{"id": 107, "name": "Emma Stone", "image_url": "https://example.com/actors/emma-stone.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
350	actors	108	INSERT	\N	{"id": 108, "name": "Tom Holland", "image_url": "https://example.com/actors/tom-holland.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
351	actors	109	INSERT	\N	{"id": 109, "name": "Michael B. Jordan", "image_url": "https://example.com/actors/michael-b-jordan.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
352	actors	110	INSERT	\N	{"id": 110, "name": "Letitia Wright", "image_url": "https://example.com/actors/letitia-wright.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
353	actors	111	INSERT	\N	{"id": 111, "name": "Mahershala Ali", "image_url": "https://example.com/actors/mahershala-ali.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
354	actors	112	INSERT	\N	{"id": 112, "name": "Lupita Nyongo", "image_url": "https://example.com/actors/lupita-nyongo.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
355	actors	113	INSERT	\N	{"id": 113, "name": "Oscar Isaac", "image_url": "https://example.com/actors/oscar-isaac.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
356	actors	114	INSERT	\N	{"id": 114, "name": "Rachel McAdams", "image_url": "https://example.com/actors/rachel-mcadams.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
357	actors	115	INSERT	\N	{"id": 115, "name": "Chiwetel Ejiofor", "image_url": "https://example.com/actors/chiwetel-ejiofor.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
358	actors	116	INSERT	\N	{"id": 116, "name": "Ryan Gosling", "image_url": "https://example.com/actors/ryan-gosling.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
359	actors	117	INSERT	\N	{"id": 117, "name": "Margot Robbie", "image_url": "https://example.com/actors/margot-robbie.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
360	actors	118	INSERT	\N	{"id": 118, "name": "Timothee Chalamet", "image_url": "https://example.com/actors/timothee-chalamet.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
361	actors	119	INSERT	\N	{"id": 119, "name": "Cillian Murphy", "image_url": "https://example.com/actors/cillian-murphy.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
362	actors	120	INSERT	\N	{"id": 120, "name": "Robert Pattinson", "image_url": "https://example.com/actors/robert-pattinson.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
363	actors	121	INSERT	\N	{"id": 121, "name": "Adam Driver", "image_url": "https://example.com/actors/adam-driver.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
364	actors	122	INSERT	\N	{"id": 122, "name": "Song Kang-ho", "image_url": "https://example.com/actors/song-kang-ho.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
365	actors	123	INSERT	\N	{"id": 123, "name": "Lee Sun-kyun", "image_url": "https://example.com/actors/lee-sun-kyun.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
366	actors	124	INSERT	\N	{"id": 124, "name": "Ha-joon Cho", "image_url": "https://example.com/actors/ha-joon-cho.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
367	actors	125	INSERT	\N	{"id": 125, "name": "Juno Temple", "image_url": "https://example.com/actors/juno-temple.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
368	actors	126	INSERT	\N	{"id": 126, "name": "Daisy Ridley", "image_url": "https://example.com/actors/daisy-ridley.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
369	actors	127	INSERT	\N	{"id": 127, "name": "John Boyega", "image_url": "https://example.com/actors/john-boyega.jpg", "created_at": "2026-12-03T13:04:09.622345", "updated_at": "2026-12-03T13:04:09.622345"}	\N	2026-12-03 13:04:09.622345
370	creators	1	INSERT	\N	{"id": 1, "name": "Christopher Nolan", "image_url": "https://example.com/creators/christopher-nolan.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
371	creators	2	INSERT	\N	{"id": 2, "name": "Lana Wachowski", "image_url": "https://example.com/creators/lana-wachowski.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
372	creators	3	INSERT	\N	{"id": 3, "name": "Lilly Wachowski", "image_url": "https://example.com/creators/lilly-wachowski.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
373	creators	4	INSERT	\N	{"id": 4, "name": "Quentin Tarantino", "image_url": "https://example.com/creators/quentin-tarantino.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
374	creators	5	INSERT	\N	{"id": 5, "name": "Frank Capra", "image_url": "https://example.com/creators/frank-capra.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
375	creators	6	INSERT	\N	{"id": 6, "name": "Steven Spielberg", "image_url": "https://example.com/creators/steven-spielberg.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
376	creators	7	INSERT	\N	{"id": 7, "name": "James Cameron", "image_url": "https://example.com/creators/james-cameron.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
377	creators	8	INSERT	\N	{"id": 8, "name": "Peter Jackson", "image_url": "https://example.com/creators/peter-jackson.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
378	creators	9	INSERT	\N	{"id": 9, "name": "Joss Whedon", "image_url": "https://example.com/creators/joss-whedon.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
379	creators	10	INSERT	\N	{"id": 10, "name": "Tony Scott", "image_url": "https://example.com/creators/tony-scott.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
380	creators	11	INSERT	\N	{"id": 11, "name": "Ridley Scott", "image_url": "https://example.com/creators/ridley-scott.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
381	creators	12	INSERT	\N	{"id": 12, "name": "Zack Snyder", "image_url": "https://example.com/creators/zack-snyder.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
382	creators	13	INSERT	\N	{"id": 13, "name": "James Gunn", "image_url": "https://example.com/creators/james-gunn.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
383	creators	14	INSERT	\N	{"id": 14, "name": "Ryan Coogler", "image_url": "https://example.com/creators/ryan-coogler.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
384	creators	15	INSERT	\N	{"id": 15, "name": "Scott Derrickson", "image_url": "https://example.com/creators/scott-derrickson.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
385	creators	16	INSERT	\N	{"id": 16, "name": "Taika Waititi", "image_url": "https://example.com/creators/taika-waititi.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
386	creators	17	INSERT	\N	{"id": 17, "name": "Jon Watts", "image_url": "https://example.com/creators/jon-watts.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
387	creators	18	INSERT	\N	{"id": 18, "name": "Anthony Russo", "image_url": "https://example.com/creators/anthony-russo.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
388	creators	19	INSERT	\N	{"id": 19, "name": "Joe Russo", "image_url": "https://example.com/creators/joe-russo.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
389	creators	20	INSERT	\N	{"id": 20, "name": "Patty Jenkins", "image_url": "https://example.com/creators/patty-jenkins.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
390	creators	21	INSERT	\N	{"id": 21, "name": "James Wan", "image_url": "https://example.com/creators/james-wan.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
391	creators	22	INSERT	\N	{"id": 22, "name": "Andres Muschietti", "image_url": "https://example.com/creators/andres-muschietti.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
392	creators	23	INSERT	\N	{"id": 23, "name": "Francis Ford Coppola", "image_url": "https://example.com/creators/francis-ford-coppola.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
393	creators	24	INSERT	\N	{"id": 24, "name": "Martin Scorsese", "image_url": "https://example.com/creators/martin-scorsese.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
394	creators	25	INSERT	\N	{"id": 25, "name": "Stanley Kubrick", "image_url": "https://example.com/creators/stanley-kubrick.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
395	creators	26	INSERT	\N	{"id": 26, "name": "David Lynch", "image_url": "https://example.com/creators/david-lynch.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
396	creators	27	INSERT	\N	{"id": 27, "name": "Guillermo del Toro", "image_url": "https://example.com/creators/guillermo-del-toro.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
397	creators	28	INSERT	\N	{"id": 28, "name": "Denis Villeneuve", "image_url": "https://example.com/creators/denis-villeneuve.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
398	creators	29	INSERT	\N	{"id": 29, "name": "Paul Thomas Anderson", "image_url": "https://example.com/creators/paul-thomas-anderson.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
399	creators	30	INSERT	\N	{"id": 30, "name": "David Fincher", "image_url": "https://example.com/creators/david-fincher.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
494	genres	11	INSERT	\N	{"id": 11, "name": "Musical"}	\N	2026-12-03 13:04:09.674413
400	creators	31	INSERT	\N	{"id": 31, "name": "Alfred Hitchcock", "image_url": "https://example.com/creators/alfred-hitchcock.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
401	creators	32	INSERT	\N	{"id": 32, "name": "Orson Welles", "image_url": "https://example.com/creators/orson-welles.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
402	creators	33	INSERT	\N	{"id": 33, "name": "Stanley Donen", "image_url": "https://example.com/creators/stanley-donen.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
403	creators	34	INSERT	\N	{"id": 34, "name": "John Ford", "image_url": "https://example.com/creators/john-ford.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
404	creators	35	INSERT	\N	{"id": 35, "name": "Howard Hawks", "image_url": "https://example.com/creators/howard-hawks.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
405	creators	36	INSERT	\N	{"id": 36, "name": "John Huston", "image_url": "https://example.com/creators/john-huston.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
406	creators	37	INSERT	\N	{"id": 37, "name": "Michael Curtiz", "image_url": "https://example.com/creators/michael-curtiz.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
407	creators	38	INSERT	\N	{"id": 38, "name": "Billy Wilder", "image_url": "https://example.com/creators/billy-wilder.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
408	creators	39	INSERT	\N	{"id": 39, "name": "William Wyler", "image_url": "https://example.com/creators/william-wyler.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
409	creators	40	INSERT	\N	{"id": 40, "name": "Milos Forman", "image_url": "https://example.com/creators/milos-forman.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
410	creators	41	INSERT	\N	{"id": 41, "name": "Richard Linklater", "image_url": "https://example.com/creators/richard-linklater.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
411	creators	42	INSERT	\N	{"id": 42, "name": "Darren Aronofsky", "image_url": "https://example.com/creators/darren-aronofsky.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
412	creators	43	INSERT	\N	{"id": 43, "name": "Wes Anderson", "image_url": "https://example.com/creators/wes-anderson.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
413	creators	44	INSERT	\N	{"id": 44, "name": "Spike Lee", "image_url": "https://example.com/creators/spike-lee.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
414	creators	45	INSERT	\N	{"id": 45, "name": "Barry Jenkins", "image_url": "https://example.com/creators/barry-jenkins.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
415	creators	46	INSERT	\N	{"id": 46, "name": "Bong Joon-ho", "image_url": "https://example.com/creators/bong-joon-ho.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
416	creators	47	INSERT	\N	{"id": 47, "name": "Hirokazu Koreeda", "image_url": "https://example.com/creators/hirokazu-koreeda.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
417	creators	48	INSERT	\N	{"id": 48, "name": "Ron Howard", "image_url": "https://example.com/creators/ron-howard.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
418	creators	49	INSERT	\N	{"id": 49, "name": "Brad Bird", "image_url": "https://example.com/creators/brad-bird.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
419	creators	50	INSERT	\N	{"id": 50, "name": "Andrew Stanton", "image_url": "https://example.com/creators/andrew-stanton.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
420	creators	51	INSERT	\N	{"id": 51, "name": "John Lasseter", "image_url": "https://example.com/creators/john-lasseter.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
421	creators	52	INSERT	\N	{"id": 52, "name": "Pete Docter", "image_url": "https://example.com/creators/pete-docter.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
422	creators	53	INSERT	\N	{"id": 53, "name": "Walt Disney", "image_url": "https://example.com/creators/walt-disney.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
423	creators	54	INSERT	\N	{"id": 54, "name": "Byron Howard", "image_url": "https://example.com/creators/byron-howard.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
424	creators	55	INSERT	\N	{"id": 55, "name": "Chris Buck", "image_url": "https://example.com/creators/chris-buck.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
425	creators	56	INSERT	\N	{"id": 56, "name": "Ron Clements", "image_url": "https://example.com/creators/ron-clements.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
426	creators	57	INSERT	\N	{"id": 57, "name": "John Musker", "image_url": "https://example.com/creators/john-musker.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
427	creators	58	INSERT	\N	{"id": 58, "name": "Nathan Greno", "image_url": "https://example.com/creators/nathan-greno.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
428	creators	59	INSERT	\N	{"id": 59, "name": "Andrew Adamson", "image_url": "https://example.com/creators/andrew-adamson.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
495	genres	12	INSERT	\N	{"id": 12, "name": "Mystery"}	\N	2026-12-03 13:04:09.674413
429	creators	60	INSERT	\N	{"id": 60, "name": "Victor Fleming", "image_url": "https://example.com/creators/victor-fleming.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
430	creators	61	INSERT	\N	{"id": 61, "name": "Jay Roach", "image_url": "https://example.com/creators/jay-roach.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
431	creators	62	INSERT	\N	{"id": 62, "name": "Mike Newell", "image_url": "https://example.com/creators/mike-newell.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
432	creators	63	INSERT	\N	{"id": 63, "name": "Wolfgang Petersen", "image_url": "https://example.com/creators/wolfgang-petersen.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
433	creators	64	INSERT	\N	{"id": 64, "name": "Barry Sonnenfeld", "image_url": "https://example.com/creators/barry-sonnenfeld.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
434	creators	65	INSERT	\N	{"id": 65, "name": "Simon West", "image_url": "https://example.com/creators/simon-west.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
435	creators	66	INSERT	\N	{"id": 66, "name": "John McTiernan", "image_url": "https://example.com/creators/john-mctiernan.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
436	creators	67	INSERT	\N	{"id": 67, "name": "James Mangold", "image_url": "https://example.com/creators/james-mangold.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
437	creators	68	INSERT	\N	{"id": 68, "name": "Paul W.S. Anderson", "image_url": "https://example.com/creators/paul-anderson.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
438	creators	69	INSERT	\N	{"id": 69, "name": "Doug Liman", "image_url": "https://example.com/creators/doug-liman.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
439	creators	70	INSERT	\N	{"id": 70, "name": "Guy Ritchie", "image_url": "https://example.com/creators/guy-ritchie.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
440	creators	71	INSERT	\N	{"id": 71, "name": "Matthew Vaughn", "image_url": "https://example.com/creators/matthew-vaughn.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
441	creators	72	INSERT	\N	{"id": 72, "name": "Rupert Wyatt", "image_url": "https://example.com/creators/rupert-wyatt.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
442	creators	73	INSERT	\N	{"id": 73, "name": "Joe Johnston", "image_url": "https://example.com/creators/joe-johnston.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
443	creators	74	INSERT	\N	{"id": 74, "name": "Jon Favreau", "image_url": "https://example.com/creators/jon-favreau.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
444	creators	75	INSERT	\N	{"id": 75, "name": "Phil Lord", "image_url": "https://example.com/creators/phil-lord.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
445	creators	76	INSERT	\N	{"id": 76, "name": "Christopher Miller", "image_url": "https://example.com/creators/christopher-miller.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
446	creators	77	INSERT	\N	{"id": 77, "name": "Mike Mitchell", "image_url": "https://example.com/creators/mike-mitchell.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
447	creators	78	INSERT	\N	{"id": 78, "name": "Rawson Marshall Thurber", "image_url": "https://example.com/creators/rawson-thurber.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
448	creators	79	INSERT	\N	{"id": 79, "name": "Jake Kasdan", "image_url": "https://example.com/creators/jake-kasdan.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
449	creators	80	INSERT	\N	{"id": 80, "name": "Lexi Alexander", "image_url": "https://example.com/creators/lexi-alexander.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
450	creators	81	INSERT	\N	{"id": 81, "name": "Jonathan Liebesman", "image_url": "https://example.com/creators/jonathan-liebesman.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
451	creators	82	INSERT	\N	{"id": 82, "name": "Kevin Feige", "image_url": "https://example.com/creators/kevin-feige.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
452	creators	83	INSERT	\N	{"id": 83, "name": "Avi Arad", "image_url": "https://example.com/creators/avi-arad.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
453	creators	84	INSERT	\N	{"id": 84, "name": "Jerry Bruckheimer", "image_url": "https://example.com/creators/jerry-bruckheimer.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
454	creators	85	INSERT	\N	{"id": 85, "name": "Michael Bay", "image_url": "https://example.com/creators/michael-bay.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
455	creators	86	INSERT	\N	{"id": 86, "name": "Luc Besson", "image_url": "https://example.com/creators/luc-besson.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
456	creators	87	INSERT	\N	{"id": 87, "name": "Antoine Fuqua", "image_url": "https://example.com/creators/antoine-fuqua.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
457	creators	88	INSERT	\N	{"id": 88, "name": "M. Night Shyamalan", "image_url": "https://example.com/creators/m-night-shyamalan.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
496	genres	13	INSERT	\N	{"id": 13, "name": "Romance"}	\N	2026-12-03 13:04:09.674413
458	creators	89	INSERT	\N	{"id": 89, "name": "Gore Verbinski", "image_url": "https://example.com/creators/gore-verbinski.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
459	creators	90	INSERT	\N	{"id": 90, "name": "John Carpenter", "image_url": "https://example.com/creators/john-carpenter.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
460	creators	91	INSERT	\N	{"id": 91, "name": "Hayao Miyazaki", "image_url": "https://example.com/creators/hayao-miyazaki.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
461	creators	92	INSERT	\N	{"id": 92, "name": "Isao Takahata", "image_url": "https://example.com/creators/isao-takahata.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
462	creators	93	INSERT	\N	{"id": 93, "name": "Satoshi Kon", "image_url": "https://example.com/creators/satoshi-kon.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
463	creators	94	INSERT	\N	{"id": 94, "name": "Makoto Shinkai", "image_url": "https://example.com/creators/makoto-shinkai.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
464	creators	95	INSERT	\N	{"id": 95, "name": "Mamoru Hosoda", "image_url": "https://example.com/creators/mamoru-hosoda.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
465	creators	96	INSERT	\N	{"id": 96, "name": "Yoshiaki Kawajiri", "image_url": "https://example.com/creators/yoshiaki-kawajiri.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
466	creators	97	INSERT	\N	{"id": 97, "name": "Masaki Yuasa", "image_url": "https://example.com/creators/masaki-yuasa.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
467	creators	98	INSERT	\N	{"id": 98, "name": "Kunihiko Ikuhara", "image_url": "https://example.com/creators/kunihiko-ikuhara.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
468	creators	99	INSERT	\N	{"id": 99, "name": "Tomoe Shinohara", "image_url": "https://example.com/creators/tomoe-shinohara.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
469	creators	100	INSERT	\N	{"id": 100, "name": "Paolo Sorrentino", "image_url": "https://example.com/creators/paolo-sorrentino.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
470	creators	101	INSERT	\N	{"id": 101, "name": "Luca Guadagnino", "image_url": "https://example.com/creators/luca-guadagnino.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
471	creators	102	INSERT	\N	{"id": 102, "name": "Jafar Panahi", "image_url": "https://example.com/creators/jafar-panahi.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
472	creators	103	INSERT	\N	{"id": 103, "name": "Asghar Farhadi", "image_url": "https://example.com/creators/asghar-farhadi.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
473	creators	104	INSERT	\N	{"id": 104, "name": "Yorgos Lanthimos", "image_url": "https://example.com/creators/yorgos-lanthimos.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
474	creators	105	INSERT	\N	{"id": 105, "name": "Brady Corbet", "image_url": "https://example.com/creators/brady-corbet.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
475	creators	106	INSERT	\N	{"id": 106, "name": "Karyn Kusama", "image_url": "https://example.com/creators/karyn-kusama.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
476	creators	107	INSERT	\N	{"id": 107, "name": "Ari Aster", "image_url": "https://example.com/creators/ari-aster.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
477	creators	108	INSERT	\N	{"id": 108, "name": "Alex Garland", "image_url": "https://example.com/creators/alex-garland.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
478	creators	109	INSERT	\N	{"id": 109, "name": "Robert Eggers", "image_url": "https://example.com/creators/robert-eggers.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
479	creators	110	INSERT	\N	{"id": 110, "name": "Jeremy Saulnier", "image_url": "https://example.com/creators/jeremy-saulnier.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
480	creators	111	INSERT	\N	{"id": 111, "name": "Ana Lily Amirpour", "image_url": "https://example.com/creators/ana-lily-amirpour.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
481	creators	112	INSERT	\N	{"id": 112, "name": "Kelly Reichardt", "image_url": "https://example.com/creators/kelly-reichardt.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
482	creators	113	INSERT	\N	{"id": 113, "name": "Lynne Ramsay", "image_url": "https://example.com/creators/lynne-ramsay.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
483	creators	114	INSERT	\N	{"id": 114, "name": "S. Craig Zahler", "image_url": "https://example.com/creators/s-craig-zahler.jpg", "created_at": "2026-12-03T13:04:09.651211", "updated_at": "2026-12-03T13:04:09.651211"}	\N	2026-12-03 13:04:09.651211
484	genres	1	INSERT	\N	{"id": 1, "name": "Action"}	\N	2026-12-03 13:04:09.674413
485	genres	2	INSERT	\N	{"id": 2, "name": "Adventure"}	\N	2026-12-03 13:04:09.674413
486	genres	3	INSERT	\N	{"id": 3, "name": "Animation"}	\N	2026-12-03 13:04:09.674413
487	genres	4	INSERT	\N	{"id": 4, "name": "Comedy"}	\N	2026-12-03 13:04:09.674413
488	genres	5	INSERT	\N	{"id": 5, "name": "Crime"}	\N	2026-12-03 13:04:09.674413
489	genres	6	INSERT	\N	{"id": 6, "name": "Drama"}	\N	2026-12-03 13:04:09.674413
490	genres	7	INSERT	\N	{"id": 7, "name": "Family"}	\N	2026-12-03 13:04:09.674413
491	genres	8	INSERT	\N	{"id": 8, "name": "Fantasy"}	\N	2026-12-03 13:04:09.674413
502	genres	19	INSERT	\N	{"id": 19, "name": "Biography"}	\N	2026-12-03 13:04:09.674413
503	genres	20	INSERT	\N	{"id": 20, "name": "Documentary"}	\N	2026-12-03 13:04:09.674413
504	genres	21	INSERT	\N	{"id": 21, "name": "History"}	\N	2026-12-03 13:04:09.674413
505	genres	22	INSERT	\N	{"id": 22, "name": "Sport"}	\N	2026-12-03 13:04:09.674413
506	genres	23	INSERT	\N	{"id": 23, "name": "Psychological"}	\N	2026-12-03 13:04:09.674413
507	genres	24	INSERT	\N	{"id": 24, "name": "Experimental"}	\N	2026-12-03 13:04:09.674413
508	genres	25	INSERT	\N	{"id": 25, "name": "Surreal"}	\N	2026-12-03 13:04:09.674413
509	genres	26	INSERT	\N	{"id": 26, "name": "Indie"}	\N	2026-12-03 13:04:09.674413
510	genres	27	INSERT	\N	{"id": 27, "name": "Art House"}	\N	2026-12-03 13:04:09.674413
511	genres	28	INSERT	\N	{"id": 28, "name": "Noir"}	\N	2026-12-03 13:04:09.674413
512	genres	29	INSERT	\N	{"id": 29, "name": "Epic"}	\N	2026-12-03 13:04:09.674413
513	genres	30	INSERT	\N	{"id": 30, "name": "Romance Drama"}	\N	2026-12-03 13:04:09.674413
514	genres	31	INSERT	\N	{"id": 31, "name": "Dark Comedy"}	\N	2026-12-03 13:04:09.674413
515	genres	32	INSERT	\N	{"id": 32, "name": "Period Piece"}	\N	2026-12-03 13:04:09.674413
516	subscription_plans	1	INSERT	\N	{"id": 1, "name": "Free", "price": 0.00, "created_at": "2026-12-03T13:04:09.768901", "updated_at": "2026-12-03T13:04:09.768901", "duration_days": 30}	\N	2026-12-03 13:04:09.768901
517	subscription_plans	2	INSERT	\N	{"id": 2, "name": "Monthly", "price": 9.99, "created_at": "2026-12-03T13:04:09.768901", "updated_at": "2026-12-03T13:04:09.768901", "duration_days": 30}	\N	2026-12-03 13:04:09.768901
518	subscription_plans	3	INSERT	\N	{"id": 3, "name": "Yearly", "price": 99.99, "created_at": "2026-12-03T13:04:09.768901", "updated_at": "2026-12-03T13:04:09.768901", "duration_days": 365}	\N	2026-12-03 13:04:09.768901
519	watchlists	1	INSERT	\N	{"id": 1, "name": "Watch Soon", "user_id": 1, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
520	watchlists	2	INSERT	\N	{"id": 2, "name": "Favorites", "user_id": 1, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
521	watchlists	3	INSERT	\N	{"id": 3, "name": "Weekend Movies", "user_id": 1, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
522	watchlists	4	INSERT	\N	{"id": 4, "name": "My Favorites", "user_id": 2, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
523	watchlists	5	INSERT	\N	{"id": 5, "name": "To Watch", "user_id": 2, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
524	watchlists	6	INSERT	\N	{"id": 6, "name": "Movies for Later", "user_id": 3, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
525	watchlists	7	INSERT	\N	{"id": 7, "name": "Classics", "user_id": 3, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
526	watchlists	8	INSERT	\N	{"id": 8, "name": "Action Packed", "user_id": 4, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
527	watchlists	9	INSERT	\N	{"id": 9, "name": "Must See", "user_id": 4, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
528	watchlists	10	INSERT	\N	{"id": 10, "name": "Drama Collection", "user_id": 5, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
529	watchlists	11	INSERT	\N	{"id": 11, "name": "Sci-Fi Adventures", "user_id": 5, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
530	watchlists	12	INSERT	\N	{"id": 12, "name": "Animated Gems", "user_id": 6, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
531	watchlists	13	INSERT	\N	{"id": 13, "name": "Family Night", "user_id": 6, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
532	watchlists	14	INSERT	\N	{"id": 14, "name": "Thriller Corner", "user_id": 7, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
533	watchlists	15	INSERT	\N	{"id": 15, "name": "Revisit Soon", "user_id": 7, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
534	watchlists	16	INSERT	\N	{"id": 16, "name": "Masterpieces", "user_id": 8, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
535	watchlists	17	INSERT	\N	{"id": 17, "name": "Comedy Gold", "user_id": 8, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
536	watchlists	18	INSERT	\N	{"id": 18, "name": "Award Winners", "user_id": 9, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
537	watchlists	19	INSERT	\N	{"id": 19, "name": "Hidden Gems", "user_id": 9, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
538	watchlists	20	INSERT	\N	{"id": 20, "name": "Adventure Time", "user_id": 10, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
539	watchlists	21	INSERT	\N	{"id": 21, "name": "Fantasy Worlds", "user_id": 10, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
540	watchlists	22	INSERT	\N	{"id": 22, "name": "Crime Stories", "user_id": 10, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
541	watchlists	23	INSERT	\N	{"id": 23, "name": "Romantic Films", "user_id": 11, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
542	watchlists	24	INSERT	\N	{"id": 24, "name": "Historical Dramas", "user_id": 11, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
543	watchlists	25	INSERT	\N	{"id": 25, "name": "Indie Films", "user_id": 12, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
544	watchlists	26	INSERT	\N	{"id": 26, "name": "Art House Collection", "user_id": 12, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
545	watchlists	27	INSERT	\N	{"id": 27, "name": "Recently Watched", "user_id": 13, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
546	watchlists	28	INSERT	\N	{"id": 28, "name": "Bucket List", "user_id": 13, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
547	watchlists	29	INSERT	\N	{"id": 29, "name": "Director's Cut", "user_id": 14, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
548	watchlists	30	INSERT	\N	{"id": 30, "name": "Epic Sagas", "user_id": 14, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
549	watchlists	31	INSERT	\N	{"id": 31, "name": "Psychological Thrillers", "user_id": 15, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
550	watchlists	32	INSERT	\N	{"id": 32, "name": "Modern Cinema", "user_id": 15, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
551	watchlists	33	INSERT	\N	{"id": 33, "name": "Classic Hollywood", "user_id": 16, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
552	watchlists	34	INSERT	\N	{"id": 34, "name": "International Cinema", "user_id": 16, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
553	watchlists	35	INSERT	\N	{"id": 35, "name": "Cult Classics", "user_id": 17, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
554	watchlists	36	INSERT	\N	{"id": 36, "name": "Animation Studios", "user_id": 17, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
555	watchlists	37	INSERT	\N	{"id": 37, "name": "Oscar Contenders", "user_id": 18, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
556	watchlists	38	INSERT	\N	{"id": 38, "name": "Underrated Gems", "user_id": 18, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
557	watchlists	39	INSERT	\N	{"id": 39, "name": "Comedy Nights", "user_id": 19, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
558	watchlists	40	INSERT	\N	{"id": 40, "name": "Sci-Fi Concepts", "user_id": 19, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
559	watchlists	41	INSERT	\N	{"id": 41, "name": "Adventure Calls", "user_id": 20, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
560	watchlists	42	INSERT	\N	{"id": 42, "name": "Feel Good Movies", "user_id": 20, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
561	watchlists	43	INSERT	\N	{"id": 43, "name": "Dark Films", "user_id": 21, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
562	watchlists	44	INSERT	\N	{"id": 44, "name": "Watched Favorites", "user_id": 21, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
563	watchlists	45	INSERT	\N	{"id": 45, "name": "To Watch List", "user_id": 22, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
564	watchlists	46	INSERT	\N	{"id": 46, "name": "Rewatchable", "user_id": 22, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
565	watchlists	47	INSERT	\N	{"id": 47, "name": "Movie Marathon", "user_id": 23, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
566	watchlists	48	INSERT	\N	{"id": 48, "name": "Date Night", "user_id": 23, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
567	watchlists	49	INSERT	\N	{"id": 49, "name": "Action Heroes", "user_id": 24, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
568	watchlists	50	INSERT	\N	{"id": 50, "name": "Suspenseful Tales", "user_id": 24, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
569	watchlists	51	INSERT	\N	{"id": 51, "name": "Artistic Vision", "user_id": 25, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
570	watchlists	52	INSERT	\N	{"id": 52, "name": "Drama Heavy", "user_id": 25, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
571	watchlists	53	INSERT	\N	{"id": 53, "name": "Blockbuster Collection", "user_id": 26, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
572	watchlists	54	INSERT	\N	{"id": 54, "name": "Underground Films", "user_id": 26, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
573	watchlists	55	INSERT	\N	{"id": 55, "name": "Animation Nights", "user_id": 27, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
574	watchlists	56	INSERT	\N	{"id": 56, "name": "Fantasy Epics", "user_id": 27, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
575	watchlists	57	INSERT	\N	{"id": 57, "name": "Crime Thrillers", "user_id": 28, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
576	watchlists	58	INSERT	\N	{"id": 58, "name": "Mystery Solving", "user_id": 28, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
577	watchlists	59	INSERT	\N	{"id": 59, "name": "Romance Vibes", "user_id": 29, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
578	watchlists	60	INSERT	\N	{"id": 60, "name": "Historical Events", "user_id": 29, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
579	watchlists	61	INSERT	\N	{"id": 61, "name": "Indie Darlings", "user_id": 30, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
580	watchlists	62	INSERT	\N	{"id": 62, "name": "Experimental Works", "user_id": 30, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
581	watchlists	63	INSERT	\N	{"id": 63, "name": "Prestige Films", "user_id": 31, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
582	watchlists	64	INSERT	\N	{"id": 64, "name": "Contemporary Hits", "user_id": 31, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
583	watchlists	65	INSERT	\N	{"id": 65, "name": "Watched & Loved", "user_id": 32, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
584	watchlists	66	INSERT	\N	{"id": 66, "name": "Upcoming Releases", "user_id": 32, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
585	watchlists	67	INSERT	\N	{"id": 67, "name": "Director Showcase", "user_id": 33, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
586	watchlists	68	INSERT	\N	{"id": 68, "name": "Cinematic Gold", "user_id": 33, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
587	watchlists	69	INSERT	\N	{"id": 69, "name": "Actor Performances", "user_id": 34, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
588	watchlists	70	INSERT	\N	{"id": 70, "name": "Screenwriter Magic", "user_id": 34, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
589	watchlists	71	INSERT	\N	{"id": 71, "name": "Visual Spectacles", "user_id": 35, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
590	watchlists	72	INSERT	\N	{"id": 72, "name": "Story Driven", "user_id": 35, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
591	watchlists	73	INSERT	\N	{"id": 73, "name": "Platform Picks", "user_id": 36, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
592	watchlists	74	INSERT	\N	{"id": 74, "name": "Critics' Favorites", "user_id": 36, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
593	watchlists	75	INSERT	\N	{"id": 75, "name": "Audience Favorites", "user_id": 37, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
594	watchlists	76	INSERT	\N	{"id": 76, "name": "Hidden Treasures", "user_id": 37, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
595	watchlists	77	INSERT	\N	{"id": 77, "name": "Recently Seen", "user_id": 38, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
596	watchlists	78	INSERT	\N	{"id": 78, "name": "Want to Rewatch", "user_id": 38, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
597	watchlists	79	INSERT	\N	{"id": 79, "name": "Cinematic Journeys", "user_id": 39, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
598	watchlists	80	INSERT	\N	{"id": 80, "name": "Character Studies", "user_id": 39, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
599	watchlists	81	INSERT	\N	{"id": 81, "name": "Epic Adventures", "user_id": 40, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
600	watchlists	82	INSERT	\N	{"id": 82, "name": "Intimate Dramas", "user_id": 40, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
601	watchlists	83	INSERT	\N	{"id": 83, "name": "Watched & Cherished", "user_id": 41, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
602	watchlists	84	INSERT	\N	{"id": 84, "name": "Need to Watch", "user_id": 41, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
603	watchlists	85	INSERT	\N	{"id": 85, "name": "Festival Winners", "user_id": 42, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
604	watchlists	86	INSERT	\N	{"id": 86, "name": "Mainstream Films", "user_id": 42, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
605	watchlists	87	INSERT	\N	{"id": 87, "name": "Watched Classics", "user_id": 43, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
606	watchlists	88	INSERT	\N	{"id": 88, "name": "Modern Marvels", "user_id": 43, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
607	watchlists	89	INSERT	\N	{"id": 89, "name": "Animation Passion", "user_id": 44, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
608	watchlists	90	INSERT	\N	{"id": 90, "name": "Live Action Thrills", "user_id": 44, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
609	watchlists	91	INSERT	\N	{"id": 91, "name": "Comedy Collection", "user_id": 45, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
610	watchlists	92	INSERT	\N	{"id": 92, "name": "Serious Cinema", "user_id": 45, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
611	watchlists	93	INSERT	\N	{"id": 93, "name": "Action Nights", "user_id": 46, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
612	watchlists	94	INSERT	\N	{"id": 94, "name": "Calm Evenings", "user_id": 46, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
613	watchlists	95	INSERT	\N	{"id": 95, "name": "Watched Treasures", "user_id": 47, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
614	watchlists	96	INSERT	\N	{"id": 96, "name": "Future Watchlist", "user_id": 47, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
615	watchlists	97	INSERT	\N	{"id": 97, "name": "Director Favorites", "user_id": 48, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
616	watchlists	98	INSERT	\N	{"id": 98, "name": "Actor Vehicles", "user_id": 48, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
617	watchlists	99	INSERT	\N	{"id": 99, "name": "Watched Gems", "user_id": 49, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
618	watchlists	100	INSERT	\N	{"id": 100, "name": "Want to See", "user_id": 49, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
619	watchlists	101	INSERT	\N	{"id": 101, "name": "Cinematic Excellence", "user_id": 50, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
620	watchlists	102	INSERT	\N	{"id": 102, "name": "Story Collections", "user_id": 50, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
621	watchlists	103	INSERT	\N	{"id": 103, "name": "Watched Masterpieces", "user_id": 51, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
622	watchlists	104	INSERT	\N	{"id": 104, "name": "Next Watch Queue", "user_id": 51, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
623	watchlists	105	INSERT	\N	{"id": 105, "name": "Animation Classics", "user_id": 52, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
624	watchlists	106	INSERT	\N	{"id": 106, "name": "Modern Thrillers", "user_id": 52, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
625	watchlists	107	INSERT	\N	{"id": 107, "name": "Watched Beautiful", "user_id": 53, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
626	watchlists	108	INSERT	\N	{"id": 108, "name": "Come Back Later", "user_id": 53, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
627	watchlists	109	INSERT	\N	{"id": 109, "name": "Director Obsession", "user_id": 54, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
628	watchlists	110	INSERT	\N	{"id": 110, "name": "Actor Appreciation", "user_id": 54, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
629	watchlists	111	INSERT	\N	{"id": 111, "name": "Watched Unforgettable", "user_id": 55, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
630	watchlists	112	INSERT	\N	{"id": 112, "name": "Exciting Pipeline", "user_id": 55, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
631	watchlists	113	INSERT	\N	{"id": 113, "name": "Cinematic Passion", "user_id": 56, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
632	watchlists	114	INSERT	\N	{"id": 114, "name": "Upcoming Picks", "user_id": 56, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
633	watchlists	115	INSERT	\N	{"id": 115, "name": "Watched Remarkable", "user_id": 57, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
634	watchlists	116	INSERT	\N	{"id": 116, "name": "Should See Soon", "user_id": 57, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
635	watchlists	117	INSERT	\N	{"id": 117, "name": "Animation Worship", "user_id": 58, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
636	watchlists	118	INSERT	\N	{"id": 118, "name": "Live Thrill Ride", "user_id": 58, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
637	watchlists	119	INSERT	\N	{"id": 119, "name": "Watched Sensational", "user_id": 59, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
638	watchlists	120	INSERT	\N	{"id": 120, "name": "Next in Line", "user_id": 59, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
639	watchlists	121	INSERT	\N	{"id": 121, "name": "Director Celebration", "user_id": 60, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
640	watchlists	122	INSERT	\N	{"id": 122, "name": "Actor Tributes", "user_id": 60, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
641	watchlists	123	INSERT	\N	{"id": 123, "name": "Watched Phenomenal", "user_id": 61, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
642	watchlists	124	INSERT	\N	{"id": 124, "name": "Pipeline Queue", "user_id": 61, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
643	watchlists	125	INSERT	\N	{"id": 125, "name": "Cinematic Inspiration", "user_id": 62, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
644	watchlists	126	INSERT	\N	{"id": 126, "name": "Bookmarked Films", "user_id": 62, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
645	watchlists	127	INSERT	\N	{"id": 127, "name": "Watched Incredible", "user_id": 63, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
646	watchlists	128	INSERT	\N	{"id": 128, "name": "Added to Queue", "user_id": 63, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
647	watchlists	129	INSERT	\N	{"id": 129, "name": "Animation Devotion", "user_id": 64, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
648	watchlists	130	INSERT	\N	{"id": 130, "name": "Thriller Collection", "user_id": 64, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
649	watchlists	131	INSERT	\N	{"id": 131, "name": "Watched Amazing", "user_id": 65, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
650	watchlists	132	INSERT	\N	{"id": 132, "name": "Eager to Watch", "user_id": 65, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
651	watchlists	133	INSERT	\N	{"id": 133, "name": "Director Appreciation", "user_id": 66, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
652	watchlists	134	INSERT	\N	{"id": 134, "name": "Actor Collection", "user_id": 66, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
653	watchlists	135	INSERT	\N	{"id": 135, "name": "Watched Outstanding", "user_id": 67, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
654	watchlists	136	INSERT	\N	{"id": 136, "name": "Waiting to Watch", "user_id": 67, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
655	watchlists	137	INSERT	\N	{"id": 137, "name": "Cinematic Magic", "user_id": 68, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
656	watchlists	138	INSERT	\N	{"id": 138, "name": "Marked for Later", "user_id": 68, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
657	watchlists	139	INSERT	\N	{"id": 139, "name": "Watched Breathtaking", "user_id": 69, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
658	watchlists	140	INSERT	\N	{"id": 140, "name": "On the Horizon", "user_id": 69, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
659	watchlists	141	INSERT	\N	{"id": 141, "name": "Animation Love", "user_id": 70, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
660	watchlists	142	INSERT	\N	{"id": 142, "name": "Mystery Films", "user_id": 70, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
661	watchlists	143	INSERT	\N	{"id": 143, "name": "Watched Stunning", "user_id": 71, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
662	watchlists	144	INSERT	\N	{"id": 144, "name": "Future Viewing", "user_id": 71, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
663	watchlists	145	INSERT	\N	{"id": 145, "name": "Director Reverence", "user_id": 72, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
664	watchlists	146	INSERT	\N	{"id": 146, "name": "Actor Favorites", "user_id": 72, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
665	watchlists	147	INSERT	\N	{"id": 147, "name": "Watched Gorgeous", "user_id": 73, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
666	watchlists	148	INSERT	\N	{"id": 148, "name": "Saved for Later", "user_id": 73, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
667	watchlists	149	INSERT	\N	{"id": 149, "name": "Cinematic Wonder", "user_id": 74, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
668	watchlists	150	INSERT	\N	{"id": 150, "name": "Up Next", "user_id": 74, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
669	watchlists	151	INSERT	\N	{"id": 151, "name": "Watched Superb", "user_id": 75, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
670	watchlists	152	INSERT	\N	{"id": 152, "name": "Action Night", "user_id": 75, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
671	watchlists	153	INSERT	\N	{"id": 153, "name": "Animation Bliss", "user_id": 76, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
672	watchlists	154	INSERT	\N	{"id": 154, "name": "Drama Evening", "user_id": 76, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
673	watchlists	155	INSERT	\N	{"id": 155, "name": "Watched Perfect", "user_id": 77, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
674	watchlists	156	INSERT	\N	{"id": 156, "name": "Comedy Time", "user_id": 77, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
675	watchlists	157	INSERT	\N	{"id": 157, "name": "Director Legacy", "user_id": 78, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
676	watchlists	158	INSERT	\N	{"id": 158, "name": "Actor Vehicles", "user_id": 78, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
677	watchlists	159	INSERT	\N	{"id": 159, "name": "Watched Exquisite", "user_id": 79, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
678	watchlists	160	INSERT	\N	{"id": 160, "name": "Romance Night", "user_id": 79, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
679	watchlists	161	INSERT	\N	{"id": 161, "name": "Cinematic Treasures", "user_id": 80, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
680	watchlists	162	INSERT	\N	{"id": 162, "name": "Adventure Waiting", "user_id": 80, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
681	watchlists	163	INSERT	\N	{"id": 163, "name": "Watched Brilliant", "user_id": 81, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
682	watchlists	164	INSERT	\N	{"id": 164, "name": "Sci-Fi Queue", "user_id": 81, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
683	watchlists	165	INSERT	\N	{"id": 165, "name": "Animation Paradise", "user_id": 82, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
684	watchlists	166	INSERT	\N	{"id": 166, "name": "Fantasy Night", "user_id": 82, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
685	watchlists	167	INSERT	\N	{"id": 167, "name": "Watched Dazzling", "user_id": 83, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
686	watchlists	168	INSERT	\N	{"id": 168, "name": "Thriller Night", "user_id": 83, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
687	watchlists	169	INSERT	\N	{"id": 169, "name": "Director Works", "user_id": 84, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
688	watchlists	170	INSERT	\N	{"id": 170, "name": "Actor Vehicles", "user_id": 84, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
689	watchlists	171	INSERT	\N	{"id": 171, "name": "Watched Heavenly", "user_id": 85, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
690	watchlists	172	INSERT	\N	{"id": 172, "name": "Horror Night", "user_id": 85, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
691	watchlists	173	INSERT	\N	{"id": 173, "name": "Cinematic Collection", "user_id": 86, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
692	watchlists	174	INSERT	\N	{"id": 174, "name": "Documentary Night", "user_id": 86, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
693	watchlists	175	INSERT	\N	{"id": 175, "name": "Watched Marvelous", "user_id": 87, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
694	watchlists	176	INSERT	\N	{"id": 176, "name": "Animation Queue", "user_id": 87, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
695	watchlists	177	INSERT	\N	{"id": 177, "name": "Director Filmography", "user_id": 88, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
696	watchlists	178	INSERT	\N	{"id": 178, "name": "Actor Collection", "user_id": 88, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
697	watchlists	179	INSERT	\N	{"id": 179, "name": "Watched Divine", "user_id": 89, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
698	watchlists	180	INSERT	\N	{"id": 180, "name": "Musical Night", "user_id": 89, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
699	watchlists	181	INSERT	\N	{"id": 181, "name": "Cinematic Experience", "user_id": 90, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
700	watchlists	182	INSERT	\N	{"id": 182, "name": "War Films", "user_id": 90, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
701	watchlists	183	INSERT	\N	{"id": 183, "name": "Watched Magical", "user_id": 91, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
702	watchlists	184	INSERT	\N	{"id": 184, "name": "Western Night", "user_id": 91, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
703	watchlists	185	INSERT	\N	{"id": 185, "name": "Animation Obsession", "user_id": 92, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
704	watchlists	186	INSERT	\N	{"id": 186, "name": "Drama Night", "user_id": 92, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
705	watchlists	187	INSERT	\N	{"id": 187, "name": "Watched Elegant", "user_id": 93, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
706	watchlists	188	INSERT	\N	{"id": 188, "name": "Crime Night", "user_id": 93, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
707	watchlists	189	INSERT	\N	{"id": 189, "name": "Director Catalogue", "user_id": 94, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
708	watchlists	190	INSERT	\N	{"id": 190, "name": "Actor Showcase", "user_id": 94, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
709	watchlists	191	INSERT	\N	{"id": 191, "name": "Watched Beautiful", "user_id": 95, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
710	watchlists	192	INSERT	\N	{"id": 192, "name": "Finale Collection", "user_id": 95, "created_at": "2026-12-03T13:04:09.788743", "updated_at": "2026-12-03T13:04:09.788743"}	\N	2026-12-03 13:04:09.788743
711	reviews	1	INSERT	\N	{"id": 1, "text": "The film held my interest, but the dream heist could be stronger.", "rating": 6, "user_id": 8, "movie_id": 1, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
712	reviews	2	INSERT	\N	{"id": 2, "text": "I thought the dream heist worked well, despite a few weak spots.", "rating": 7, "user_id": 19, "movie_id": 1, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
713	reviews	3	INSERT	\N	{"id": 3, "text": "The film kept my interest, especially when it focused on the Joker and Batman.", "rating": 7, "user_id": 15, "movie_id": 2, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
714	reviews	4	INSERT	\N	{"id": 4, "text": "I found a lot to appreciate in the portrayal of the Joker and Batman.", "rating": 8, "user_id": 26, "movie_id": 2, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
715	reviews	5	INSERT	\N	{"id": 5, "text": "The way it explores the Joker and Batman made a real impression on me.", "rating": 9, "user_id": 37, "movie_id": 2, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
716	reviews	6	INSERT	\N	{"id": 6, "text": "I liked how much care went into the space journey; it made the film stand out.", "rating": 8, "user_id": 22, "movie_id": 3, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
717	reviews	7	INSERT	\N	{"id": 7, "text": "The film's take on the simulated world was remarkable. I loved it.", "rating": 9, "user_id": 29, "movie_id": 4, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
718	reviews	8	INSERT	\N	{"id": 8, "text": "I found the simulated world utterly absorbing. This film is a personal favorite.", "rating": 10, "user_id": 40, "movie_id": 4, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
719	reviews	9	INSERT	\N	{"id": 9, "text": "The way it explores the interwoven stories makes this a favorite of mine.", "rating": 10, "user_id": 36, "movie_id": 5, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
720	reviews	10	INSERT	\N	{"id": 10, "text": "I expected more from the interwoven stories; it felt quite uneven.", "rating": 5, "user_id": 47, "movie_id": 5, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
721	reviews	11	INSERT	\N	{"id": 11, "text": "I had a decent time with the interwoven stories, but some moments fell flat.", "rating": 6, "user_id": 58, "movie_id": 5, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
722	reviews	12	INSERT	\N	{"id": 12, "text": "I wanted more from the journey through history; it felt uneven to me overall.", "rating": 5, "user_id": 43, "movie_id": 6, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
723	reviews	13	INSERT	\N	{"id": 13, "text": "I came away liking the friendship in prison, even if the whole film felt uneven.", "rating": 6, "user_id": 50, "movie_id": 7, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
724	reviews	14	INSERT	\N	{"id": 14, "text": "I thought the friendship in prison worked well, despite a few weak spots.", "rating": 7, "user_id": 61, "movie_id": 7, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
725	reviews	15	INSERT	\N	{"id": 15, "text": "There is plenty to like about the Corleone family, despite a few slow stretches.", "rating": 7, "user_id": 57, "movie_id": 8, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
726	reviews	16	INSERT	\N	{"id": 16, "text": "The way the film explores the Corleone family made it a memorable watch for me.", "rating": 8, "user_id": 68, "movie_id": 8, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
727	reviews	17	INSERT	\N	{"id": 17, "text": "I found the Corleone family absorbing. This film really stayed with me.", "rating": 9, "user_id": 79, "movie_id": 8, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
728	reviews	18	INSERT	\N	{"id": 18, "text": "I thought the family saga was handled beautifully, with plenty to think about.", "rating": 8, "user_id": 64, "movie_id": 9, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
729	reviews	19	INSERT	\N	{"id": 19, "text": "The portrayal of the journey to Mordor made this a standout for me.", "rating": 9, "user_id": 71, "movie_id": 10, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
730	reviews	20	INSERT	\N	{"id": 20, "text": "I loved the journey to Mordor. An unforgettable film.", "rating": 10, "user_id": 82, "movie_id": 10, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
731	reviews	21	INSERT	\N	{"id": 21, "text": "I loved the divided fellowship. An unforgettable film.", "rating": 10, "user_id": 78, "movie_id": 11, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
732	reviews	22	INSERT	\N	{"id": 22, "text": "The film had promise, but the divided fellowship left me cold.", "rating": 5, "user_id": 89, "movie_id": 11, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
733	reviews	23	INSERT	\N	{"id": 23, "text": "I thought the divided fellowship was decent, if a little uneven.", "rating": 6, "user_id": 5, "movie_id": 11, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
734	reviews	24	INSERT	\N	{"id": 24, "text": "I expected more from the final battle for Middle-earth; it felt quite uneven.", "rating": 5, "user_id": 85, "movie_id": 12, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
735	reviews	25	INSERT	\N	{"id": 25, "text": "I liked the idea of the world of Pandora; I just wanted a bit more from it.", "rating": 6, "user_id": 92, "movie_id": 13, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
736	reviews	26	INSERT	\N	{"id": 26, "text": "I thought the world of Pandora worked well, despite a few weak spots.", "rating": 7, "user_id": 8, "movie_id": 13, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
737	reviews	27	INSERT	\N	{"id": 27, "text": "I found the underwater world of Pandora involving, even with a few rough edges.", "rating": 7, "user_id": 4, "movie_id": 14, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
738	reviews	28	INSERT	\N	{"id": 28, "text": "I really enjoyed the underwater world of Pandora; it drew me in.", "rating": 8, "user_id": 15, "movie_id": 14, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
739	reviews	29	INSERT	\N	{"id": 29, "text": "The portrayal of the underwater world of Pandora made this a standout for me.", "rating": 9, "user_id": 26, "movie_id": 14, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
740	reviews	30	INSERT	\N	{"id": 30, "text": "The film made the romance aboard the ship feel vivid and absorbing to me.", "rating": 8, "user_id": 11, "movie_id": 15, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
741	reviews	31	INSERT	\N	{"id": 31, "text": "This film really shines in its treatment of the Avengers coming together again.", "rating": 9, "user_id": 18, "movie_id": 16, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
742	reviews	32	INSERT	\N	{"id": 32, "text": "I loved the Avengers coming together again. An unforgettable film.", "rating": 10, "user_id": 29, "movie_id": 16, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
743	reviews	33	INSERT	\N	{"id": 33, "text": "The story around the fight against Thanos has stayed with me for a long time.", "rating": 10, "user_id": 25, "movie_id": 17, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
744	reviews	34	INSERT	\N	{"id": 34, "text": "I liked parts of the fight against Thanos, but the film never fully drew me in.", "rating": 5, "user_id": 36, "movie_id": 17, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
745	reviews	35	INSERT	\N	{"id": 35, "text": "I thought the fight against Thanos was decent, if a little uneven.", "rating": 6, "user_id": 47, "movie_id": 17, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
746	reviews	36	INSERT	\N	{"id": 36, "text": "For me, the heroes coming together had potential, but too much of it fell flat.", "rating": 5, "user_id": 32, "movie_id": 18, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
747	reviews	37	INSERT	\N	{"id": 37, "text": "I liked the battle against Ultron, but wanted more.", "rating": 6, "user_id": 39, "movie_id": 19, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
748	reviews	38	INSERT	\N	{"id": 38, "text": "I liked the take on the battle against Ultron, even if it was not perfect.", "rating": 7, "user_id": 50, "movie_id": 19, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
749	reviews	39	INSERT	\N	{"id": 39, "text": "I liked Tony building his first suit, though a few parts could be stronger.", "rating": 7, "user_id": 46, "movie_id": 20, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
750	reviews	40	INSERT	\N	{"id": 40, "text": "I found myself genuinely invested in Tony building his first suit from early on.", "rating": 8, "user_id": 57, "movie_id": 20, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
751	reviews	41	INSERT	\N	{"id": 41, "text": "The portrayal of Tony building his first suit made this a standout for me.", "rating": 9, "user_id": 68, "movie_id": 20, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
752	reviews	42	INSERT	\N	{"id": 42, "text": "I really enjoyed Peter finding his feet as Spider-Man; it drew me in.", "rating": 8, "user_id": 53, "movie_id": 21, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
753	reviews	43	INSERT	\N	{"id": 43, "text": "This film really shines in its treatment of Peter juggling school and heroics.", "rating": 9, "user_id": 60, "movie_id": 22, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
754	reviews	44	INSERT	\N	{"id": 44, "text": "I loved Peter juggling school and heroics. An unforgettable film.", "rating": 10, "user_id": 71, "movie_id": 22, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
755	reviews	45	INSERT	\N	{"id": 45, "text": "I loved Peter facing villains from other worlds. An unforgettable film.", "rating": 10, "user_id": 67, "movie_id": 23, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
756	reviews	46	INSERT	\N	{"id": 46, "text": "The film had promise, but Peter facing villains from other worlds left me cold.", "rating": 5, "user_id": 78, "movie_id": 23, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
757	reviews	47	INSERT	\N	{"id": 47, "text": "I liked Peter facing villains from other worlds, but wanted more.", "rating": 6, "user_id": 89, "movie_id": 23, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
758	reviews	48	INSERT	\N	{"id": 48, "text": "I expected more from Steve becoming Captain America; it felt quite uneven.", "rating": 5, "user_id": 74, "movie_id": 24, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
759	reviews	49	INSERT	\N	{"id": 49, "text": "The film held my interest, but the conspiracy around Steve could be stronger.", "rating": 6, "user_id": 81, "movie_id": 25, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
760	reviews	50	INSERT	\N	{"id": 50, "text": "The conspiracy kept me engaged, though some twists felt predictable.", "rating": 7, "user_id": 92, "movie_id": 25, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
761	reviews	51	INSERT	\N	{"id": 51, "text": "I was invested in Thor learning humility, though the film did not quite wow me.", "rating": 7, "user_id": 88, "movie_id": 26, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
762	reviews	52	INSERT	\N	{"id": 52, "text": "I was impressed by Thor learning humility; it held my attention throughout.", "rating": 8, "user_id": 4, "movie_id": 26, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
763	reviews	53	INSERT	\N	{"id": 53, "text": "I found Thor learning humility deeply compelling and could not look away.", "rating": 9, "user_id": 15, "movie_id": 26, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
764	reviews	54	INSERT	\N	{"id": 54, "text": "I really enjoyed the battle for the Nine Realms; it drew me in.", "rating": 8, "user_id": 95, "movie_id": 27, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
765	reviews	55	INSERT	\N	{"id": 55, "text": "The story of Thor returning to Asgard completely drew me in. A wonderful film.", "rating": 9, "user_id": 7, "movie_id": 28, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
766	reviews	56	INSERT	\N	{"id": 56, "text": "The way it explores Thor returning to Asgard makes this a favorite of mine.", "rating": 10, "user_id": 18, "movie_id": 28, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
767	reviews	57	INSERT	\N	{"id": 57, "text": "The story around the struggle for Wakanda has stayed with me for a long time.", "rating": 10, "user_id": 14, "movie_id": 29, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
768	reviews	58	INSERT	\N	{"id": 58, "text": "I was curious about the struggle for Wakanda, but not much of it stayed with me.", "rating": 5, "user_id": 25, "movie_id": 29, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
769	reviews	59	INSERT	\N	{"id": 59, "text": "There is some appeal to the struggle for Wakanda, but I expected more.", "rating": 6, "user_id": 36, "movie_id": 29, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
770	reviews	60	INSERT	\N	{"id": 60, "text": "I expected more from the world of magic; it felt quite uneven.", "rating": 5, "user_id": 21, "movie_id": 30, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
771	reviews	61	INSERT	\N	{"id": 61, "text": "I liked the take on the unlikely group of Guardians, but it had its weak spots.", "rating": 6, "user_id": 28, "movie_id": 31, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
772	reviews	62	INSERT	\N	{"id": 62, "text": "I liked the take on the unlikely group of Guardians, even if it was not perfect.", "rating": 7, "user_id": 39, "movie_id": 31, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
773	reviews	63	INSERT	\N	{"id": 63, "text": "I was invested in the shrinking suit, though the film did not quite wow me.", "rating": 7, "user_id": 35, "movie_id": 32, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
774	reviews	64	INSERT	\N	{"id": 64, "text": "I found a lot to appreciate in the portrayal of the shrinking suit.", "rating": 8, "user_id": 46, "movie_id": 32, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
775	reviews	65	INSERT	\N	{"id": 65, "text": "The care put into the shrinking suit really shows. I loved this film.", "rating": 9, "user_id": 57, "movie_id": 32, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
776	reviews	66	INSERT	\N	{"id": 66, "text": "I found a lot to appreciate in the portrayal of Carol discovering her past.", "rating": 8, "user_id": 42, "movie_id": 33, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
777	reviews	67	INSERT	\N	{"id": 67, "text": "The care put into Natasha confronting her past really shows. I loved this film.", "rating": 9, "user_id": 49, "movie_id": 34, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
778	reviews	68	INSERT	\N	{"id": 68, "text": "The way it explores Natasha confronting her past makes this a favorite of mine.", "rating": 10, "user_id": 60, "movie_id": 34, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
779	reviews	69	INSERT	\N	{"id": 69, "text": "I was completely captivated by the portrayal of Diana entering the world of war.", "rating": 10, "user_id": 56, "movie_id": 35, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
780	reviews	70	INSERT	\N	{"id": 70, "text": "I liked Diana entering the world of war, but the rest fell flat.", "rating": 5, "user_id": 67, "movie_id": 35, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
781	reviews	71	INSERT	\N	{"id": 71, "text": "I thought Diana entering the world of war was decent, if a little uneven.", "rating": 6, "user_id": 78, "movie_id": 35, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
782	reviews	72	INSERT	\N	{"id": 72, "text": "The take on the journey to Atlantis left me disappointed overall.", "rating": 5, "user_id": 63, "movie_id": 36, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
783	reviews	73	INSERT	\N	{"id": 73, "text": "I thought Barry experimenting with his powers was decent, if a little uneven.", "rating": 6, "user_id": 70, "movie_id": 37, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
784	reviews	74	INSERT	\N	{"id": 74, "text": "The film kept me interested, especially Barry experimenting with his powers.", "rating": 7, "user_id": 81, "movie_id": 37, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
785	reviews	75	INSERT	\N	{"id": 75, "text": "For me, Bruce becoming Batman made this a good watch, despite a few rough edges.", "rating": 7, "user_id": 77, "movie_id": 38, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
786	reviews	76	INSERT	\N	{"id": 76, "text": "I liked how the film approached Bruce becoming Batman. Really engaging.", "rating": 8, "user_id": 88, "movie_id": 38, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
787	reviews	77	INSERT	\N	{"id": 77, "text": "The way it explores Bruce becoming Batman made a real impression on me.", "rating": 9, "user_id": 4, "movie_id": 38, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
788	reviews	78	INSERT	\N	{"id": 78, "text": "I really enjoyed Batman facing Bane; it drew me in.", "rating": 8, "user_id": 84, "movie_id": 39, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
789	reviews	79	INSERT	\N	{"id": 79, "text": "I was captivated by Clark discovering his powers. It made a lasting impression.", "rating": 9, "user_id": 91, "movie_id": 40, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
790	reviews	80	INSERT	\N	{"id": 80, "text": "I loved Clark discovering his powers. An unforgettable film.", "rating": 10, "user_id": 7, "movie_id": 40, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
791	reviews	81	INSERT	\N	{"id": 81, "text": "I loved the conflict between Batman and Superman. An unforgettable film.", "rating": 10, "user_id": 3, "movie_id": 41, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
792	reviews	82	INSERT	\N	{"id": 82, "text": "The film had promise, but the conflict between Batman and Superman left me cold.", "rating": 5, "user_id": 14, "movie_id": 41, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
793	reviews	83	INSERT	\N	{"id": 83, "text": "I liked the conflict between Batman and Superman, but wanted more.", "rating": 6, "user_id": 25, "movie_id": 41, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
794	reviews	84	INSERT	\N	{"id": 84, "text": "I wanted more from the heroes joining forces; it felt uneven to me overall.", "rating": 5, "user_id": 10, "movie_id": 42, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
795	reviews	85	INSERT	\N	{"id": 85, "text": "There is some appeal to the hunt for the shark, but I expected more.", "rating": 6, "user_id": 17, "movie_id": 43, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
796	reviews	86	INSERT	\N	{"id": 86, "text": "I liked the hunt for the shark more than I expected, though it was not perfect.", "rating": 7, "user_id": 28, "movie_id": 43, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
797	reviews	87	INSERT	\N	{"id": 87, "text": "The story around the friendship with E.T. kept me engaged for the most part.", "rating": 7, "user_id": 24, "movie_id": 44, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
798	reviews	88	INSERT	\N	{"id": 88, "text": "I found the friendship with E.T. compelling and came away glad I watched this.", "rating": 8, "user_id": 35, "movie_id": 44, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
799	reviews	89	INSERT	\N	{"id": 89, "text": "The way it explores the friendship with E.T. made a real impression on me.", "rating": 9, "user_id": 46, "movie_id": 44, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
800	reviews	90	INSERT	\N	{"id": 90, "text": "I found a lot to appreciate in the portrayal of the dinosaurs on the island.", "rating": 8, "user_id": 31, "movie_id": 45, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
801	reviews	91	INSERT	\N	{"id": 91, "text": "The film's take on Simba finding his way home was remarkable. I loved it.", "rating": 9, "user_id": 38, "movie_id": 46, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
802	reviews	92	INSERT	\N	{"id": 92, "text": "The way it explores Simba finding his way home makes this a favorite of mine.", "rating": 10, "user_id": 49, "movie_id": 46, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
803	reviews	93	INSERT	\N	{"id": 93, "text": "I loved Aladdin's friendship with the genie. An unforgettable film.", "rating": 10, "user_id": 45, "movie_id": 47, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
804	reviews	94	INSERT	\N	{"id": 94, "text": "The film had promise, but Aladdin's friendship with the genie left me cold.", "rating": 5, "user_id": 56, "movie_id": 47, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
805	reviews	95	INSERT	\N	{"id": 95, "text": "I liked Aladdin's friendship with the genie, but wanted more.", "rating": 6, "user_id": 67, "movie_id": 47, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
806	reviews	96	INSERT	\N	{"id": 96, "text": "I found Belle and the Beast interesting, but little else clicked.", "rating": 5, "user_id": 52, "movie_id": 48, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
807	reviews	97	INSERT	\N	{"id": 97, "text": "I liked Cinderella finding hope, though a few parts left me wanting more.", "rating": 6, "user_id": 59, "movie_id": 49, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
808	reviews	98	INSERT	\N	{"id": 98, "text": "I liked Cinderella finding hope more than I expected, though it was not perfect.", "rating": 7, "user_id": 70, "movie_id": 49, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
809	reviews	99	INSERT	\N	{"id": 99, "text": "I thought Snow White and the dwarfs worked well, despite a few weak spots.", "rating": 7, "user_id": 66, "movie_id": 50, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
810	reviews	100	INSERT	\N	{"id": 100, "text": "I found Snow White and the dwarfs compelling and the film well worth seeing.", "rating": 8, "user_id": 77, "movie_id": 50, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
811	reviews	101	INSERT	\N	{"id": 101, "text": "I found Snow White and the dwarfs absorbing. This film really stayed with me.", "rating": 9, "user_id": 88, "movie_id": 50, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
812	reviews	102	INSERT	\N	{"id": 102, "text": "I found the curse on Aurora compelling and the film well worth seeing.", "rating": 8, "user_id": 73, "movie_id": 51, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
813	reviews	103	INSERT	\N	{"id": 103, "text": "This film really shines in its treatment of Ariel exploring the human world.", "rating": 9, "user_id": 80, "movie_id": 52, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
814	reviews	104	INSERT	\N	{"id": 104, "text": "The film's portrayal of Ariel exploring the human world is unforgettable to me.", "rating": 10, "user_id": 91, "movie_id": 52, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
815	reviews	105	INSERT	\N	{"id": 105, "text": "The film's portrayal of the bond between the sisters is unforgettable to me.", "rating": 10, "user_id": 87, "movie_id": 53, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
816	reviews	106	INSERT	\N	{"id": 106, "text": "I wanted more from the bond between the sisters; it felt uneven to me overall.", "rating": 5, "user_id": 3, "movie_id": 53, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
817	reviews	107	INSERT	\N	{"id": 107, "text": "There is some appeal to the bond between the sisters, but I expected more.", "rating": 6, "user_id": 14, "movie_id": 53, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
818	reviews	108	INSERT	\N	{"id": 108, "text": "The film had promise, but Moana crossing the ocean left me cold.", "rating": 5, "user_id": 94, "movie_id": 54, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
819	reviews	109	INSERT	\N	{"id": 109, "text": "I liked the take on Rapunzel leaving her tower, but it had its weak spots.", "rating": 6, "user_id": 6, "movie_id": 55, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
820	reviews	110	INSERT	\N	{"id": 110, "text": "I liked Rapunzel leaving her tower, though a few parts could be stronger.", "rating": 7, "user_id": 17, "movie_id": 55, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
821	reviews	111	INSERT	\N	{"id": 111, "text": "The film kept me interested, especially the friendship between Woody and Buzz.", "rating": 7, "user_id": 13, "movie_id": 56, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
822	reviews	112	INSERT	\N	{"id": 112, "text": "I really enjoyed the friendship between Woody and Buzz; it drew me in.", "rating": 8, "user_id": 24, "movie_id": 56, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
823	reviews	113	INSERT	\N	{"id": 113, "text": "I loved the friendship between Woody and Buzz; it made this memorable.", "rating": 9, "user_id": 35, "movie_id": 56, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
824	reviews	114	INSERT	\N	{"id": 114, "text": "I was impressed by the rescue of Woody; it held my attention throughout.", "rating": 8, "user_id": 20, "movie_id": 57, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
825	reviews	115	INSERT	\N	{"id": 115, "text": "This film really shines in its treatment of the toys facing an uncertain future.", "rating": 9, "user_id": 27, "movie_id": 58, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
826	reviews	116	INSERT	\N	{"id": 116, "text": "I loved the toys facing an uncertain future. An unforgettable film.", "rating": 10, "user_id": 38, "movie_id": 58, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
827	reviews	117	INSERT	\N	{"id": 117, "text": "The film's portrayal of Woody finding a new purpose is unforgettable to me.", "rating": 10, "user_id": 34, "movie_id": 59, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
828	reviews	118	INSERT	\N	{"id": 118, "text": "I had mixed feelings about Woody finding a new purpose. Not really for me.", "rating": 5, "user_id": 45, "movie_id": 59, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
829	reviews	119	INSERT	\N	{"id": 119, "text": "There is some appeal to Woody finding a new purpose, but I expected more.", "rating": 6, "user_id": 56, "movie_id": 59, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
830	reviews	120	INSERT	\N	{"id": 120, "text": "I wanted more from the search for Nemo; it felt uneven to me overall.", "rating": 5, "user_id": 41, "movie_id": 60, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
831	reviews	121	INSERT	\N	{"id": 121, "text": "The film held my interest, but Dory searching for her family could be stronger.", "rating": 6, "user_id": 48, "movie_id": 61, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
832	reviews	122	INSERT	\N	{"id": 122, "text": "I found Dory searching for her family involving, even with a few rough edges.", "rating": 7, "user_id": 59, "movie_id": 61, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
833	reviews	123	INSERT	\N	{"id": 123, "text": "The film kept my interest, especially when it focused on the superhero family.", "rating": 7, "user_id": 55, "movie_id": 62, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
834	reviews	124	INSERT	\N	{"id": 124, "text": "I was impressed by the superhero family; it held my attention throughout.", "rating": 8, "user_id": 66, "movie_id": 62, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
835	reviews	125	INSERT	\N	{"id": 125, "text": "I found the superhero family absorbing. This film really stayed with me.", "rating": 9, "user_id": 77, "movie_id": 62, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
836	reviews	126	INSERT	\N	{"id": 126, "text": "I really enjoyed the family balancing heroics and home; it drew me in.", "rating": 8, "user_id": 62, "movie_id": 63, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
837	reviews	127	INSERT	\N	{"id": 127, "text": "The portrayal of Riley and her emotions made this a standout for me.", "rating": 9, "user_id": 69, "movie_id": 64, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
838	reviews	128	INSERT	\N	{"id": 128, "text": "I thought Riley and her emotions was remarkable. A truly unforgettable film.", "rating": 10, "user_id": 80, "movie_id": 64, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
839	reviews	129	INSERT	\N	{"id": 129, "text": "I loved Miguel exploring his family history. An unforgettable film.", "rating": 10, "user_id": 76, "movie_id": 65, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
840	reviews	130	INSERT	\N	{"id": 130, "text": "The film had promise, but Miguel exploring his family history left me cold.", "rating": 5, "user_id": 87, "movie_id": 65, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
841	reviews	131	INSERT	\N	{"id": 131, "text": "I liked Miguel exploring his family history, but wanted more.", "rating": 6, "user_id": 3, "movie_id": 65, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
842	reviews	132	INSERT	\N	{"id": 132, "text": "I found the dinosaur finding his way home interesting, but little else clicked.", "rating": 5, "user_id": 83, "movie_id": 66, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
843	reviews	133	INSERT	\N	{"id": 133, "text": "I thought Lightning learning about friendship was decent, if a little uneven.", "rating": 6, "user_id": 90, "movie_id": 67, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
844	reviews	134	INSERT	\N	{"id": 134, "text": "The film kept me interested, especially Lightning learning about friendship.", "rating": 7, "user_id": 6, "movie_id": 67, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
845	reviews	135	INSERT	\N	{"id": 135, "text": "The film kept me interested, especially Remy pursuing his dream of cooking.", "rating": 7, "user_id": 2, "movie_id": 68, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
846	reviews	136	INSERT	\N	{"id": 136, "text": "The film's take on Remy pursuing his dream of cooking really stayed with me.", "rating": 8, "user_id": 13, "movie_id": 68, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
847	reviews	137	INSERT	\N	{"id": 137, "text": "The portrayal of Remy pursuing his dream of cooking made this a standout for me.", "rating": 9, "user_id": 24, "movie_id": 68, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
848	reviews	138	INSERT	\N	{"id": 138, "text": "I really enjoyed the lonely robot; the film kept me invested throughout.", "rating": 8, "user_id": 9, "movie_id": 69, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
849	reviews	139	INSERT	\N	{"id": 139, "text": "This film really shines in its treatment of Carl and Russell on their journey.", "rating": 9, "user_id": 16, "movie_id": 70, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
850	reviews	140	INSERT	\N	{"id": 140, "text": "I loved Carl and Russell on their journey. An unforgettable film.", "rating": 10, "user_id": 27, "movie_id": 70, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
851	reviews	141	INSERT	\N	{"id": 141, "text": "I found the monsters protecting Boo extraordinary. This one means a lot to me.", "rating": 10, "user_id": 23, "movie_id": 71, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
852	reviews	142	INSERT	\N	{"id": 142, "text": "I wanted more from the monsters protecting Boo; it felt uneven to me overall.", "rating": 5, "user_id": 34, "movie_id": 71, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
853	reviews	143	INSERT	\N	{"id": 143, "text": "There is some appeal to the monsters protecting Boo, but I expected more.", "rating": 6, "user_id": 45, "movie_id": 71, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
854	reviews	144	INSERT	\N	{"id": 144, "text": "I expected more from Mike and Sulley at university; it felt quite uneven.", "rating": 5, "user_id": 30, "movie_id": 72, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
855	reviews	145	INSERT	\N	{"id": 145, "text": "I liked the ants standing up to the grasshoppers, but wanted more.", "rating": 6, "user_id": 37, "movie_id": 73, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
856	reviews	146	INSERT	\N	{"id": 146, "text": "I enjoyed the ants standing up to the grasshoppers, despite some flaws.", "rating": 7, "user_id": 48, "movie_id": 73, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
857	reviews	147	INSERT	\N	{"id": 147, "text": "The story around Merida and her mother kept me engaged for the most part.", "rating": 7, "user_id": 44, "movie_id": 74, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
858	reviews	148	INSERT	\N	{"id": 148, "text": "I really enjoyed Merida and her mother; it drew me in.", "rating": 8, "user_id": 55, "movie_id": 74, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
859	reviews	149	INSERT	\N	{"id": 149, "text": "The way it explores Merida and her mother made a real impression on me.", "rating": 9, "user_id": 66, "movie_id": 74, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
860	reviews	150	INSERT	\N	{"id": 150, "text": "I found a lot to appreciate in the portrayal of the search for buried treasure.", "rating": 8, "user_id": 51, "movie_id": 75, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
861	reviews	151	INSERT	\N	{"id": 151, "text": "The story of the two outlaws on the run completely drew me in. A wonderful film.", "rating": 9, "user_id": 58, "movie_id": 76, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
862	reviews	152	INSERT	\N	{"id": 152, "text": "The way it explores the two outlaws on the run makes this a favorite of mine.", "rating": 10, "user_id": 69, "movie_id": 76, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
863	reviews	153	INSERT	\N	{"id": 153, "text": "The way it explores the marshal facing the gunmen makes this a favorite of mine.", "rating": 10, "user_id": 65, "movie_id": 77, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
864	reviews	154	INSERT	\N	{"id": 154, "text": "I wanted more from the marshal facing the gunmen; it felt uneven to me overall.", "rating": 5, "user_id": 76, "movie_id": 77, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
865	reviews	155	INSERT	\N	{"id": 155, "text": "There is some appeal to the marshal facing the gunmen, but I expected more.", "rating": 6, "user_id": 87, "movie_id": 77, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
866	reviews	156	INSERT	\N	{"id": 156, "text": "I had mixed feelings about the hunt for the killer. Not really for me.", "rating": 5, "user_id": 72, "movie_id": 78, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
867	reviews	157	INSERT	\N	{"id": 157, "text": "I came away liking the journey to the train, even if the whole film felt uneven.", "rating": 6, "user_id": 79, "movie_id": 79, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
868	reviews	158	INSERT	\N	{"id": 158, "text": "I thought the journey to the train worked well, despite a few weak spots.", "rating": 7, "user_id": 90, "movie_id": 79, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
869	reviews	159	INSERT	\N	{"id": 159, "text": "I thought the shift to talking pictures worked well, despite a few weak spots.", "rating": 7, "user_id": 86, "movie_id": 80, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
870	reviews	160	INSERT	\N	{"id": 160, "text": "I found the shift to talking pictures compelling and the film well worth seeing.", "rating": 8, "user_id": 2, "movie_id": 80, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
871	reviews	161	INSERT	\N	{"id": 161, "text": "I found the shift to talking pictures deeply compelling and could not look away.", "rating": 9, "user_id": 13, "movie_id": 80, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
872	reviews	162	INSERT	\N	{"id": 162, "text": "I liked how the film approached the choices facing Rick. Really engaging.", "rating": 8, "user_id": 93, "movie_id": 81, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
873	reviews	163	INSERT	\N	{"id": 163, "text": "I loved Scarlett navigating a changing world; it made this memorable.", "rating": 9, "user_id": 5, "movie_id": 82, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
874	reviews	164	INSERT	\N	{"id": 164, "text": "I loved Scarlett navigating a changing world. An unforgettable film.", "rating": 10, "user_id": 16, "movie_id": 82, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
875	reviews	165	INSERT	\N	{"id": 165, "text": "I loved the investigation into Kane's life. An unforgettable film.", "rating": 10, "user_id": 12, "movie_id": 83, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
876	reviews	166	INSERT	\N	{"id": 166, "text": "I expected more from the investigation into Kane's life; it felt quite uneven.", "rating": 5, "user_id": 23, "movie_id": 83, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
877	reviews	167	INSERT	\N	{"id": 167, "text": "I liked the investigation into Kane's life, but wanted more.", "rating": 6, "user_id": 34, "movie_id": 83, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
878	reviews	168	INSERT	\N	{"id": 168, "text": "I expected more from the detective's obsession; it felt quite uneven.", "rating": 5, "user_id": 19, "movie_id": 84, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
879	reviews	169	INSERT	\N	{"id": 169, "text": "The film held my interest, but the unsettling motel could be stronger.", "rating": 6, "user_id": 26, "movie_id": 85, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
880	reviews	170	INSERT	\N	{"id": 170, "text": "I thought the unsettling motel worked well, despite a few weak spots.", "rating": 7, "user_id": 37, "movie_id": 85, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
881	reviews	171	INSERT	\N	{"id": 171, "text": "The film kept me interested, especially the view into the neighbors' lives.", "rating": 7, "user_id": 33, "movie_id": 86, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
882	reviews	172	INSERT	\N	{"id": 172, "text": "The film's take on the view into the neighbors' lives really stayed with me.", "rating": 8, "user_id": 44, "movie_id": 86, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
883	reviews	173	INSERT	\N	{"id": 173, "text": "The portrayal of the view into the neighbors' lives made this a standout for me.", "rating": 9, "user_id": 55, "movie_id": 86, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
884	reviews	174	INSERT	\N	{"id": 174, "text": "I really enjoyed the screenwriter and the faded star; it drew me in.", "rating": 8, "user_id": 40, "movie_id": 87, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
885	reviews	175	INSERT	\N	{"id": 175, "text": "This film really shines in its treatment of the investigation into corruption.", "rating": 9, "user_id": 47, "movie_id": 88, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
886	reviews	176	INSERT	\N	{"id": 176, "text": "I loved the investigation into corruption. An unforgettable film.", "rating": 10, "user_id": 58, "movie_id": 88, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
887	reviews	177	INSERT	\N	{"id": 177, "text": "The story around the mission to find Ryan has stayed with me for a long time.", "rating": 10, "user_id": 54, "movie_id": 89, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
888	reviews	178	INSERT	\N	{"id": 178, "text": "I liked parts of the mission to find Ryan, but the film never fully drew me in.", "rating": 5, "user_id": 65, "movie_id": 89, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
889	reviews	179	INSERT	\N	{"id": 179, "text": "I thought the mission to find Ryan was decent, if a little uneven.", "rating": 6, "user_id": 76, "movie_id": 89, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
890	reviews	180	INSERT	\N	{"id": 180, "text": "The story matters, but I struggled to connect with the film.", "rating": 5, "user_id": 61, "movie_id": 90, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
891	reviews	181	INSERT	\N	{"id": 181, "text": "I liked the idea of the journey into Cambodia; I just wanted a bit more from it.", "rating": 6, "user_id": 68, "movie_id": 91, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
892	reviews	182	INSERT	\N	{"id": 182, "text": "I enjoyed the journey into Cambodia, despite some flaws.", "rating": 7, "user_id": 79, "movie_id": 91, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
893	reviews	183	INSERT	\N	{"id": 183, "text": "The film kept my interest, especially when it focused on Clarice and Hannibal.", "rating": 7, "user_id": 75, "movie_id": 92, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
894	reviews	184	INSERT	\N	{"id": 184, "text": "I found Clarice and Hannibal compelling and came away glad I watched this.", "rating": 8, "user_id": 86, "movie_id": 92, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
895	reviews	185	INSERT	\N	{"id": 185, "text": "I loved Clarice and Hannibal; it made this memorable.", "rating": 9, "user_id": 2, "movie_id": 92, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
896	reviews	186	INSERT	\N	{"id": 186, "text": "The film's take on the detectives pursuing the killer really stayed with me.", "rating": 8, "user_id": 82, "movie_id": 93, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
897	reviews	187	INSERT	\N	{"id": 187, "text": "I loved the soldier's connection with the Sioux; it made this memorable.", "rating": 9, "user_id": 89, "movie_id": 94, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
898	reviews	188	INSERT	\N	{"id": 188, "text": "I loved the soldier's connection with the Sioux. An unforgettable film.", "rating": 10, "user_id": 5, "movie_id": 94, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
899	reviews	189	INSERT	\N	{"id": 189, "text": "The story around the cyborg protecting John has stayed with me for a long time.", "rating": 10, "user_id": 1, "movie_id": 95, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
900	reviews	190	INSERT	\N	{"id": 190, "text": "I liked the cyborg protecting John, but the rest fell flat.", "rating": 5, "user_id": 12, "movie_id": 95, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
901	reviews	191	INSERT	\N	{"id": 191, "text": "I thought the cyborg protecting John was decent, if a little uneven.", "rating": 6, "user_id": 23, "movie_id": 95, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
902	reviews	192	INSERT	\N	{"id": 192, "text": "I expected more from Marty's trip to the past; it felt quite uneven.", "rating": 5, "user_id": 8, "movie_id": 96, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
903	reviews	193	INSERT	\N	{"id": 193, "text": "The film held my interest, but the boy and his psychologist could be stronger.", "rating": 6, "user_id": 15, "movie_id": 97, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
904	reviews	194	INSERT	\N	{"id": 194, "text": "I liked the boy and his psychologist, though a few parts could be stronger.", "rating": 7, "user_id": 26, "movie_id": 97, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
905	reviews	195	INSERT	\N	{"id": 195, "text": "I enjoyed the gladiator's quest for revenge, despite some flaws.", "rating": 7, "user_id": 22, "movie_id": 98, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
906	reviews	196	INSERT	\N	{"id": 196, "text": "For me, the gladiator's quest for revenge was the highlight of a very good film.", "rating": 8, "user_id": 33, "movie_id": 98, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
907	reviews	197	INSERT	\N	{"id": 197, "text": "The portrayal of the gladiator's quest for revenge made this a standout for me.", "rating": 9, "user_id": 44, "movie_id": 98, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
908	reviews	198	INSERT	\N	{"id": 198, "text": "I was drawn into the lives on death row and enjoyed almost every minute of it.", "rating": 8, "user_id": 29, "movie_id": 99, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
909	reviews	199	INSERT	\N	{"id": 199, "text": "I loved the father and son struggling to get by; it made this memorable.", "rating": 9, "user_id": 36, "movie_id": 100, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
910	reviews	200	INSERT	\N	{"id": 200, "text": "I loved the father and son struggling to get by. An unforgettable film.", "rating": 10, "user_id": 47, "movie_id": 100, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
911	reviews	201	INSERT	\N	{"id": 201, "text": "I loved the truth behind the simulation. An unforgettable film.", "rating": 10, "user_id": 43, "movie_id": 101, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
912	reviews	202	INSERT	\N	{"id": 202, "text": "I found the truth behind the simulation interesting, but little else clicked.", "rating": 5, "user_id": 54, "movie_id": 101, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
913	reviews	203	INSERT	\N	{"id": 203, "text": "I liked the truth behind the simulation, but wanted more.", "rating": 6, "user_id": 65, "movie_id": 101, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
914	reviews	204	INSERT	\N	{"id": 204, "text": "The film had promise, but the mission through the wormhole left me cold.", "rating": 5, "user_id": 50, "movie_id": 102, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
915	reviews	205	INSERT	\N	{"id": 205, "text": "I enjoyed some of Paul's journey to Arrakis, but the film felt a little uneven.", "rating": 6, "user_id": 57, "movie_id": 103, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
916	reviews	206	INSERT	\N	{"id": 206, "text": "I liked the take on Paul's journey to Arrakis, even if it was not perfect.", "rating": 7, "user_id": 68, "movie_id": 103, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
917	reviews	207	INSERT	\N	{"id": 207, "text": "The story around Paul's return to Arrakis kept me engaged for the most part.", "rating": 7, "user_id": 64, "movie_id": 104, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
918	reviews	208	INSERT	\N	{"id": 208, "text": "I was impressed by Paul's return to Arrakis; it held my attention throughout.", "rating": 8, "user_id": 75, "movie_id": 104, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
919	reviews	209	INSERT	\N	{"id": 209, "text": "I was captivated by Paul's return to Arrakis. It made a lasting impression.", "rating": 9, "user_id": 86, "movie_id": 104, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
920	reviews	210	INSERT	\N	{"id": 210, "text": "The film's take on the story of Oppenheimer really stayed with me.", "rating": 8, "user_id": 71, "movie_id": 105, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
921	reviews	211	INSERT	\N	{"id": 211, "text": "This film really shines in its treatment of Barbie questioning her world.", "rating": 9, "user_id": 78, "movie_id": 106, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
922	reviews	212	INSERT	\N	{"id": 212, "text": "The way it explores Barbie questioning her world makes this a favorite of mine.", "rating": 10, "user_id": 89, "movie_id": 106, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
923	reviews	213	INSERT	\N	{"id": 213, "text": "The portrayal of the Osage murders was haunting and unforgettable.", "rating": 10, "user_id": 85, "movie_id": 107, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
924	reviews	214	INSERT	\N	{"id": 214, "text": "The film had promise, but the investigation into the Osage murders left me cold.", "rating": 5, "user_id": 1, "movie_id": 107, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
925	reviews	215	INSERT	\N	{"id": 215, "text": "I liked the investigation into the Osage murders, but wanted more.", "rating": 6, "user_id": 12, "movie_id": 107, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
926	reviews	216	INSERT	\N	{"id": 216, "text": "I was curious about the two families, but not much of it stayed with me.", "rating": 5, "user_id": 92, "movie_id": 108, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
927	reviews	217	INSERT	\N	{"id": 217, "text": "I appreciated the mystery of the imprisonment, though some parts dragged for me.", "rating": 6, "user_id": 4, "movie_id": 109, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
928	reviews	218	INSERT	\N	{"id": 218, "text": "I thought the mystery of the imprisonment worked well, despite a few weak spots.", "rating": 7, "user_id": 15, "movie_id": 109, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
929	reviews	219	INSERT	\N	{"id": 219, "text": "I liked the take on Chihiro in the spirit world, even if it was not perfect.", "rating": 7, "user_id": 11, "movie_id": 110, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
930	reviews	220	INSERT	\N	{"id": 220, "text": "I found a lot to appreciate in the portrayal of Chihiro in the spirit world.", "rating": 8, "user_id": 22, "movie_id": 110, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
931	reviews	221	INSERT	\N	{"id": 221, "text": "The way it explores Chihiro in the spirit world made a real impression on me.", "rating": 9, "user_id": 33, "movie_id": 110, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
932	reviews	222	INSERT	\N	{"id": 222, "text": "I really enjoyed Sophie and the moving castle; it drew me in.", "rating": 8, "user_id": 18, "movie_id": 111, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
933	reviews	223	INSERT	\N	{"id": 223, "text": "This film really shines in its treatment of the siblings' struggle to survive.", "rating": 9, "user_id": 25, "movie_id": 112, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
934	reviews	224	INSERT	\N	{"id": 224, "text": "The siblings' struggle broke my heart. An unforgettable film.", "rating": 10, "user_id": 36, "movie_id": 112, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
935	reviews	225	INSERT	\N	{"id": 225, "text": "The story around the conflict in the forest has stayed with me for a long time.", "rating": 10, "user_id": 32, "movie_id": 113, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
936	reviews	226	INSERT	\N	{"id": 226, "text": "I had mixed feelings about the conflict in the forest. Not really for me.", "rating": 5, "user_id": 43, "movie_id": 113, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
937	reviews	227	INSERT	\N	{"id": 227, "text": "I enjoyed some of the conflict in the forest, but the film felt a little uneven.", "rating": 6, "user_id": 54, "movie_id": 113, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
938	reviews	228	INSERT	\N	{"id": 228, "text": "The film had promise, but the connection between the two strangers left me cold.", "rating": 5, "user_id": 39, "movie_id": 114, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
939	reviews	229	INSERT	\N	{"id": 229, "text": "I liked the take on the attempt to make amends, but it had its weak spots.", "rating": 6, "user_id": 46, "movie_id": 115, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
940	reviews	230	INSERT	\N	{"id": 230, "text": "The film kept me interested, especially the attempt to make amends.", "rating": 7, "user_id": 57, "movie_id": 115, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
941	reviews	231	INSERT	\N	{"id": 231, "text": "The film kept me interested, especially the complications around the apartment.", "rating": 7, "user_id": 53, "movie_id": 116, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
942	reviews	232	INSERT	\N	{"id": 232, "text": "I really enjoyed the complications around the apartment; it drew me in.", "rating": 8, "user_id": 64, "movie_id": 116, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
943	reviews	233	INSERT	\N	{"id": 233, "text": "I loved the complications around the apartment; it made this memorable.", "rating": 9, "user_id": 75, "movie_id": 116, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
944	reviews	234	INSERT	\N	{"id": 234, "text": "I really enjoyed the musicians hiding in the orchestra; it drew me in.", "rating": 8, "user_id": 60, "movie_id": 117, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
945	reviews	235	INSERT	\N	{"id": 235, "text": "I loved the trip with the heiress and reporter; it made this memorable.", "rating": 9, "user_id": 67, "movie_id": 118, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
946	reviews	236	INSERT	\N	{"id": 236, "text": "I loved the trip with the heiress and reporter. An unforgettable film.", "rating": 10, "user_id": 78, "movie_id": 118, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
947	reviews	237	INSERT	\N	{"id": 237, "text": "The story around the friendship in New York has stayed with me for a long time.", "rating": 10, "user_id": 74, "movie_id": 119, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
948	reviews	238	INSERT	\N	{"id": 238, "text": "I found the friendship in New York interesting, but little else clicked.", "rating": 5, "user_id": 85, "movie_id": 119, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
949	reviews	239	INSERT	\N	{"id": 239, "text": "I liked the friendship in New York, but wanted more.", "rating": 6, "user_id": 1, "movie_id": 119, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
950	reviews	240	INSERT	\N	{"id": 240, "text": "The take on the princess exploring Rome left me disappointed overall.", "rating": 5, "user_id": 81, "movie_id": 120, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
951	reviews	241	INSERT	\N	{"id": 241, "text": "I thought the transition to sound in Hollywood was decent, if a little uneven.", "rating": 6, "user_id": 88, "movie_id": 121, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
952	reviews	242	INSERT	\N	{"id": 242, "text": "The film kept me interested, especially the transition to sound in Hollywood.", "rating": 7, "user_id": 4, "movie_id": 121, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
953	reviews	243	INSERT	\N	{"id": 243, "text": "The film kept me interested, especially the family finding its voice.", "rating": 7, "user_id": 95, "movie_id": 122, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
954	reviews	244	INSERT	\N	{"id": 244, "text": "I found myself genuinely invested in the family finding its voice from early on.", "rating": 8, "user_id": 11, "movie_id": 122, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
955	reviews	245	INSERT	\N	{"id": 245, "text": "I found the family finding its voice deeply compelling and could not look away.", "rating": 9, "user_id": 22, "movie_id": 122, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
956	reviews	246	INSERT	\N	{"id": 246, "text": "I found a lot to appreciate in the portrayal of Eliza's transformation.", "rating": 8, "user_id": 7, "movie_id": 123, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
957	reviews	247	INSERT	\N	{"id": 247, "text": "I was captivated by the journalist's life in Rome. It made a lasting impression.", "rating": 9, "user_id": 14, "movie_id": 124, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
958	reviews	248	INSERT	\N	{"id": 248, "text": "The way it explores the journalist's life in Rome makes this a favorite of mine.", "rating": 10, "user_id": 25, "movie_id": 124, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
959	reviews	249	INSERT	\N	{"id": 249, "text": "The film's portrayal of the director's creative crisis is unforgettable to me.", "rating": 10, "user_id": 21, "movie_id": 125, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
960	reviews	250	INSERT	\N	{"id": 250, "text": "I wanted more from the director's creative crisis; it felt uneven to me overall.", "rating": 5, "user_id": 32, "movie_id": 125, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
961	reviews	251	INSERT	\N	{"id": 251, "text": "There is some appeal to the director's creative crisis, but I expected more.", "rating": 6, "user_id": 43, "movie_id": 125, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
962	reviews	252	INSERT	\N	{"id": 252, "text": "I expected more from the nobleman facing political change; it felt quite uneven.", "rating": 5, "user_id": 28, "movie_id": 126, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
963	reviews	253	INSERT	\N	{"id": 253, "text": "I liked the relationship shaped by memory, but wanted more.", "rating": 6, "user_id": 35, "movie_id": 127, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
964	reviews	254	INSERT	\N	{"id": 254, "text": "I enjoyed the relationship shaped by memory, despite some flaws.", "rating": 7, "user_id": 46, "movie_id": 127, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
965	reviews	255	INSERT	\N	{"id": 255, "text": "The film kept me interested, especially the criminal on the run in Paris.", "rating": 7, "user_id": 42, "movie_id": 128, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
966	reviews	256	INSERT	\N	{"id": 256, "text": "For me, the criminal on the run in Paris was the highlight of a very good film.", "rating": 8, "user_id": 53, "movie_id": 128, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
967	reviews	257	INSERT	\N	{"id": 257, "text": "The portrayal of the criminal on the run in Paris made this a standout for me.", "rating": 9, "user_id": 64, "movie_id": 128, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
968	reviews	258	INSERT	\N	{"id": 258, "text": "I found a lot to appreciate in the portrayal of the boy wandering through Paris.", "rating": 8, "user_id": 49, "movie_id": 129, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
969	reviews	259	INSERT	\N	{"id": 259, "text": "I found the journey into the Zone absorbing. This film really stayed with me.", "rating": 9, "user_id": 56, "movie_id": 130, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
970	reviews	260	INSERT	\N	{"id": 260, "text": "The way it explores the journey into the Zone makes this a favorite of mine.", "rating": 10, "user_id": 67, "movie_id": 130, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
971	reviews	261	INSERT	\N	{"id": 261, "text": "I was moved by the memories and dreams. This film is a personal favorite.", "rating": 10, "user_id": 63, "movie_id": 131, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
972	reviews	262	INSERT	\N	{"id": 262, "text": "There were good moments in the memories and dreams, but I was left wanting more.", "rating": 5, "user_id": 74, "movie_id": 131, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
973	reviews	263	INSERT	\N	{"id": 263, "text": "I liked the idea of the memories and dreams; I just wanted a bit more from it.", "rating": 6, "user_id": 85, "movie_id": 131, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
974	reviews	264	INSERT	\N	{"id": 264, "text": "I wanted to connect with the strange space station, but never quite did.", "rating": 5, "user_id": 70, "movie_id": 132, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
975	reviews	265	INSERT	\N	{"id": 265, "text": "I liked the portrayal of war, though a few parts left me wanting more.", "rating": 6, "user_id": 77, "movie_id": 133, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
976	reviews	266	INSERT	\N	{"id": 266, "text": "I thought the portrayal of war worked well, despite a few weak spots.", "rating": 7, "user_id": 88, "movie_id": 133, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
977	reviews	267	INSERT	\N	{"id": 267, "text": "The film kept me interested, especially the knight playing chess with Death.", "rating": 7, "user_id": 84, "movie_id": 134, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
978	reviews	268	INSERT	\N	{"id": 268, "text": "I really enjoyed the knight playing chess with Death; it drew me in.", "rating": 8, "user_id": 95, "movie_id": 134, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
979	reviews	269	INSERT	\N	{"id": 269, "text": "I loved the knight playing chess with Death; it made this memorable.", "rating": 9, "user_id": 11, "movie_id": 134, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
980	reviews	270	INSERT	\N	{"id": 270, "text": "I really enjoyed the professor reflecting on his life; it drew me in.", "rating": 8, "user_id": 91, "movie_id": 135, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
981	reviews	271	INSERT	\N	{"id": 271, "text": "I found the nurse and the actress deeply compelling and could not look away.", "rating": 9, "user_id": 3, "movie_id": 136, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
982	reviews	272	INSERT	\N	{"id": 272, "text": "The way it explores the nurse and the actress makes this a favorite of mine.", "rating": 10, "user_id": 14, "movie_id": 136, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
983	reviews	273	INSERT	\N	{"id": 273, "text": "I loved the painter's life in turbulent times. An unforgettable film.", "rating": 10, "user_id": 10, "movie_id": 137, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
984	reviews	274	INSERT	\N	{"id": 274, "text": "The film had promise, but the painter's life in turbulent times left me cold.", "rating": 5, "user_id": 21, "movie_id": 137, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
985	reviews	275	INSERT	\N	{"id": 275, "text": "I liked the painter's life in turbulent times, but wanted more.", "rating": 6, "user_id": 32, "movie_id": 137, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
986	reviews	276	INSERT	\N	{"id": 276, "text": "I liked the director building his replica city, but the rest fell flat.", "rating": 5, "user_id": 17, "movie_id": 138, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
987	reviews	277	INSERT	\N	{"id": 277, "text": "I thought the mystery surrounding the two women was decent, if a little uneven.", "rating": 6, "user_id": 24, "movie_id": 139, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
988	reviews	278	INSERT	\N	{"id": 278, "text": "The film kept me interested, especially the mystery surrounding the two women.", "rating": 7, "user_id": 35, "movie_id": 139, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
989	reviews	279	INSERT	\N	{"id": 279, "text": "The film kept me interested, especially the attempt to erase a relationship.", "rating": 7, "user_id": 31, "movie_id": 140, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
990	reviews	280	INSERT	\N	{"id": 280, "text": "I really enjoyed the attempt to erase a relationship; it drew me in.", "rating": 8, "user_id": 42, "movie_id": 140, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
991	reviews	281	INSERT	\N	{"id": 281, "text": "I loved the attempt to erase a relationship; it made this memorable.", "rating": 9, "user_id": 53, "movie_id": 140, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
992	reviews	282	INSERT	\N	{"id": 282, "text": "I really enjoyed the search for clues without memory; it drew me in.", "rating": 8, "user_id": 38, "movie_id": 141, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
993	reviews	283	INSERT	\N	{"id": 283, "text": "This film really shines in its treatment of the rivalry between the magicians.", "rating": 9, "user_id": 45, "movie_id": 142, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
994	reviews	284	INSERT	\N	{"id": 284, "text": "I loved the rivalry between the magicians. An unforgettable film.", "rating": 10, "user_id": 56, "movie_id": 142, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
995	reviews	285	INSERT	\N	{"id": 285, "text": "The characters' struggles with addiction hit me hard. Unforgettable.", "rating": 10, "user_id": 52, "movie_id": 143, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
996	reviews	286	INSERT	\N	{"id": 286, "text": "The film had promise, but the characters struggling with addiction left me cold.", "rating": 5, "user_id": 63, "movie_id": 143, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
997	reviews	287	INSERT	\N	{"id": 287, "text": "I liked the characters struggling with addiction, but wanted more.", "rating": 6, "user_id": 74, "movie_id": 143, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
998	reviews	288	INSERT	\N	{"id": 288, "text": "The story had promise, but I struggled to connect with the characters.", "rating": 5, "user_id": 59, "movie_id": 144, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
999	reviews	289	INSERT	\N	{"id": 289, "text": "The film held my interest, but the years of growing up could be stronger.", "rating": 6, "user_id": 66, "movie_id": 145, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
1000	reviews	290	INSERT	\N	{"id": 290, "text": "I liked the take on the years of growing up, even if it was not perfect.", "rating": 7, "user_id": 77, "movie_id": 145, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
1001	reviews	291	INSERT	\N	{"id": 291, "text": "The film kept me interested, especially the actor trying to revive his career.", "rating": 7, "user_id": 73, "movie_id": 146, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
1002	reviews	292	INSERT	\N	{"id": 292, "text": "I really enjoyed the actor trying to revive his career; it drew me in.", "rating": 8, "user_id": 84, "movie_id": 146, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
1003	reviews	293	INSERT	\N	{"id": 293, "text": "I loved the actor trying to revive his career; it made this memorable.", "rating": 9, "user_id": 95, "movie_id": 146, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
1004	reviews	294	INSERT	\N	{"id": 294, "text": "The film's take on the drummer and his teacher really stayed with me.", "rating": 8, "user_id": 80, "movie_id": 147, "created_at": "2026-12-03T13:04:09.841334", "updated_at": "2026-12-03T13:04:09.841334"}	\N	2026-12-03 13:04:09.841334
1005	user_subscriptions	1	INSERT	\N	{"id": 1, "status": "CANCELLED", "plan_id": 3, "user_id": 2, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-03-25T00:00:00", "started_at": "2026-03-15T00:00:00"}	\N	2026-12-03 13:04:09.875019
1006	user_subscriptions	2	INSERT	\N	{"id": 2, "status": "ACTIVE", "plan_id": 1, "user_id": 3, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-05-22T00:00:00", "started_at": "2026-04-22T00:00:00"}	\N	2026-12-03 13:04:09.875019
1007	user_subscriptions	3	INSERT	\N	{"id": 3, "status": "EXPIRED", "plan_id": 2, "user_id": 4, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-11-01T00:00:00", "started_at": "2026-05-01T00:00:00"}	\N	2026-12-03 13:04:09.875019
1008	user_subscriptions	4	INSERT	\N	{"id": 4, "status": "CANCELLED", "plan_id": 3, "user_id": 5, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-06-18T00:00:00", "started_at": "2026-06-08T00:00:00"}	\N	2026-12-03 13:04:09.875019
1009	user_subscriptions	5	INSERT	\N	{"id": 5, "status": "ACTIVE", "plan_id": 1, "user_id": 6, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-08-14T00:00:00", "started_at": "2026-07-15T00:00:00"}	\N	2026-12-03 13:04:09.875019
1010	user_subscriptions	6	INSERT	\N	{"id": 6, "status": "EXPIRED", "plan_id": 2, "user_id": 7, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2027-02-22T00:00:00", "started_at": "2026-08-22T00:00:00"}	\N	2026-12-03 13:04:09.875019
1011	user_subscriptions	7	INSERT	\N	{"id": 7, "status": "CANCELLED", "plan_id": 3, "user_id": 8, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-09-11T00:00:00", "started_at": "2026-09-01T00:00:00"}	\N	2026-12-03 13:04:09.875019
1012	user_subscriptions	8	INSERT	\N	{"id": 8, "status": "ACTIVE", "plan_id": 1, "user_id": 9, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-11-07T00:00:00", "started_at": "2026-10-08T00:00:00"}	\N	2026-12-03 13:04:09.875019
1013	user_subscriptions	9	INSERT	\N	{"id": 9, "status": "EXPIRED", "plan_id": 2, "user_id": 10, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2027-05-15T00:00:00", "started_at": "2026-11-15T00:00:00"}	\N	2026-12-03 13:04:09.875019
1014	user_subscriptions	10	INSERT	\N	{"id": 10, "status": "CANCELLED", "plan_id": 3, "user_id": 11, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2027-01-01T00:00:00", "started_at": "2026-12-22T00:00:00"}	\N	2026-12-03 13:04:09.875019
1015	user_subscriptions	11	INSERT	\N	{"id": 11, "status": "ACTIVE", "plan_id": 1, "user_id": 12, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-01-31T00:00:00", "started_at": "2026-01-01T00:00:00"}	\N	2026-12-03 13:04:09.875019
1016	user_subscriptions	12	INSERT	\N	{"id": 12, "status": "EXPIRED", "plan_id": 2, "user_id": 13, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-08-08T00:00:00", "started_at": "2026-02-08T00:00:00"}	\N	2026-12-03 13:04:09.875019
1017	user_subscriptions	13	INSERT	\N	{"id": 13, "status": "CANCELLED", "plan_id": 3, "user_id": 14, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-03-25T00:00:00", "started_at": "2026-03-15T00:00:00"}	\N	2026-12-03 13:04:09.875019
1018	user_subscriptions	14	INSERT	\N	{"id": 14, "status": "ACTIVE", "plan_id": 1, "user_id": 15, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-05-22T00:00:00", "started_at": "2026-04-22T00:00:00"}	\N	2026-12-03 13:04:09.875019
1019	user_subscriptions	15	INSERT	\N	{"id": 15, "status": "EXPIRED", "plan_id": 2, "user_id": 16, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-11-01T00:00:00", "started_at": "2026-05-01T00:00:00"}	\N	2026-12-03 13:04:09.875019
1020	user_subscriptions	16	INSERT	\N	{"id": 16, "status": "CANCELLED", "plan_id": 3, "user_id": 17, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-06-18T00:00:00", "started_at": "2026-06-08T00:00:00"}	\N	2026-12-03 13:04:09.875019
1021	user_subscriptions	17	INSERT	\N	{"id": 17, "status": "ACTIVE", "plan_id": 1, "user_id": 18, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-08-14T00:00:00", "started_at": "2026-07-15T00:00:00"}	\N	2026-12-03 13:04:09.875019
1022	user_subscriptions	18	INSERT	\N	{"id": 18, "status": "EXPIRED", "plan_id": 2, "user_id": 19, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2027-02-22T00:00:00", "started_at": "2026-08-22T00:00:00"}	\N	2026-12-03 13:04:09.875019
1023	user_subscriptions	19	INSERT	\N	{"id": 19, "status": "CANCELLED", "plan_id": 3, "user_id": 20, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-09-11T00:00:00", "started_at": "2026-09-01T00:00:00"}	\N	2026-12-03 13:04:09.875019
1024	user_subscriptions	20	INSERT	\N	{"id": 20, "status": "ACTIVE", "plan_id": 1, "user_id": 21, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-11-07T00:00:00", "started_at": "2026-10-08T00:00:00"}	\N	2026-12-03 13:04:09.875019
1025	user_subscriptions	21	INSERT	\N	{"id": 21, "status": "EXPIRED", "plan_id": 2, "user_id": 22, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2027-05-15T00:00:00", "started_at": "2026-11-15T00:00:00"}	\N	2026-12-03 13:04:09.875019
1026	user_subscriptions	22	INSERT	\N	{"id": 22, "status": "CANCELLED", "plan_id": 3, "user_id": 23, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2027-01-01T00:00:00", "started_at": "2026-12-22T00:00:00"}	\N	2026-12-03 13:04:09.875019
1027	user_subscriptions	23	INSERT	\N	{"id": 23, "status": "ACTIVE", "plan_id": 1, "user_id": 24, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-01-31T00:00:00", "started_at": "2026-01-01T00:00:00"}	\N	2026-12-03 13:04:09.875019
1028	user_subscriptions	24	INSERT	\N	{"id": 24, "status": "EXPIRED", "plan_id": 2, "user_id": 25, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-08-08T00:00:00", "started_at": "2026-02-08T00:00:00"}	\N	2026-12-03 13:04:09.875019
1029	user_subscriptions	25	INSERT	\N	{"id": 25, "status": "CANCELLED", "plan_id": 3, "user_id": 26, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-03-25T00:00:00", "started_at": "2026-03-15T00:00:00"}	\N	2026-12-03 13:04:09.875019
1030	user_subscriptions	26	INSERT	\N	{"id": 26, "status": "ACTIVE", "plan_id": 1, "user_id": 27, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-05-22T00:00:00", "started_at": "2026-04-22T00:00:00"}	\N	2026-12-03 13:04:09.875019
1031	user_subscriptions	27	INSERT	\N	{"id": 27, "status": "EXPIRED", "plan_id": 2, "user_id": 28, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-11-01T00:00:00", "started_at": "2026-05-01T00:00:00"}	\N	2026-12-03 13:04:09.875019
1032	user_subscriptions	28	INSERT	\N	{"id": 28, "status": "CANCELLED", "plan_id": 3, "user_id": 29, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-06-18T00:00:00", "started_at": "2026-06-08T00:00:00"}	\N	2026-12-03 13:04:09.875019
1033	user_subscriptions	29	INSERT	\N	{"id": 29, "status": "ACTIVE", "plan_id": 1, "user_id": 30, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-08-14T00:00:00", "started_at": "2026-07-15T00:00:00"}	\N	2026-12-03 13:04:09.875019
1034	user_subscriptions	30	INSERT	\N	{"id": 30, "status": "EXPIRED", "plan_id": 2, "user_id": 31, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2027-02-22T00:00:00", "started_at": "2026-08-22T00:00:00"}	\N	2026-12-03 13:04:09.875019
1035	user_subscriptions	31	INSERT	\N	{"id": 31, "status": "CANCELLED", "plan_id": 3, "user_id": 32, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-09-11T00:00:00", "started_at": "2026-09-01T00:00:00"}	\N	2026-12-03 13:04:09.875019
1036	user_subscriptions	32	INSERT	\N	{"id": 32, "status": "ACTIVE", "plan_id": 1, "user_id": 33, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-11-07T00:00:00", "started_at": "2026-10-08T00:00:00"}	\N	2026-12-03 13:04:09.875019
1037	user_subscriptions	33	INSERT	\N	{"id": 33, "status": "EXPIRED", "plan_id": 2, "user_id": 34, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2027-05-15T00:00:00", "started_at": "2026-11-15T00:00:00"}	\N	2026-12-03 13:04:09.875019
1038	user_subscriptions	34	INSERT	\N	{"id": 34, "status": "CANCELLED", "plan_id": 3, "user_id": 35, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2027-01-01T00:00:00", "started_at": "2026-12-22T00:00:00"}	\N	2026-12-03 13:04:09.875019
1039	user_subscriptions	35	INSERT	\N	{"id": 35, "status": "ACTIVE", "plan_id": 1, "user_id": 36, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-01-31T00:00:00", "started_at": "2026-01-01T00:00:00"}	\N	2026-12-03 13:04:09.875019
1040	user_subscriptions	36	INSERT	\N	{"id": 36, "status": "EXPIRED", "plan_id": 2, "user_id": 37, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-08-08T00:00:00", "started_at": "2026-02-08T00:00:00"}	\N	2026-12-03 13:04:09.875019
1041	user_subscriptions	37	INSERT	\N	{"id": 37, "status": "CANCELLED", "plan_id": 3, "user_id": 38, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-03-25T00:00:00", "started_at": "2026-03-15T00:00:00"}	\N	2026-12-03 13:04:09.875019
1042	user_subscriptions	38	INSERT	\N	{"id": 38, "status": "ACTIVE", "plan_id": 1, "user_id": 39, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-05-22T00:00:00", "started_at": "2026-04-22T00:00:00"}	\N	2026-12-03 13:04:09.875019
1043	user_subscriptions	39	INSERT	\N	{"id": 39, "status": "EXPIRED", "plan_id": 2, "user_id": 40, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-11-01T00:00:00", "started_at": "2026-05-01T00:00:00"}	\N	2026-12-03 13:04:09.875019
1044	user_subscriptions	40	INSERT	\N	{"id": 40, "status": "CANCELLED", "plan_id": 3, "user_id": 41, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-06-18T00:00:00", "started_at": "2026-06-08T00:00:00"}	\N	2026-12-03 13:04:09.875019
1045	user_subscriptions	41	INSERT	\N	{"id": 41, "status": "ACTIVE", "plan_id": 1, "user_id": 42, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-08-14T00:00:00", "started_at": "2026-07-15T00:00:00"}	\N	2026-12-03 13:04:09.875019
1046	user_subscriptions	42	INSERT	\N	{"id": 42, "status": "EXPIRED", "plan_id": 2, "user_id": 43, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2027-02-22T00:00:00", "started_at": "2026-08-22T00:00:00"}	\N	2026-12-03 13:04:09.875019
1047	user_subscriptions	43	INSERT	\N	{"id": 43, "status": "CANCELLED", "plan_id": 3, "user_id": 44, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-09-11T00:00:00", "started_at": "2026-09-01T00:00:00"}	\N	2026-12-03 13:04:09.875019
1048	user_subscriptions	44	INSERT	\N	{"id": 44, "status": "ACTIVE", "plan_id": 1, "user_id": 45, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-11-07T00:00:00", "started_at": "2026-10-08T00:00:00"}	\N	2026-12-03 13:04:09.875019
1049	user_subscriptions	45	INSERT	\N	{"id": 45, "status": "EXPIRED", "plan_id": 2, "user_id": 46, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2027-05-15T00:00:00", "started_at": "2026-11-15T00:00:00"}	\N	2026-12-03 13:04:09.875019
1050	user_subscriptions	46	INSERT	\N	{"id": 46, "status": "CANCELLED", "plan_id": 3, "user_id": 47, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2027-01-01T00:00:00", "started_at": "2026-12-22T00:00:00"}	\N	2026-12-03 13:04:09.875019
1051	user_subscriptions	47	INSERT	\N	{"id": 47, "status": "ACTIVE", "plan_id": 1, "user_id": 48, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-01-31T00:00:00", "started_at": "2026-01-01T00:00:00"}	\N	2026-12-03 13:04:09.875019
1052	user_subscriptions	48	INSERT	\N	{"id": 48, "status": "EXPIRED", "plan_id": 2, "user_id": 49, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-08-08T00:00:00", "started_at": "2026-02-08T00:00:00"}	\N	2026-12-03 13:04:09.875019
1053	user_subscriptions	49	INSERT	\N	{"id": 49, "status": "CANCELLED", "plan_id": 3, "user_id": 50, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-03-25T00:00:00", "started_at": "2026-03-15T00:00:00"}	\N	2026-12-03 13:04:09.875019
1054	user_subscriptions	50	INSERT	\N	{"id": 50, "status": "ACTIVE", "plan_id": 1, "user_id": 51, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-05-22T00:00:00", "started_at": "2026-04-22T00:00:00"}	\N	2026-12-03 13:04:09.875019
1055	user_subscriptions	51	INSERT	\N	{"id": 51, "status": "EXPIRED", "plan_id": 2, "user_id": 52, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-11-01T00:00:00", "started_at": "2026-05-01T00:00:00"}	\N	2026-12-03 13:04:09.875019
1056	user_subscriptions	52	INSERT	\N	{"id": 52, "status": "CANCELLED", "plan_id": 3, "user_id": 53, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-06-18T00:00:00", "started_at": "2026-06-08T00:00:00"}	\N	2026-12-03 13:04:09.875019
1057	user_subscriptions	53	INSERT	\N	{"id": 53, "status": "ACTIVE", "plan_id": 1, "user_id": 54, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-08-14T00:00:00", "started_at": "2026-07-15T00:00:00"}	\N	2026-12-03 13:04:09.875019
1058	user_subscriptions	54	INSERT	\N	{"id": 54, "status": "EXPIRED", "plan_id": 2, "user_id": 55, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2027-02-22T00:00:00", "started_at": "2026-08-22T00:00:00"}	\N	2026-12-03 13:04:09.875019
1059	user_subscriptions	55	INSERT	\N	{"id": 55, "status": "CANCELLED", "plan_id": 3, "user_id": 56, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-09-11T00:00:00", "started_at": "2026-09-01T00:00:00"}	\N	2026-12-03 13:04:09.875019
1060	user_subscriptions	56	INSERT	\N	{"id": 56, "status": "ACTIVE", "plan_id": 1, "user_id": 57, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-11-07T00:00:00", "started_at": "2026-10-08T00:00:00"}	\N	2026-12-03 13:04:09.875019
1061	user_subscriptions	57	INSERT	\N	{"id": 57, "status": "EXPIRED", "plan_id": 2, "user_id": 58, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2027-05-15T00:00:00", "started_at": "2026-11-15T00:00:00"}	\N	2026-12-03 13:04:09.875019
1062	user_subscriptions	58	INSERT	\N	{"id": 58, "status": "CANCELLED", "plan_id": 3, "user_id": 59, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2027-01-01T00:00:00", "started_at": "2026-12-22T00:00:00"}	\N	2026-12-03 13:04:09.875019
1063	user_subscriptions	59	INSERT	\N	{"id": 59, "status": "ACTIVE", "plan_id": 1, "user_id": 60, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-01-31T00:00:00", "started_at": "2026-01-01T00:00:00"}	\N	2026-12-03 13:04:09.875019
1064	user_subscriptions	60	INSERT	\N	{"id": 60, "status": "EXPIRED", "plan_id": 2, "user_id": 61, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-08-08T00:00:00", "started_at": "2026-02-08T00:00:00"}	\N	2026-12-03 13:04:09.875019
1065	user_subscriptions	61	INSERT	\N	{"id": 61, "status": "CANCELLED", "plan_id": 3, "user_id": 62, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-03-25T00:00:00", "started_at": "2026-03-15T00:00:00"}	\N	2026-12-03 13:04:09.875019
1066	user_subscriptions	62	INSERT	\N	{"id": 62, "status": "ACTIVE", "plan_id": 1, "user_id": 63, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-05-22T00:00:00", "started_at": "2026-04-22T00:00:00"}	\N	2026-12-03 13:04:09.875019
1067	user_subscriptions	63	INSERT	\N	{"id": 63, "status": "EXPIRED", "plan_id": 2, "user_id": 64, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-11-01T00:00:00", "started_at": "2026-05-01T00:00:00"}	\N	2026-12-03 13:04:09.875019
1068	user_subscriptions	64	INSERT	\N	{"id": 64, "status": "CANCELLED", "plan_id": 3, "user_id": 65, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-06-18T00:00:00", "started_at": "2026-06-08T00:00:00"}	\N	2026-12-03 13:04:09.875019
1069	user_subscriptions	65	INSERT	\N	{"id": 65, "status": "ACTIVE", "plan_id": 1, "user_id": 66, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-08-14T00:00:00", "started_at": "2026-07-15T00:00:00"}	\N	2026-12-03 13:04:09.875019
1070	user_subscriptions	66	INSERT	\N	{"id": 66, "status": "EXPIRED", "plan_id": 2, "user_id": 67, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2027-02-22T00:00:00", "started_at": "2026-08-22T00:00:00"}	\N	2026-12-03 13:04:09.875019
1071	user_subscriptions	67	INSERT	\N	{"id": 67, "status": "CANCELLED", "plan_id": 3, "user_id": 68, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-09-11T00:00:00", "started_at": "2026-09-01T00:00:00"}	\N	2026-12-03 13:04:09.875019
1072	user_subscriptions	68	INSERT	\N	{"id": 68, "status": "ACTIVE", "plan_id": 1, "user_id": 69, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-11-07T00:00:00", "started_at": "2026-10-08T00:00:00"}	\N	2026-12-03 13:04:09.875019
1073	user_subscriptions	69	INSERT	\N	{"id": 69, "status": "EXPIRED", "plan_id": 2, "user_id": 70, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2027-05-15T00:00:00", "started_at": "2026-11-15T00:00:00"}	\N	2026-12-03 13:04:09.875019
1074	user_subscriptions	70	INSERT	\N	{"id": 70, "status": "CANCELLED", "plan_id": 3, "user_id": 71, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2027-01-01T00:00:00", "started_at": "2026-12-22T00:00:00"}	\N	2026-12-03 13:04:09.875019
1075	user_subscriptions	71	INSERT	\N	{"id": 71, "status": "ACTIVE", "plan_id": 1, "user_id": 72, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-01-31T00:00:00", "started_at": "2026-01-01T00:00:00"}	\N	2026-12-03 13:04:09.875019
1076	user_subscriptions	72	INSERT	\N	{"id": 72, "status": "EXPIRED", "plan_id": 2, "user_id": 73, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-08-08T00:00:00", "started_at": "2026-02-08T00:00:00"}	\N	2026-12-03 13:04:09.875019
1077	user_subscriptions	73	INSERT	\N	{"id": 73, "status": "CANCELLED", "plan_id": 3, "user_id": 74, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-03-25T00:00:00", "started_at": "2026-03-15T00:00:00"}	\N	2026-12-03 13:04:09.875019
1078	user_subscriptions	74	INSERT	\N	{"id": 74, "status": "ACTIVE", "plan_id": 1, "user_id": 75, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-05-22T00:00:00", "started_at": "2026-04-22T00:00:00"}	\N	2026-12-03 13:04:09.875019
1079	user_subscriptions	75	INSERT	\N	{"id": 75, "status": "EXPIRED", "plan_id": 2, "user_id": 76, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-11-01T00:00:00", "started_at": "2026-05-01T00:00:00"}	\N	2026-12-03 13:04:09.875019
1080	user_subscriptions	76	INSERT	\N	{"id": 76, "status": "CANCELLED", "plan_id": 3, "user_id": 77, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-06-18T00:00:00", "started_at": "2026-06-08T00:00:00"}	\N	2026-12-03 13:04:09.875019
1081	user_subscriptions	77	INSERT	\N	{"id": 77, "status": "ACTIVE", "plan_id": 1, "user_id": 78, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-08-14T00:00:00", "started_at": "2026-07-15T00:00:00"}	\N	2026-12-03 13:04:09.875019
1082	user_subscriptions	78	INSERT	\N	{"id": 78, "status": "EXPIRED", "plan_id": 2, "user_id": 79, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2027-02-22T00:00:00", "started_at": "2026-08-22T00:00:00"}	\N	2026-12-03 13:04:09.875019
1083	user_subscriptions	79	INSERT	\N	{"id": 79, "status": "CANCELLED", "plan_id": 3, "user_id": 80, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-09-11T00:00:00", "started_at": "2026-09-01T00:00:00"}	\N	2026-12-03 13:04:09.875019
1084	user_subscriptions	80	INSERT	\N	{"id": 80, "status": "ACTIVE", "plan_id": 1, "user_id": 81, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-11-07T00:00:00", "started_at": "2026-10-08T00:00:00"}	\N	2026-12-03 13:04:09.875019
1085	user_subscriptions	81	INSERT	\N	{"id": 81, "status": "EXPIRED", "plan_id": 2, "user_id": 82, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2027-05-15T00:00:00", "started_at": "2026-11-15T00:00:00"}	\N	2026-12-03 13:04:09.875019
1086	user_subscriptions	82	INSERT	\N	{"id": 82, "status": "CANCELLED", "plan_id": 3, "user_id": 83, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2027-01-01T00:00:00", "started_at": "2026-12-22T00:00:00"}	\N	2026-12-03 13:04:09.875019
1087	user_subscriptions	83	INSERT	\N	{"id": 83, "status": "ACTIVE", "plan_id": 1, "user_id": 84, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-01-31T00:00:00", "started_at": "2026-01-01T00:00:00"}	\N	2026-12-03 13:04:09.875019
1088	user_subscriptions	84	INSERT	\N	{"id": 84, "status": "EXPIRED", "plan_id": 2, "user_id": 85, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-08-08T00:00:00", "started_at": "2026-02-08T00:00:00"}	\N	2026-12-03 13:04:09.875019
1089	user_subscriptions	85	INSERT	\N	{"id": 85, "status": "CANCELLED", "plan_id": 3, "user_id": 86, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-03-25T00:00:00", "started_at": "2026-03-15T00:00:00"}	\N	2026-12-03 13:04:09.875019
1090	user_subscriptions	86	INSERT	\N	{"id": 86, "status": "ACTIVE", "plan_id": 1, "user_id": 87, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-05-22T00:00:00", "started_at": "2026-04-22T00:00:00"}	\N	2026-12-03 13:04:09.875019
1091	user_subscriptions	87	INSERT	\N	{"id": 87, "status": "EXPIRED", "plan_id": 2, "user_id": 88, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-11-01T00:00:00", "started_at": "2026-05-01T00:00:00"}	\N	2026-12-03 13:04:09.875019
1092	user_subscriptions	88	INSERT	\N	{"id": 88, "status": "CANCELLED", "plan_id": 3, "user_id": 89, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-06-18T00:00:00", "started_at": "2026-06-08T00:00:00"}	\N	2026-12-03 13:04:09.875019
1093	user_subscriptions	89	INSERT	\N	{"id": 89, "status": "ACTIVE", "plan_id": 1, "user_id": 90, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-08-14T00:00:00", "started_at": "2026-07-15T00:00:00"}	\N	2026-12-03 13:04:09.875019
1094	user_subscriptions	90	INSERT	\N	{"id": 90, "status": "EXPIRED", "plan_id": 2, "user_id": 91, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2027-02-22T00:00:00", "started_at": "2026-08-22T00:00:00"}	\N	2026-12-03 13:04:09.875019
1095	user_subscriptions	91	INSERT	\N	{"id": 91, "status": "CANCELLED", "plan_id": 3, "user_id": 92, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-09-11T00:00:00", "started_at": "2026-09-01T00:00:00"}	\N	2026-12-03 13:04:09.875019
1096	user_subscriptions	92	INSERT	\N	{"id": 92, "status": "ACTIVE", "plan_id": 1, "user_id": 93, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2026-11-07T00:00:00", "started_at": "2026-10-08T00:00:00"}	\N	2026-12-03 13:04:09.875019
1097	user_subscriptions	93	INSERT	\N	{"id": 93, "status": "EXPIRED", "plan_id": 2, "user_id": 94, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2027-05-15T00:00:00", "started_at": "2026-11-15T00:00:00"}	\N	2026-12-03 13:04:09.875019
1098	user_subscriptions	94	INSERT	\N	{"id": 94, "status": "CANCELLED", "plan_id": 3, "user_id": 95, "created_at": "2026-12-03T13:04:09.875019", "expires_at": "2027-01-01T00:00:00", "started_at": "2026-12-22T00:00:00"}	\N	2026-12-03 13:04:09.875019
1099	movie_ai_summaries	1	INSERT	\N	{"id": 1, "model": "deepseek-v4.1-flash", "summary": "The Dark Knight is an action, drama, and thriller film. It follows Batman as he faces a criminal mastermind known as the Joker. The movie stars Christian Bale, Heath Ledger, and Jeremy Renner.", "movie_id": 2, "created_at": "2026-12-03T20:21:01.220956", "updated_at": "2026-12-03T20:21:01.220989"}	\N	2026-12-03 20:21:01.212409
1100	movie_ai_summaries	2	INSERT	\N	{"id": 2, "model": "deepseek-v4.1-flash", "summary": "A team of explorers travels through a wormhole in space. They are searching for a new home for humanity. The film is an adventure, drama, and science fiction story starring Jeremy Renner and Matthew McConaughey.", "movie_id": 3, "created_at": "2026-12-03T20:21:13.435088", "updated_at": "2026-12-03T20:21:13.435105"}	\N	2026-12-03 20:21:13.434492
\.


--
-- Data for Name: creators; Type: TABLE DATA; Schema: moviereview; Owner: -
--

COPY moviereview.creators (id, name, image_url, created_at, updated_at) FROM stdin;
1	Christopher Nolan	https://example.com/creators/christopher-nolan.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
2	Lana Wachowski	https://example.com/creators/lana-wachowski.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
3	Lilly Wachowski	https://example.com/creators/lilly-wachowski.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
4	Quentin Tarantino	https://example.com/creators/quentin-tarantino.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
5	Frank Capra	https://example.com/creators/frank-capra.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
6	Steven Spielberg	https://example.com/creators/steven-spielberg.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
7	James Cameron	https://example.com/creators/james-cameron.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
8	Peter Jackson	https://example.com/creators/peter-jackson.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
9	Joss Whedon	https://example.com/creators/joss-whedon.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
10	Tony Scott	https://example.com/creators/tony-scott.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
11	Ridley Scott	https://example.com/creators/ridley-scott.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
12	Zack Snyder	https://example.com/creators/zack-snyder.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
13	James Gunn	https://example.com/creators/james-gunn.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
14	Ryan Coogler	https://example.com/creators/ryan-coogler.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
15	Scott Derrickson	https://example.com/creators/scott-derrickson.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
16	Taika Waititi	https://example.com/creators/taika-waititi.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
17	Jon Watts	https://example.com/creators/jon-watts.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
18	Anthony Russo	https://example.com/creators/anthony-russo.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
19	Joe Russo	https://example.com/creators/joe-russo.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
20	Patty Jenkins	https://example.com/creators/patty-jenkins.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
21	James Wan	https://example.com/creators/james-wan.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
22	Andres Muschietti	https://example.com/creators/andres-muschietti.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
23	Francis Ford Coppola	https://example.com/creators/francis-ford-coppola.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
24	Martin Scorsese	https://example.com/creators/martin-scorsese.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
25	Stanley Kubrick	https://example.com/creators/stanley-kubrick.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
26	David Lynch	https://example.com/creators/david-lynch.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
27	Guillermo del Toro	https://example.com/creators/guillermo-del-toro.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
28	Denis Villeneuve	https://example.com/creators/denis-villeneuve.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
29	Paul Thomas Anderson	https://example.com/creators/paul-thomas-anderson.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
30	David Fincher	https://example.com/creators/david-fincher.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
31	Alfred Hitchcock	https://example.com/creators/alfred-hitchcock.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
32	Orson Welles	https://example.com/creators/orson-welles.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
33	Stanley Donen	https://example.com/creators/stanley-donen.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
34	John Ford	https://example.com/creators/john-ford.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
35	Howard Hawks	https://example.com/creators/howard-hawks.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
36	John Huston	https://example.com/creators/john-huston.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
37	Michael Curtiz	https://example.com/creators/michael-curtiz.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
38	Billy Wilder	https://example.com/creators/billy-wilder.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
39	William Wyler	https://example.com/creators/william-wyler.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
40	Milos Forman	https://example.com/creators/milos-forman.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
41	Richard Linklater	https://example.com/creators/richard-linklater.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
42	Darren Aronofsky	https://example.com/creators/darren-aronofsky.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
43	Wes Anderson	https://example.com/creators/wes-anderson.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
44	Spike Lee	https://example.com/creators/spike-lee.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
45	Barry Jenkins	https://example.com/creators/barry-jenkins.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
46	Bong Joon-ho	https://example.com/creators/bong-joon-ho.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
47	Hirokazu Koreeda	https://example.com/creators/hirokazu-koreeda.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
48	Ron Howard	https://example.com/creators/ron-howard.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
49	Brad Bird	https://example.com/creators/brad-bird.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
50	Andrew Stanton	https://example.com/creators/andrew-stanton.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
51	John Lasseter	https://example.com/creators/john-lasseter.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
52	Pete Docter	https://example.com/creators/pete-docter.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
53	Walt Disney	https://example.com/creators/walt-disney.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
54	Byron Howard	https://example.com/creators/byron-howard.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
55	Chris Buck	https://example.com/creators/chris-buck.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
56	Ron Clements	https://example.com/creators/ron-clements.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
57	John Musker	https://example.com/creators/john-musker.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
58	Nathan Greno	https://example.com/creators/nathan-greno.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
59	Andrew Adamson	https://example.com/creators/andrew-adamson.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
60	Victor Fleming	https://example.com/creators/victor-fleming.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
61	Jay Roach	https://example.com/creators/jay-roach.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
62	Mike Newell	https://example.com/creators/mike-newell.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
63	Wolfgang Petersen	https://example.com/creators/wolfgang-petersen.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
64	Barry Sonnenfeld	https://example.com/creators/barry-sonnenfeld.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
65	Simon West	https://example.com/creators/simon-west.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
66	John McTiernan	https://example.com/creators/john-mctiernan.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
67	James Mangold	https://example.com/creators/james-mangold.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
68	Paul W.S. Anderson	https://example.com/creators/paul-anderson.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
69	Doug Liman	https://example.com/creators/doug-liman.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
70	Guy Ritchie	https://example.com/creators/guy-ritchie.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
71	Matthew Vaughn	https://example.com/creators/matthew-vaughn.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
72	Rupert Wyatt	https://example.com/creators/rupert-wyatt.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
73	Joe Johnston	https://example.com/creators/joe-johnston.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
74	Jon Favreau	https://example.com/creators/jon-favreau.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
75	Phil Lord	https://example.com/creators/phil-lord.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
76	Christopher Miller	https://example.com/creators/christopher-miller.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
77	Mike Mitchell	https://example.com/creators/mike-mitchell.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
78	Rawson Marshall Thurber	https://example.com/creators/rawson-thurber.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
79	Jake Kasdan	https://example.com/creators/jake-kasdan.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
80	Lexi Alexander	https://example.com/creators/lexi-alexander.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
81	Jonathan Liebesman	https://example.com/creators/jonathan-liebesman.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
82	Kevin Feige	https://example.com/creators/kevin-feige.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
83	Avi Arad	https://example.com/creators/avi-arad.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
84	Jerry Bruckheimer	https://example.com/creators/jerry-bruckheimer.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
85	Michael Bay	https://example.com/creators/michael-bay.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
86	Luc Besson	https://example.com/creators/luc-besson.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
87	Antoine Fuqua	https://example.com/creators/antoine-fuqua.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
88	M. Night Shyamalan	https://example.com/creators/m-night-shyamalan.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
89	Gore Verbinski	https://example.com/creators/gore-verbinski.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
90	John Carpenter	https://example.com/creators/john-carpenter.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
91	Hayao Miyazaki	https://example.com/creators/hayao-miyazaki.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
92	Isao Takahata	https://example.com/creators/isao-takahata.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
93	Satoshi Kon	https://example.com/creators/satoshi-kon.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
94	Makoto Shinkai	https://example.com/creators/makoto-shinkai.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
95	Mamoru Hosoda	https://example.com/creators/mamoru-hosoda.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
96	Yoshiaki Kawajiri	https://example.com/creators/yoshiaki-kawajiri.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
97	Masaki Yuasa	https://example.com/creators/masaki-yuasa.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
98	Kunihiko Ikuhara	https://example.com/creators/kunihiko-ikuhara.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
99	Tomoe Shinohara	https://example.com/creators/tomoe-shinohara.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
100	Paolo Sorrentino	https://example.com/creators/paolo-sorrentino.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
101	Luca Guadagnino	https://example.com/creators/luca-guadagnino.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
102	Jafar Panahi	https://example.com/creators/jafar-panahi.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
103	Asghar Farhadi	https://example.com/creators/asghar-farhadi.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
104	Yorgos Lanthimos	https://example.com/creators/yorgos-lanthimos.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
105	Brady Corbet	https://example.com/creators/brady-corbet.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
106	Karyn Kusama	https://example.com/creators/karyn-kusama.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
107	Ari Aster	https://example.com/creators/ari-aster.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
108	Alex Garland	https://example.com/creators/alex-garland.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
109	Robert Eggers	https://example.com/creators/robert-eggers.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
110	Jeremy Saulnier	https://example.com/creators/jeremy-saulnier.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
111	Ana Lily Amirpour	https://example.com/creators/ana-lily-amirpour.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
112	Kelly Reichardt	https://example.com/creators/kelly-reichardt.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
113	Lynne Ramsay	https://example.com/creators/lynne-ramsay.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
114	S. Craig Zahler	https://example.com/creators/s-craig-zahler.jpg	2026-12-03 13:04:09.651211	2026-12-03 13:04:09.651211
\.


--
-- Data for Name: genres; Type: TABLE DATA; Schema: moviereview; Owner: -
--

COPY moviereview.genres (id, name) FROM stdin;
1	Action
2	Adventure
3	Animation
4	Comedy
5	Crime
6	Drama
7	Family
8	Fantasy
9	Film-Noir
10	Horror
11	Musical
12	Mystery
13	Romance
14	Science Fiction
15	Short
16	Thriller
17	War
18	Western
19	Biography
20	Documentary
21	History
22	Sport
23	Psychological
24	Experimental
25	Surreal
26	Indie
27	Art House
28	Noir
29	Epic
30	Romance Drama
31	Dark Comedy
32	Period Piece
\.


--
-- Data for Name: movie_actors; Type: TABLE DATA; Schema: moviereview; Owner: -
--

COPY moviereview.movie_actors (movie_id, actor_id) FROM stdin;
1	1
1	2
1	29
2	3
2	4
2	29
3	5
3	29
4	6
4	7
5	8
5	9
5	29
6	10
6	29
7	12
7	11
8	14
8	15
8	16
9	14
9	15
9	16
10	18
10	19
10	20
11	18
11	19
11	20
12	18
12	19
12	20
13	21
13	22
14	21
14	22
15	23
15	24
16	25
16	26
16	27
16	28
17	25
17	26
17	27
18	25
18	26
18	27
18	28
19	25
19	29
20	25
20	26
21	25
21	29
22	30
22	29
23	31
23	29
24	32
24	29
25	32
25	29
26	32
26	29
27	32
27	29
28	32
28	29
29	32
29	29
30	33
30	29
31	34
31	35
31	36
31	37
32	38
32	39
33	40
33	29
34	41
34	29
35	42
35	43
36	44
36	45
37	46
37	47
37	48
38	49
38	50
39	51
40	52
40	53
41	54
41	55
41	56
42	57
43	58
44	59
45	60
46	61
47	62
48	63
48	64
49	65
49	66
50	65
50	66
51	67
51	68
52	67
52	68
53	69
54	70
55	71
55	72
56	73
57	74
58	75
59	76
59	77
60	78
60	79
61	80
62	81
62	82
62	83
63	84
63	85
64	86
65	87
65	88
66	89
66	90
66	91
67	92
67	93
68	94
68	95
69	96
69	97
70	98
70	99
71	100
71	29
72	1
72	2
73	3
73	4
74	5
75	6
75	7
76	8
76	9
77	10
77	11
78	12
78	13
79	14
79	15
80	16
80	17
81	18
81	19
82	20
82	21
83	22
83	23
84	24
84	25
85	26
85	27
86	28
86	29
87	30
87	31
88	32
88	33
89	34
89	35
90	36
90	37
91	38
91	39
92	40
92	41
93	42
93	43
94	44
94	45
95	46
95	47
96	48
96	49
97	50
97	51
98	52
98	53
99	54
99	55
100	56
100	57
101	58
101	59
102	60
102	61
103	62
103	63
104	64
104	65
105	66
105	67
106	68
106	69
107	70
107	71
108	72
108	73
109	74
109	75
110	76
110	77
111	78
111	79
112	80
112	81
113	82
113	83
114	84
114	85
115	86
115	87
116	88
116	89
117	90
117	91
118	92
118	93
119	94
119	95
120	96
120	97
121	98
121	99
122	100
122	101
123	102
123	103
124	104
124	105
125	106
125	107
126	108
126	109
127	110
127	1
128	2
128	3
129	4
129	5
130	6
130	7
131	8
131	9
132	10
132	11
133	12
133	13
134	14
134	15
135	16
135	17
136	18
136	19
137	20
137	21
138	22
138	23
139	24
139	25
140	26
140	27
141	28
141	29
142	30
142	31
143	32
143	33
144	34
144	35
145	36
145	37
146	38
146	39
147	40
147	41
\.


--
-- Data for Name: movie_ai_summaries; Type: TABLE DATA; Schema: moviereview; Owner: -
--

COPY moviereview.movie_ai_summaries (id, movie_id, summary, model, created_at, updated_at) FROM stdin;
1	2	The Dark Knight is an action, drama, and thriller film. It follows Batman as he faces a criminal mastermind known as the Joker. The movie stars Christian Bale, Heath Ledger, and Jeremy Renner.	deepseek-v4.1-flash	2026-12-03 20:21:01.220956	2026-12-03 20:21:01.220989
2	3	A team of explorers travels through a wormhole in space. They are searching for a new home for humanity. The film is an adventure, drama, and science fiction story starring Jeremy Renner and Matthew McConaughey.	deepseek-v4.1-flash	2026-12-03 20:21:13.435088	2026-12-03 20:21:13.435105
\.


--
-- Data for Name: movie_creators; Type: TABLE DATA; Schema: moviereview; Owner: -
--

COPY moviereview.movie_creators (movie_id, creator_id) FROM stdin;
1	1
2	1
3	1
4	2
4	3
5	4
6	5
7	6
8	24
9	24
10	8
11	8
12	8
13	7
14	7
15	7
16	18
16	19
17	18
17	19
18	9
19	10
20	11
21	15
22	17
23	17
24	17
25	17
26	16
27	16
28	16
29	14
30	15
31	13
32	21
33	22
34	23
35	20
36	12
37	23
38	32
39	32
40	6
41	6
42	6
43	59
44	59
45	60
46	59
47	59
48	51
49	51
50	51
51	51
52	51
53	51
54	51
55	51
56	51
57	51
58	55
59	55
60	33
61	33
62	33
63	32
64	32
65	32
66	32
67	32
68	32
69	32
70	32
71	6
72	1
73	2
73	3
74	24
75	7
76	8
77	9
78	10
79	11
80	11
81	12
82	13
83	14
84	15
85	16
86	17
87	18
87	19
88	20
89	21
90	22
91	23
92	24
93	25
94	26
95	27
96	28
97	29
98	30
99	31
100	32
101	33
102	34
103	35
104	36
105	37
106	38
107	39
108	40
109	41
110	42
111	43
112	44
113	45
114	46
115	47
116	48
117	49
118	50
119	51
120	52
121	53
122	54
123	55
124	56
125	57
126	58
127	59
128	60
129	61
130	62
131	63
132	64
133	65
134	66
135	67
136	68
137	69
138	70
139	71
140	72
141	73
142	74
143	75
144	76
145	77
146	78
147	79
\.


--
-- Data for Name: movie_genres; Type: TABLE DATA; Schema: moviereview; Owner: -
--

COPY moviereview.movie_genres (movie_id, genre_id) FROM stdin;
1	1
1	14
1	16
1	2
10	2
10	6
10	8
100	1
100	2
100	6
101	17
101	29
101	6
102	19
102	6
103	17
103	23
103	6
104	16
104	23
104	5
105	1
105	14
105	16
106	1
106	14
106	2
107	1
107	14
107	2
108	14
108	2
108	8
109	10
109	16
109	23
11	2
11	6
11	8
110	14
110	2
110	8
111	2
111	29
111	3
112	29
112	3
112	8
113	25
113	3
113	7
114	2
114	25
114	3
115	25
115	3
115	8
116	2
116	25
116	3
117	2
117	25
117	3
118	25
118	3
118	7
119	11
119	4
119	7
12	2
12	6
12	8
120	11
120	4
120	7
121	11
121	2
121	7
122	11
122	4
122	7
123	11
123	2
123	7
124	2
124	32
124	6
125	13
125	2
125	6
126	13
126	2
126	6
127	2
127	32
127	6
128	13
128	2
128	32
129	13
129	32
129	6
13	1
13	14
13	2
130	2
130	26
130	6
131	23
131	26
131	6
132	24
132	27
132	6
133	2
133	25
133	6
134	1
134	29
134	6
135	2
135	32
135	6
136	16
136	23
136	5
137	2
137	32
137	6
138	1
138	2
138	6
139	1
139	2
139	6
14	1
14	14
14	2
140	1
140	2
140	6
141	2
141	32
141	6
142	2
142	32
142	6
143	1
143	2
143	6
144	2
144	31
144	6
145	2
145	32
145	6
146	1
146	2
146	6
147	1
147	2
147	23
15	13
15	2
15	6
16	1
16	14
16	2
17	1
17	14
17	2
18	1
18	6
19	1
19	14
19	6
2	1
2	16
2	6
20	1
20	2
21	1
21	14
21	2
22	1
22	14
22	2
23	1
23	14
23	2
24	1
24	17
24	6
25	1
25	17
25	6
26	1
26	17
26	6
27	1
27	2
27	6
28	1
28	6
29	1
29	14
29	6
3	14
3	2
3	6
30	1
30	6
31	1
31	2
32	1
32	2
33	1
33	2
34	1
34	2
35	2
35	6
35	8
36	1
36	17
36	6
37	1
37	16
37	6
38	1
38	2
38	6
39	1
39	2
4	1
4	14
4	16
40	2
40	3
40	7
41	2
41	3
41	7
42	2
42	3
42	7
43	3
43	4
43	7
44	3
44	4
44	7
45	2
45	3
45	7
46	11
46	3
46	7
47	2
47	3
47	7
48	3
48	4
48	7
49	3
49	4
49	7
5	16
5	5
5	6
50	3
50	4
50	7
51	3
51	4
51	7
52	3
52	4
52	7
53	3
53	4
53	7
54	3
54	4
54	7
55	3
55	4
55	7
56	11
56	3
56	7
57	11
57	13
57	6
58	11
58	13
58	6
59	16
59	6
59	9
6	13
6	6
60	16
60	6
61	2
61	6
61	8
62	16
62	5
62	6
63	16
63	6
64	2
64	6
64	8
65	10
65	16
65	6
66	2
66	6
66	8
67	16
67	6
67	9
68	16
68	5
68	6
69	1
69	16
69	6
7	16
7	6
70	1
70	2
70	6
71	1
71	2
71	6
72	1
72	14
72	2
73	1
73	14
73	2
74	16
74	5
74	6
75	1
75	18
75	6
76	1
76	2
76	6
77	1
77	2
77	6
78	1
78	18
78	6
79	2
79	6
8	16
8	5
8	6
80	1
80	16
80	6
81	13
81	2
81	6
82	1
82	16
82	6
83	1
83	2
83	6
84	13
84	2
84	6
85	1
85	14
85	2
86	13
86	2
86	6
87	1
87	16
87	6
88	1
88	2
88	6
89	1
89	2
89	6
9	16
9	5
9	6
90	1
90	2
90	6
91	1
91	2
91	6
92	1
92	2
92	6
93	13
93	2
93	6
94	1
94	2
94	6
95	1
95	2
95	6
96	1
96	2
96	6
97	1
97	2
97	6
98	1
98	2
98	6
99	1
99	2
99	6
\.


--
-- Data for Name: movie_watchlists; Type: TABLE DATA; Schema: moviereview; Owner: -
--

COPY moviereview.movie_watchlists (watchlist_id, movie_id, added_at) FROM stdin;
1	9	2026-12-03 13:04:09.815249
1	22	2026-12-03 13:04:09.815249
2	16	2026-12-03 13:04:09.815249
2	29	2026-12-03 13:04:09.815249
2	42	2026-12-03 13:04:09.815249
3	23	2026-12-03 13:04:09.815249
4	30	2026-12-03 13:04:09.815249
4	43	2026-12-03 13:04:09.815249
5	37	2026-12-03 13:04:09.815249
5	50	2026-12-03 13:04:09.815249
5	63	2026-12-03 13:04:09.815249
6	44	2026-12-03 13:04:09.815249
7	51	2026-12-03 13:04:09.815249
7	64	2026-12-03 13:04:09.815249
8	58	2026-12-03 13:04:09.815249
8	71	2026-12-03 13:04:09.815249
8	84	2026-12-03 13:04:09.815249
9	65	2026-12-03 13:04:09.815249
10	72	2026-12-03 13:04:09.815249
10	85	2026-12-03 13:04:09.815249
11	79	2026-12-03 13:04:09.815249
11	92	2026-12-03 13:04:09.815249
11	105	2026-12-03 13:04:09.815249
12	86	2026-12-03 13:04:09.815249
13	93	2026-12-03 13:04:09.815249
13	106	2026-12-03 13:04:09.815249
14	100	2026-12-03 13:04:09.815249
14	113	2026-12-03 13:04:09.815249
14	126	2026-12-03 13:04:09.815249
15	107	2026-12-03 13:04:09.815249
16	114	2026-12-03 13:04:09.815249
16	127	2026-12-03 13:04:09.815249
17	121	2026-12-03 13:04:09.815249
17	134	2026-12-03 13:04:09.815249
17	147	2026-12-03 13:04:09.815249
18	128	2026-12-03 13:04:09.815249
19	135	2026-12-03 13:04:09.815249
19	1	2026-12-03 13:04:09.815249
20	142	2026-12-03 13:04:09.815249
20	8	2026-12-03 13:04:09.815249
20	21	2026-12-03 13:04:09.815249
21	2	2026-12-03 13:04:09.815249
22	9	2026-12-03 13:04:09.815249
22	22	2026-12-03 13:04:09.815249
23	16	2026-12-03 13:04:09.815249
23	29	2026-12-03 13:04:09.815249
23	42	2026-12-03 13:04:09.815249
24	23	2026-12-03 13:04:09.815249
25	30	2026-12-03 13:04:09.815249
25	43	2026-12-03 13:04:09.815249
26	37	2026-12-03 13:04:09.815249
26	50	2026-12-03 13:04:09.815249
26	63	2026-12-03 13:04:09.815249
27	44	2026-12-03 13:04:09.815249
28	51	2026-12-03 13:04:09.815249
28	64	2026-12-03 13:04:09.815249
29	58	2026-12-03 13:04:09.815249
29	71	2026-12-03 13:04:09.815249
29	84	2026-12-03 13:04:09.815249
30	65	2026-12-03 13:04:09.815249
31	72	2026-12-03 13:04:09.815249
31	85	2026-12-03 13:04:09.815249
32	79	2026-12-03 13:04:09.815249
32	92	2026-12-03 13:04:09.815249
32	105	2026-12-03 13:04:09.815249
33	86	2026-12-03 13:04:09.815249
34	93	2026-12-03 13:04:09.815249
34	106	2026-12-03 13:04:09.815249
35	100	2026-12-03 13:04:09.815249
35	113	2026-12-03 13:04:09.815249
35	126	2026-12-03 13:04:09.815249
36	107	2026-12-03 13:04:09.815249
37	114	2026-12-03 13:04:09.815249
37	127	2026-12-03 13:04:09.815249
38	121	2026-12-03 13:04:09.815249
38	134	2026-12-03 13:04:09.815249
38	147	2026-12-03 13:04:09.815249
39	128	2026-12-03 13:04:09.815249
40	135	2026-12-03 13:04:09.815249
40	1	2026-12-03 13:04:09.815249
41	142	2026-12-03 13:04:09.815249
41	8	2026-12-03 13:04:09.815249
41	21	2026-12-03 13:04:09.815249
42	2	2026-12-03 13:04:09.815249
43	9	2026-12-03 13:04:09.815249
43	22	2026-12-03 13:04:09.815249
44	16	2026-12-03 13:04:09.815249
44	29	2026-12-03 13:04:09.815249
44	42	2026-12-03 13:04:09.815249
45	23	2026-12-03 13:04:09.815249
46	30	2026-12-03 13:04:09.815249
46	43	2026-12-03 13:04:09.815249
47	37	2026-12-03 13:04:09.815249
47	50	2026-12-03 13:04:09.815249
47	63	2026-12-03 13:04:09.815249
48	44	2026-12-03 13:04:09.815249
49	51	2026-12-03 13:04:09.815249
49	64	2026-12-03 13:04:09.815249
50	58	2026-12-03 13:04:09.815249
50	71	2026-12-03 13:04:09.815249
50	84	2026-12-03 13:04:09.815249
51	65	2026-12-03 13:04:09.815249
52	72	2026-12-03 13:04:09.815249
52	85	2026-12-03 13:04:09.815249
53	79	2026-12-03 13:04:09.815249
53	92	2026-12-03 13:04:09.815249
53	105	2026-12-03 13:04:09.815249
54	86	2026-12-03 13:04:09.815249
55	93	2026-12-03 13:04:09.815249
55	106	2026-12-03 13:04:09.815249
56	100	2026-12-03 13:04:09.815249
56	113	2026-12-03 13:04:09.815249
56	126	2026-12-03 13:04:09.815249
57	107	2026-12-03 13:04:09.815249
58	114	2026-12-03 13:04:09.815249
58	127	2026-12-03 13:04:09.815249
59	121	2026-12-03 13:04:09.815249
59	134	2026-12-03 13:04:09.815249
59	147	2026-12-03 13:04:09.815249
60	128	2026-12-03 13:04:09.815249
61	135	2026-12-03 13:04:09.815249
61	1	2026-12-03 13:04:09.815249
62	142	2026-12-03 13:04:09.815249
62	8	2026-12-03 13:04:09.815249
62	21	2026-12-03 13:04:09.815249
63	2	2026-12-03 13:04:09.815249
64	9	2026-12-03 13:04:09.815249
64	22	2026-12-03 13:04:09.815249
65	16	2026-12-03 13:04:09.815249
65	29	2026-12-03 13:04:09.815249
65	42	2026-12-03 13:04:09.815249
66	23	2026-12-03 13:04:09.815249
67	30	2026-12-03 13:04:09.815249
67	43	2026-12-03 13:04:09.815249
68	37	2026-12-03 13:04:09.815249
68	50	2026-12-03 13:04:09.815249
68	63	2026-12-03 13:04:09.815249
69	44	2026-12-03 13:04:09.815249
70	51	2026-12-03 13:04:09.815249
70	64	2026-12-03 13:04:09.815249
71	58	2026-12-03 13:04:09.815249
71	71	2026-12-03 13:04:09.815249
71	84	2026-12-03 13:04:09.815249
72	65	2026-12-03 13:04:09.815249
73	72	2026-12-03 13:04:09.815249
73	85	2026-12-03 13:04:09.815249
74	79	2026-12-03 13:04:09.815249
74	92	2026-12-03 13:04:09.815249
74	105	2026-12-03 13:04:09.815249
75	86	2026-12-03 13:04:09.815249
76	93	2026-12-03 13:04:09.815249
76	106	2026-12-03 13:04:09.815249
77	100	2026-12-03 13:04:09.815249
77	113	2026-12-03 13:04:09.815249
77	126	2026-12-03 13:04:09.815249
78	107	2026-12-03 13:04:09.815249
79	114	2026-12-03 13:04:09.815249
79	127	2026-12-03 13:04:09.815249
80	121	2026-12-03 13:04:09.815249
80	134	2026-12-03 13:04:09.815249
80	147	2026-12-03 13:04:09.815249
81	128	2026-12-03 13:04:09.815249
82	135	2026-12-03 13:04:09.815249
82	1	2026-12-03 13:04:09.815249
83	142	2026-12-03 13:04:09.815249
83	8	2026-12-03 13:04:09.815249
83	21	2026-12-03 13:04:09.815249
84	2	2026-12-03 13:04:09.815249
85	9	2026-12-03 13:04:09.815249
85	22	2026-12-03 13:04:09.815249
86	16	2026-12-03 13:04:09.815249
86	29	2026-12-03 13:04:09.815249
86	42	2026-12-03 13:04:09.815249
87	23	2026-12-03 13:04:09.815249
88	30	2026-12-03 13:04:09.815249
88	43	2026-12-03 13:04:09.815249
89	37	2026-12-03 13:04:09.815249
89	50	2026-12-03 13:04:09.815249
89	63	2026-12-03 13:04:09.815249
90	44	2026-12-03 13:04:09.815249
91	51	2026-12-03 13:04:09.815249
91	64	2026-12-03 13:04:09.815249
92	58	2026-12-03 13:04:09.815249
92	71	2026-12-03 13:04:09.815249
92	84	2026-12-03 13:04:09.815249
93	65	2026-12-03 13:04:09.815249
94	72	2026-12-03 13:04:09.815249
94	85	2026-12-03 13:04:09.815249
95	79	2026-12-03 13:04:09.815249
95	92	2026-12-03 13:04:09.815249
95	105	2026-12-03 13:04:09.815249
96	86	2026-12-03 13:04:09.815249
97	93	2026-12-03 13:04:09.815249
97	106	2026-12-03 13:04:09.815249
98	100	2026-12-03 13:04:09.815249
98	113	2026-12-03 13:04:09.815249
98	126	2026-12-03 13:04:09.815249
99	107	2026-12-03 13:04:09.815249
100	114	2026-12-03 13:04:09.815249
100	127	2026-12-03 13:04:09.815249
101	121	2026-12-03 13:04:09.815249
101	134	2026-12-03 13:04:09.815249
101	147	2026-12-03 13:04:09.815249
102	128	2026-12-03 13:04:09.815249
103	135	2026-12-03 13:04:09.815249
103	1	2026-12-03 13:04:09.815249
104	142	2026-12-03 13:04:09.815249
104	8	2026-12-03 13:04:09.815249
104	21	2026-12-03 13:04:09.815249
105	2	2026-12-03 13:04:09.815249
106	9	2026-12-03 13:04:09.815249
106	22	2026-12-03 13:04:09.815249
107	16	2026-12-03 13:04:09.815249
107	29	2026-12-03 13:04:09.815249
107	42	2026-12-03 13:04:09.815249
108	23	2026-12-03 13:04:09.815249
109	30	2026-12-03 13:04:09.815249
109	43	2026-12-03 13:04:09.815249
110	37	2026-12-03 13:04:09.815249
110	50	2026-12-03 13:04:09.815249
110	63	2026-12-03 13:04:09.815249
111	44	2026-12-03 13:04:09.815249
112	51	2026-12-03 13:04:09.815249
112	64	2026-12-03 13:04:09.815249
113	58	2026-12-03 13:04:09.815249
113	71	2026-12-03 13:04:09.815249
113	84	2026-12-03 13:04:09.815249
114	65	2026-12-03 13:04:09.815249
115	72	2026-12-03 13:04:09.815249
115	85	2026-12-03 13:04:09.815249
116	79	2026-12-03 13:04:09.815249
116	92	2026-12-03 13:04:09.815249
116	105	2026-12-03 13:04:09.815249
117	86	2026-12-03 13:04:09.815249
118	93	2026-12-03 13:04:09.815249
118	106	2026-12-03 13:04:09.815249
119	100	2026-12-03 13:04:09.815249
119	113	2026-12-03 13:04:09.815249
119	126	2026-12-03 13:04:09.815249
120	107	2026-12-03 13:04:09.815249
121	114	2026-12-03 13:04:09.815249
121	127	2026-12-03 13:04:09.815249
122	121	2026-12-03 13:04:09.815249
122	134	2026-12-03 13:04:09.815249
122	147	2026-12-03 13:04:09.815249
123	128	2026-12-03 13:04:09.815249
124	135	2026-12-03 13:04:09.815249
124	1	2026-12-03 13:04:09.815249
125	142	2026-12-03 13:04:09.815249
125	8	2026-12-03 13:04:09.815249
125	21	2026-12-03 13:04:09.815249
126	2	2026-12-03 13:04:09.815249
127	9	2026-12-03 13:04:09.815249
127	22	2026-12-03 13:04:09.815249
128	16	2026-12-03 13:04:09.815249
128	29	2026-12-03 13:04:09.815249
128	42	2026-12-03 13:04:09.815249
129	23	2026-12-03 13:04:09.815249
130	30	2026-12-03 13:04:09.815249
130	43	2026-12-03 13:04:09.815249
131	37	2026-12-03 13:04:09.815249
131	50	2026-12-03 13:04:09.815249
131	63	2026-12-03 13:04:09.815249
132	44	2026-12-03 13:04:09.815249
133	51	2026-12-03 13:04:09.815249
133	64	2026-12-03 13:04:09.815249
134	58	2026-12-03 13:04:09.815249
134	71	2026-12-03 13:04:09.815249
134	84	2026-12-03 13:04:09.815249
135	65	2026-12-03 13:04:09.815249
136	72	2026-12-03 13:04:09.815249
136	85	2026-12-03 13:04:09.815249
137	79	2026-12-03 13:04:09.815249
137	92	2026-12-03 13:04:09.815249
137	105	2026-12-03 13:04:09.815249
138	86	2026-12-03 13:04:09.815249
139	93	2026-12-03 13:04:09.815249
139	106	2026-12-03 13:04:09.815249
140	100	2026-12-03 13:04:09.815249
140	113	2026-12-03 13:04:09.815249
140	126	2026-12-03 13:04:09.815249
141	107	2026-12-03 13:04:09.815249
142	114	2026-12-03 13:04:09.815249
142	127	2026-12-03 13:04:09.815249
143	121	2026-12-03 13:04:09.815249
143	134	2026-12-03 13:04:09.815249
143	147	2026-12-03 13:04:09.815249
144	128	2026-12-03 13:04:09.815249
145	135	2026-12-03 13:04:09.815249
145	1	2026-12-03 13:04:09.815249
146	142	2026-12-03 13:04:09.815249
146	8	2026-12-03 13:04:09.815249
146	21	2026-12-03 13:04:09.815249
147	2	2026-12-03 13:04:09.815249
148	9	2026-12-03 13:04:09.815249
148	22	2026-12-03 13:04:09.815249
149	16	2026-12-03 13:04:09.815249
149	29	2026-12-03 13:04:09.815249
149	42	2026-12-03 13:04:09.815249
150	23	2026-12-03 13:04:09.815249
151	30	2026-12-03 13:04:09.815249
151	43	2026-12-03 13:04:09.815249
152	37	2026-12-03 13:04:09.815249
152	50	2026-12-03 13:04:09.815249
152	63	2026-12-03 13:04:09.815249
153	44	2026-12-03 13:04:09.815249
154	51	2026-12-03 13:04:09.815249
154	64	2026-12-03 13:04:09.815249
155	58	2026-12-03 13:04:09.815249
155	71	2026-12-03 13:04:09.815249
155	84	2026-12-03 13:04:09.815249
156	65	2026-12-03 13:04:09.815249
157	72	2026-12-03 13:04:09.815249
157	85	2026-12-03 13:04:09.815249
158	79	2026-12-03 13:04:09.815249
158	92	2026-12-03 13:04:09.815249
158	105	2026-12-03 13:04:09.815249
159	86	2026-12-03 13:04:09.815249
160	93	2026-12-03 13:04:09.815249
160	106	2026-12-03 13:04:09.815249
161	100	2026-12-03 13:04:09.815249
161	113	2026-12-03 13:04:09.815249
161	126	2026-12-03 13:04:09.815249
162	107	2026-12-03 13:04:09.815249
163	114	2026-12-03 13:04:09.815249
163	127	2026-12-03 13:04:09.815249
164	121	2026-12-03 13:04:09.815249
164	134	2026-12-03 13:04:09.815249
164	147	2026-12-03 13:04:09.815249
165	128	2026-12-03 13:04:09.815249
166	135	2026-12-03 13:04:09.815249
166	1	2026-12-03 13:04:09.815249
167	142	2026-12-03 13:04:09.815249
167	8	2026-12-03 13:04:09.815249
167	21	2026-12-03 13:04:09.815249
168	2	2026-12-03 13:04:09.815249
169	9	2026-12-03 13:04:09.815249
169	22	2026-12-03 13:04:09.815249
170	16	2026-12-03 13:04:09.815249
170	29	2026-12-03 13:04:09.815249
170	42	2026-12-03 13:04:09.815249
171	23	2026-12-03 13:04:09.815249
172	30	2026-12-03 13:04:09.815249
172	43	2026-12-03 13:04:09.815249
173	37	2026-12-03 13:04:09.815249
173	50	2026-12-03 13:04:09.815249
173	63	2026-12-03 13:04:09.815249
174	44	2026-12-03 13:04:09.815249
175	51	2026-12-03 13:04:09.815249
175	64	2026-12-03 13:04:09.815249
176	58	2026-12-03 13:04:09.815249
176	71	2026-12-03 13:04:09.815249
176	84	2026-12-03 13:04:09.815249
177	65	2026-12-03 13:04:09.815249
178	72	2026-12-03 13:04:09.815249
178	85	2026-12-03 13:04:09.815249
179	79	2026-12-03 13:04:09.815249
179	92	2026-12-03 13:04:09.815249
179	105	2026-12-03 13:04:09.815249
180	86	2026-12-03 13:04:09.815249
181	93	2026-12-03 13:04:09.815249
181	106	2026-12-03 13:04:09.815249
182	100	2026-12-03 13:04:09.815249
182	113	2026-12-03 13:04:09.815249
182	126	2026-12-03 13:04:09.815249
183	107	2026-12-03 13:04:09.815249
184	114	2026-12-03 13:04:09.815249
184	127	2026-12-03 13:04:09.815249
185	121	2026-12-03 13:04:09.815249
185	134	2026-12-03 13:04:09.815249
185	147	2026-12-03 13:04:09.815249
186	128	2026-12-03 13:04:09.815249
187	135	2026-12-03 13:04:09.815249
187	1	2026-12-03 13:04:09.815249
188	142	2026-12-03 13:04:09.815249
188	8	2026-12-03 13:04:09.815249
188	21	2026-12-03 13:04:09.815249
189	2	2026-12-03 13:04:09.815249
190	9	2026-12-03 13:04:09.815249
190	22	2026-12-03 13:04:09.815249
191	16	2026-12-03 13:04:09.815249
191	29	2026-12-03 13:04:09.815249
191	42	2026-12-03 13:04:09.815249
192	23	2026-12-03 13:04:09.815249
\.


--
-- Data for Name: movies; Type: TABLE DATA; Schema: moviereview; Owner: -
--

COPY moviereview.movies (id, title, release_year, description, poster_url, trailer_url, duration_minutes, created_at, updated_at) FROM stdin;
1	Inception	2010	A thief who steals corporate secrets through dream-sharing technology is given the task of planting an idea.	https://example.com/posters/inception.jpg	https://example.com/trailers/inception.mp4	148	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
2	The Dark Knight	2008	Batman faces a criminal mastermind known as the Joker.	https://example.com/posters/dark-knight.jpg	https://example.com/trailers/dark-knight.mp4	152	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
3	Interstellar	2014	A team of explorers travels through a wormhole in space in search of a new home for humanity.	https://example.com/posters/interstellar.jpg	https://example.com/trailers/interstellar.mp4	169	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
4	The Matrix	1999	A hacker discovers that reality is a simulated world.	https://example.com/posters/matrix.jpg	https://example.com/trailers/matrix.mp4	136	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
5	Pulp Fiction	1994	Several interconnected stories unfold around criminals and a mysterious briefcase.	https://example.com/posters/pulp-fiction.jpg	https://example.com/trailers/pulp-fiction.mp4	154	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
6	Forrest Gump	1994	The life story of a man with a low IQ but a high sense of morality and strong character.	https://example.com/posters/forrest-gump.jpg	https://example.com/trailers/forrest-gump.mp4	142	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
7	The Shawshank Redemption	1994	Two imprisoned men bond over a number of years, finding solace and eventual redemption through acts of common decency.	https://example.com/posters/shawshank.jpg	https://example.com/trailers/shawshank.mp4	142	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
8	The Godfather	1972	The aging patriarch of an organized crime dynasty transfers control of his clandestine empire to his youngest and least likely son.	https://example.com/posters/godfather.jpg	https://example.com/trailers/godfather.mp4	175	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
9	The Godfather Part II	1974	The continuation of the saga of the Corleone crime family, paralleling the rise of Vito Corleone and the fall of Michael Corleone.	https://example.com/posters/godfather2.jpg	https://example.com/trailers/godfather2.mp4	202	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
10	The Lord of the Rings: The Fellowship of the Ring	2001	A hobbit is tasked with taking the One Ring to the fires of Mount Doom to destroy it.	https://example.com/posters/lotr1.jpg	https://example.com/trailers/lotr1.mp4	178	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
11	The Lord of the Rings: The Two Towers	2002	While Frodo and Sam continue towards Mount Doom, the rest of the Fellowship fights off the forces of Saruman.	https://example.com/posters/lotr2.jpg	https://example.com/trailers/lotr2.mp4	179	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
12	The Lord of the Rings: The Return of the King	2003	The final assault on Mordor begins as Middle-earth hangs in the balance. Will the Ring be destroyed?	https://example.com/posters/lotr3.jpg	https://example.com/trailers/lotr3.mp4	201	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
13	Avatar	2009	A paraplegic Marine dispatched to the moon Pandora on a unique mission becomes torn between following his orders and protecting the world he feels is his home.	https://example.com/posters/avatar.jpg	https://example.com/trailers/avatar.mp4	162	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
14	Avatar: The Way of Water	2022	Jake Sully and Neytiri have formed a family and are doing everything to stay together. When an ancient threat resurfaces, they travel to the shallow seas of Pandora to protect their family.	https://example.com/posters/avatar2.jpg	https://example.com/trailers/avatar2.mp4	192	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
15	Titanic	1997	A seventeen-year-old aristocrat falls in love with a kind but poor artist aboard the luxurious Titanic, which is doomed to sink.	https://example.com/posters/titanic.jpg	https://example.com/trailers/titanic.mp4	194	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
16	Avengers: Endgame	2019	The Avengers assemble once more to reverse Thanos' actions and restore balance to the universe.	https://example.com/posters/endgame.jpg	https://example.com/trailers/endgame.mp4	181	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
17	Avengers: Infinity War	2018	The Avengers and their allies must be willing to sacrifice all in an attempt to defeat the powerful Thanos before his blitz of destruction and ruin puts an end to the universe.	https://example.com/posters/infinitywar.jpg	https://example.com/trailers/infinitywar.mp4	149	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
18	The Avengers	2012	The Avengers unite to fight an alien invasion.	https://example.com/posters/avengers.jpg	https://example.com/trailers/avengers.mp4	143	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
19	Avengers: Age of Ultron	2015	The Avengers fight to stop an artificial intelligence called Ultron from destroying the world.	https://example.com/posters/ultron.jpg	https://example.com/trailers/ultron.mp4	141	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
20	Iron Man	2008	After being held captive in an Afghan cave, billionaire engineer Tony Stark creates a unique weaponized suit of armor to fight evil.	https://example.com/posters/ironman.jpg	https://example.com/trailers/ironman.mp4	126	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
21	The Amazing Spider-Man	2012	Peter Parker finds himself with superhuman powers and uses them to fight crime as Spider-Man.	https://example.com/posters/amazingspiderman.jpg	https://example.com/trailers/amazingspiderman.mp4	136	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
22	Spider-Man: Homecoming	2017	Peter Parker balances his life as an ordinary high school student and his superhero alter ego Spider-Man.	https://example.com/posters/homecoming.jpg	https://example.com/trailers/homecoming.mp4	133	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
23	Spider-Man: No Way Home	2021	With Spider-Man's identity now revealed, Peter asks Doctor Strange for help. When Strange's spell goes wrong, dangerous villains from other worlds start appearing.	https://example.com/posters/nowayname.jpg	https://example.com/trailers/nowayname.mp4	159	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
24	Captain America: The First Avenger	2011	Steve Rogers, a weak man from Brooklyn, is enhanced to the peak of human perfection and becomes a superhero to fight in World War II.	https://example.com/posters/captainamerica1.jpg	https://example.com/trailers/captainamerica1.mp4	124	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
25	Captain America: The Winter Soldier	2014	Steve Rogers must uncover the truth behind a political conspiracy while fighting a mysterious assassin known as the Winter Soldier.	https://example.com/posters/wintersoldier.jpg	https://example.com/trailers/wintersoldier.mp4	136	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
26	Thor	2011	An arrogant god is cast down from Asgard and must learn to become worthy of his power.	https://example.com/posters/thor.jpg	https://example.com/trailers/thor.mp4	115	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
27	Thor: The Dark World	2013	Thor must protect the Nine Realms from destruction at the hands of an ancient enemy.	https://example.com/posters/thordarkworld.jpg	https://example.com/trailers/thordarkworld.mp4	112	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
28	Thor: Ragnarok	2017	Thor must save his people from the destruction of Asgard by fighting the goddess of death, Hela.	https://example.com/posters/ragnarok.jpg	https://example.com/trailers/ragnarok.mp4	130	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
29	Black Panther	2018	T'Challa, king of Wakanda, must defend his nation from threats both foreign and domestic.	https://example.com/posters/blackpanther.jpg	https://example.com/trailers/blackpanther.mp4	134	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
30	Doctor Strange	2016	A neurosurgeon discovers the existence of alternate dimensions and the hidden world of magic.	https://example.com/posters/doctorstrange.jpg	https://example.com/trailers/doctorstrange.mp4	115	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
31	Guardians of the Galaxy	2014	A group of misfits must come together to stop a fanatical villain from obtaining a powerful artifact.	https://example.com/posters/gotg.jpg	https://example.com/trailers/gotg.mp4	121	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
32	Ant-Man	2015	A burglar is given the chance to become a superhero with a suit that can shrink him to the size of an ant.	https://example.com/posters/antman.jpg	https://example.com/trailers/antman.mp4	117	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
33	Captain Marvel	2019	An Air Force pilot discovers that she is one of the universe's most powerful beings.	https://example.com/posters/captainmarvel.jpg	https://example.com/trailers/captainmarvel.mp4	123	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
34	Black Widow	2021	Natasha Romanoff must confront her past as a Russian spy.	https://example.com/posters/blackwidow.jpg	https://example.com/trailers/blackwidow.mp4	134	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
35	Wonder Woman	2017	An Amazonian princess uses her superhuman powers to stop World War I.	https://example.com/posters/wonderwoman.jpg	https://example.com/trailers/wonderwoman.mp4	141	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
36	Aquaman	2018	Arthur Curry must embrace his destiny as the King of the Seas.	https://example.com/posters/aquaman.jpg	https://example.com/trailers/aquaman.mp4	143	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
37	The Flash	2023	Barry Allen discovers he can run at superhuman speeds and uses his powers to fight crime.	https://example.com/posters/flash.jpg	https://example.com/trailers/flash.mp4	144	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
38	Batman Begins	2005	Bruce Wayne transforms into Batman to fight crime in Gotham City.	https://example.com/posters/batmanbegins.jpg	https://example.com/trailers/batmanbegins.mp4	140	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
39	The Dark Knight Rises	2012	Batman faces a new threat when the mercenary Bane comes to Gotham City.	https://example.com/posters/darkknightrises.jpg	https://example.com/trailers/darkknightrises.mp4	165	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
40	Man of Steel	2013	Clark Kent discovers his alien origins and must use his powers to save Earth.	https://example.com/posters/manofsteel.jpg	https://example.com/trailers/manofsteel.mp4	143	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
41	Batman v Superman: Dawn of Justice	2016	Batman and Superman must put aside their differences to fight a greater threat.	https://example.com/posters/batmanvsuperman.jpg	https://example.com/trailers/batmanvsuperman.mp4	151	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
42	Justice League	2017	A group of superheroes unite to save the world from an ancient threat.	https://example.com/posters/justiceleague.jpg	https://example.com/trailers/justiceleague.mp4	120	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
43	Jaws	1975	A police chief hunts a massive great white shark terrorizing a small beach town.	https://example.com/posters/jaws.jpg	https://example.com/trailers/jaws.mp4	124	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
44	E.T. the Extra-Terrestrial	1982	A boy finds an extraterrestrial and helps it return home.	https://example.com/posters/et.jpg	https://example.com/trailers/et.mp4	115	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
45	Jurassic Park	1993	Scientists bring dinosaurs back to life on a tropical island, with terrifying consequences.	https://example.com/posters/jurassicpark.jpg	https://example.com/trailers/jurassicpark.mp4	127	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
46	The Lion King	1994	A young lion must reclaim his kingdom after his father's death.	https://example.com/posters/lionking.jpg	https://example.com/trailers/lionking.mp4	88	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
47	Aladdin	1992	A street orphan finds a magical lamp and dreams of becoming a prince.	https://example.com/posters/aladdin.jpg	https://example.com/trailers/aladdin.mp4	90	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
48	The Beauty and the Beast	1991	A young woman falls in love with a cursed prince.	https://example.com/posters/beautyandthebeast.jpg	https://example.com/trailers/beautyandthebeast.mp4	91	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
49	Cinderella	1950	A young woman's dreams of a better life come true with the help of magic.	https://example.com/posters/cinderella.jpg	https://example.com/trailers/cinderella.mp4	75	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
50	Snow White and the Seven Dwarfs	1937	A princess escapes her evil stepmother with the help of seven dwarfs.	https://example.com/posters/snowwhite.jpg	https://example.com/trailers/snowwhite.mp4	83	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
51	Sleeping Beauty	1959	A princess is cursed to sleep for a hundred years.	https://example.com/posters/sleepingbeauty.jpg	https://example.com/trailers/sleepingbeauty.mp4	75	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
52	The Little Mermaid	1989	A young mermaid dreams of becoming human and exploring the world.	https://example.com/posters/littlemermaid.jpg	https://example.com/trailers/littlemermaid.mp4	83	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
53	Frozen	2013	Two sisters must work together to restore summer to their kingdom.	https://example.com/posters/frozen.jpg	https://example.com/trailers/frozen.mp4	102	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
54	Moana	2016	A young woman sails across the ocean to save her people.	https://example.com/posters/moana.jpg	https://example.com/trailers/moana.mp4	107	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
55	Tangled	2010	A princess with magical hair escapes her tower and discovers the world.	https://example.com/posters/tangled.jpg	https://example.com/trailers/tangled.mp4	100	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
56	Toy Story	1995	A cowboy doll and a space ranger fight for the affection of their owner.	https://example.com/posters/toystory.jpg	https://example.com/trailers/toystory.mp4	81	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
57	Toy Story 2	1999	Woody is stolen and his friends must rescue him.	https://example.com/posters/toystory2.jpg	https://example.com/trailers/toystory2.mp4	92	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
58	Toy Story 3	2010	Woody and his friends face a new adventure when Andy prepares to leave for college.	https://example.com/posters/toystory3.jpg	https://example.com/trailers/toystory3.mp4	103	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
59	Toy Story 4	2019	Woody and Buzz go on a road trip to find a new owner for Bonnie's toy.	https://example.com/posters/toystory4.jpg	https://example.com/trailers/toystory4.mp4	100	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
60	Finding Nemo	2003	A father fish searches the ocean for his son.	https://example.com/posters/findingnemo.jpg	https://example.com/trailers/findingnemo.mp4	100	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
61	Finding Dory	2016	Dory searches for her family while helping Nemo's father.	https://example.com/posters/findingdory.jpg	https://example.com/trailers/findingdory.mp4	97	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
62	The Incredibles	2004	A superhero family must save the world from a villain.	https://example.com/posters/incredibles.jpg	https://example.com/trailers/incredibles.mp4	115	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
63	Incredibles 2	2018	The superhero family faces new challenges in a changing world.	https://example.com/posters/incredibles2.jpg	https://example.com/trailers/incredibles2.mp4	118	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
64	Inside Out	2015	A girl's emotions guide her through a difficult time moving to a new city.	https://example.com/posters/insideout.jpg	https://example.com/trailers/insideout.mp4	98	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
65	Coco	2017	A young musician travels to the Land of the Dead to find his family's legacy.	https://example.com/posters/coco.jpg	https://example.com/trailers/coco.mp4	105	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
66	The Good Dinosaur	2015	A young dinosaur goes on a journey to find his way home.	https://example.com/posters/gooddinosaur.jpg	https://example.com/trailers/gooddinosaur.mp4	93	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
67	Cars	2006	A race car gets stranded in a small town and learns about life and friendship.	https://example.com/posters/cars.jpg	https://example.com/trailers/cars.mp4	116	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
68	Ratatouille	2007	A rat who dreams of cooking forms an unlikely alliance with a garbage boy.	https://example.com/posters/ratatouille.jpg	https://example.com/trailers/ratatouille.mp4	111	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
69	Wall-E	2008	A lonely robot falls in love with another robot and goes on an epic adventure.	https://example.com/posters/walle.jpg	https://example.com/trailers/walle.mp4	98	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
70	Up	2009	An old man and a young boy go on an adventure to find Paradise Falls.	https://example.com/posters/up.jpg	https://example.com/trailers/up.mp4	96	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
71	Monsters Inc.	2001	Two monsters discover a child in their world and must protect her.	https://example.com/posters/monstersinc.jpg	https://example.com/trailers/monstersinc.mp4	92	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
72	Monsters University	2013	Mike and Sulley meet in college and discover their friendship.	https://example.com/posters/monstersuniversity.jpg	https://example.com/trailers/monstersuniversity.mp4	110	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
73	A Bug's Life	1998	An ant must save his colony from grasshoppers.	https://example.com/posters/abugslife.jpg	https://example.com/trailers/abugslife.mp4	95	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
74	Brave	2012	A princess must save her mother from a curse she created.	https://example.com/posters/brave.jpg	https://example.com/trailers/brave.mp4	93	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
75	The Good, the Bad and the Ugly	1966	Three gunslingers search for buried treasure during the Civil War.	https://example.com/posters/goodbadugly.jpg	https://example.com/trailers/goodbadugly.mp4	161	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
76	Butch Cassidy and the Sundance Kid	1969	Two outlaws flee to South America after robbing trains and banks.	https://example.com/posters/butchcassidy.jpg	https://example.com/trailers/butchcassidy.mp4	110	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
77	High Noon	1952	A marshal must face four gunslinger alone while the town abandons him.	https://example.com/posters/highnoon.jpg	https://example.com/trailers/highnoon.mp4	85	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
78	True Grit	2010	A young girl hires a U.S. Marshal to track down her father's killer.	https://example.com/posters/truegrit.jpg	https://example.com/trailers/truegrit.mp4	110	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
79	3:10 to Yuma	2007	A rancher must escort a dangerous outlaw to a train.	https://example.com/posters/310toyuma.jpg	https://example.com/trailers/310toyuma.mp4	110	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
80	Singin' in the Rain	1952	A dancer and an actor navigate the beginning of Hollywood's sound era.	https://example.com/posters/singinintrain.jpg	https://example.com/trailers/singinintrain.mp4	103	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
81	Casablanca	1942	A cafe owner must choose between love and doing what's right.	https://example.com/posters/casablanca.jpg	https://example.com/trailers/casablanca.mp4	102	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
82	Gone with the Wind	1939	A woman's life is turned upside down during the American Civil War.	https://example.com/posters/gonewiththewind.jpg	https://example.com/trailers/gonewiththewind.mp4	238	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
83	Citizen Kane	1941	A journalist investigates the life of a newspaper tycoon.	https://example.com/posters/citizenkane.jpg	https://example.com/trailers/citizenkane.mp4	119	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
84	Vertigo	1958	A retired detective becomes obsessed with a mysterious woman.	https://example.com/posters/vertigo.jpg	https://example.com/trailers/vertigo.mp4	128	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
85	Psycho	1960	A woman stays at a motel run by a mother-obsessed man.	https://example.com/posters/psycho.jpg	https://example.com/trailers/psycho.mp4	109	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
86	Rear Window	1954	An apartment dweller watches his neighbors and believes he witnesses a crime.	https://example.com/posters/rearwindow.jpg	https://example.com/trailers/rearwindow.mp4	112	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
87	Sunset Boulevard	1950	A struggling screenwriter becomes entangled with a faded silent film star.	https://example.com/posters/sunsetboulevard.jpg	https://example.com/trailers/sunsetboulevard.mp4	110	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
88	Chinatown	1974	A private investigator uncovers a web of corruption in Los Angeles.	https://example.com/posters/chinatown.jpg	https://example.com/trailers/chinatown.mp4	130	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
89	Saving Private Ryan	1998	American soldiers undertake a mission to bring home Private James Ryan after D-Day.	https://example.com/posters/savingprivateryan.jpg	https://example.com/trailers/savingprivateryan.mp4	169	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
90	Schindler's List	1993	A businessman saves over a thousand Polish-Jewish refugees during the Holocaust.	https://example.com/posters/schindlerslist.jpg	https://example.com/trailers/schindlerslist.mp4	195	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
91	Apocalypse Now	1979	A special forces officer is sent to assassinate a renegade colonel in Cambodia.	https://example.com/posters/apocalypsenow.jpg	https://example.com/trailers/apocalypsenow.mp4	147	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
92	The Silence of the Lambs	1991	An FBI trainee seeks help from an imprisoned genius cannibal to catch a serial killer.	https://example.com/posters/silenceofthelamps.jpg	https://example.com/trailers/silenceofthelamps.mp4	118	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
93	Se7en	1995	Two detectives hunt a serial killer who uses the seven deadly sins as his motives.	https://example.com/posters/se7en.jpg	https://example.com/trailers/se7en.mp4	127	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
94	Dances with Wolves	1990	An American officer befriends a tribe of Sioux Indians.	https://example.com/posters/danceswithwolves.jpg	https://example.com/trailers/danceswithwolves.mp4	181	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
95	Terminator 2: Judgment Day	1991	A cyborg from the future must protect John Connor from another cyborg.	https://example.com/posters/terminator2.jpg	https://example.com/trailers/terminator2.mp4	137	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
96	Back to the Future	1985	A teenager is transported back in time and must ensure his parents fall in love.	https://example.com/posters/backtothefuture.jpg	https://example.com/trailers/backtothefuture.mp4	116	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
97	The Sixth Sense	1999	A psychologist treats a boy who can see dead people.	https://example.com/posters/sixthsense.jpg	https://example.com/trailers/sixthsense.mp4	107	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
98	Gladiator	2000	A slave-turned-gladiator seeks revenge against the emperor who betrayed him.	https://example.com/posters/gladiator.jpg	https://example.com/trailers/gladiator.mp4	155	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
99	The Green Mile	1999	A corrections officer supervises the death row block at a Southern penitentiary.	https://example.com/posters/greenmile.jpg	https://example.com/trailers/greenmile.mp4	189	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
100	The Pursuit of Happyness	2006	A struggling salesman takes custody of his son as he battles homelessness.	https://example.com/posters/pursuitofhappyness.jpg	https://example.com/trailers/pursuitofhappyness.mp4	117	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
101	The Matrix	1999	A computer hacker learns about the true nature of his reality and his role in the war against its controllers.	https://example.com/posters/matrix2.jpg	https://example.com/trailers/matrix2.mp4	136	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
102	Interstellar	2014	A team of explorers travel through a wormhole in space in an attempt to ensure humanity's survival.	https://example.com/posters/interstellar2.jpg	https://example.com/trailers/interstellar2.mp4	169	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
103	Dune	2021	Paul Atreides, a brilliant young man, must travel to the dangerous planet Dune to ensure the future of his family and people.	https://example.com/posters/dune.jpg	https://example.com/trailers/dune.mp4	166	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
104	Dune: Part Two	2024	Paul Atreides begins his revenge against the conspirators who destroyed his family.	https://example.com/posters/dunepart2.jpg	https://example.com/trailers/dunepart2.mp4	166	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
105	Oppenheimer	2023	The story of American scientist J. Robert Oppenheimer and his role in the development of the atomic bomb.	https://example.com/posters/oppenheimer.jpg	https://example.com/trailers/oppenheimer.mp4	180	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
106	Barbie	2023	Barbie and Ken are having an existential crisis in the colorful yet seemingly perfect world of Barbie Land.	https://example.com/posters/barbie.jpg	https://example.com/trailers/barbie.mp4	114	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
107	Killers of the Flower Moon	2023	Members of the Osage Nation are murdered under mysterious circumstances in the 1920s after oil is discovered on their land.	https://example.com/posters/killersoftheflowermoon.jpg	https://example.com/trailers/killersoftheflowermoon.mp4	206	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
108	Parasite	2019	Greed and class discrimination threaten the newly formed symbiotic relationship between the wealthy Park family and the destitute Kim clan.	https://example.com/posters/parasite.jpg	https://example.com/trailers/parasite.mp4	132	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
109	Oldboy	2003	An ordinary man is kidnapped and imprisoned in a cell for 15 years without knowing why.	https://example.com/posters/oldboy.jpg	https://example.com/trailers/oldboy.mp4	120	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
110	Spirited Away	2001	During her family's move, a sullen girl wanders into a world ruled by gods, witches, and spirits.	https://example.com/posters/spiritedaway.jpg	https://example.com/trailers/spiritedaway.mp4	125	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
111	Howl's Moving Castle	2004	A young woman is cursed and enters the world of an eccentric wizard who may be her only hope of breaking the spell.	https://example.com/posters/howlsmovingcastle.jpg	https://example.com/trailers/howlsmovingcastle.mp4	119	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
112	Grave of the Fireflies	1988	Two siblings strive to survive in Japan during World War II.	https://example.com/posters/graveofthefireflies.jpg	https://example.com/trailers/graveofthefireflies.mp4	89	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
113	Princess Mononoke	1997	On a journey to find the cure for a Tatarigami curse, Ashitaka finds himself in the middle of a war between humans and forest gods.	https://example.com/posters/princessmononoke.jpg	https://example.com/trailers/princessmononoke.mp4	134	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
114	Your Name	2016	Two strangers find themselves linked in a bizarre yet profound way.	https://example.com/posters/yourname.jpg	https://example.com/trailers/yourname.mp4	106	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
115	A Silent Voice	2016	A young man is told he has only months to live and seeks redemption by trying to help a deaf girl he bullied.	https://example.com/posters/asilentvoice.jpg	https://example.com/trailers/asilentvoice.mp4	130	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
116	The Apartment	1960	A corporate climber lets higher-ups use his apartment for affairs to get ahead, but complications arise when he falls for his boss's mistress.	https://example.com/posters/theapartment.jpg	https://example.com/trailers/theapartment.mp4	125	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
117	Some Like It Hot	1959	After witnessing a mafia murder, two musicians hide by joining an all-girl orchestra.	https://example.com/posters/somelikeithoT.jpg	https://example.com/trailers/somelikeithoT.mp4	120	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
118	It Happened One Night	1934	An heiress and a reporter share a cross-country adventure as she flees her wedding.	https://example.com/posters/ithappenedonenight.jpg	https://example.com/trailers/ithappenedonenight.mp4	105	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
119	Breakfast at Tiffany's	1961	A New York socialite befriends a lonely writer who lives in the same apartment building.	https://example.com/posters/breakfastattiffanys.jpg	https://example.com/trailers/breakfastattiffanys.mp4	115	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
120	Audrey Hepburn Film	1954	A princess and a reporter spend a magical night in Rome.	https://example.com/posters/audreyhepburn.jpg	https://example.com/trailers/audreyhepburn.mp4	118	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
121	Singin' in the Rain	1952	Two best friends and a chorus girl navigate the transition from silent film to talking pictures.	https://example.com/posters/singinintrain2.jpg	https://example.com/trailers/singinintrain2.mp4	103	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
122	The Sound of Music	1965	A young woman leaves the convent to become a nanny to a large family and brings music and joy to their lives.	https://example.com/posters/thesoundofmusic.jpg	https://example.com/trailers/thesoundofmusic.mp4	174	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
123	My Fair Lady	1964	A linguistics professor bets his colleague that he can transform a flower girl into a duchess.	https://example.com/posters/myfairlady.jpg	https://example.com/trailers/myfairlady.mp4	173	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
124	La Dolce Vita	1960	A journalist and his friends experience the decadence of Rome in the 1950s.	https://example.com/posters/ladolcevita.jpg	https://example.com/trailers/ladolcevita.mp4	161	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
125	8.5	1963	A acclaimed film director faces a creative crisis and retreats into fantasy and memories.	https://example.com/posters/8half.jpg	https://example.com/trailers/8half.mp4	138	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
126	The Leopard	1963	An aging nobleman navigates the political upheaval in Sicily during the 1860 unification of Italy.	https://example.com/posters/theleopard.jpg	https://example.com/trailers/theleopard.mp4	205	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
127	Hiroshima Mon Amour	1959	A French actress and a Japanese architect fall into an affair while she is in Japan filming a movie.	https://example.com/posters/hiroshimamonamour.jpg	https://example.com/trailers/hiroshimamonamour.mp4	90	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
128	Breathless	1960	A small-time criminal flees from police while pursuing a beautiful American woman in Paris.	https://example.com/posters/breathless.jpg	https://example.com/trailers/breathless.mp4	90	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
129	The 400 Blows	1959	A neglected boy wanders the streets of Paris and faces the consequences of his behavior.	https://example.com/posters/the400blows.jpg	https://example.com/trailers/the400blows.mp4	99	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
130	Stalker	1979	A guide leads a writer and a scientist through a mysterious zone to find a room that grants wishes.	https://example.com/posters/stalker.jpg	https://example.com/trailers/stalker.mp4	163	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
131	Mirror	1975	A man dying in his forties recalls his past, including memories from childhood and dreams.	https://example.com/posters/mirror.jpg	https://example.com/trailers/mirror.mp4	105	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
132	Solaris	1972	A psychologist is sent to a space station orbiting a strange planet to investigate the mysterious disappearance of a crew member.	https://example.com/posters/solaris.jpg	https://example.com/trailers/solaris.mp4	167	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
133	Come and See	1985	A young Soviet boy joins the partisans and experiences the horrors of World War II.	https://example.com/posters/comeandsee.jpg	https://example.com/trailers/comeandsee.mp4	142	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
134	The Seventh Seal	1957	A knight plays chess with Death during the Black Plague.	https://example.com/posters/theseventhseal.jpg	https://example.com/trailers/theseventhseal.mp4	96	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
135	Wild Strawberries	1957	An elderly professor takes a final journey, reflecting on his life and human connections.	https://example.com/posters/wildstrawberries.jpg	https://example.com/trailers/wildstrawberries.mp4	91	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
136	Persona	1966	A nurse is assigned to care for a famous actress who has stopped speaking and lost the ability to communicate.	https://example.com/posters/persona.jpg	https://example.com/trailers/persona.mp4	83	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
137	Andrei Rublev	1966	The life and times of a legendary Russian icon painter during a tumultuous period in Russian history.	https://example.com/posters/andreyrublev.jpg	https://example.com/trailers/andreyrublev.mp4	205	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
138	Synecdoche, New York	2008	A theater director begins to construct a replica of New York inside a warehouse as his personal life collapses.	https://example.com/posters/synecdoche.jpg	https://example.com/trailers/synecdoche.mp4	124	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
139	Mulholland Drive	2001	After a car accident, an aspiring actress befriends a woman who cannot remember her identity.	https://example.com/posters/mulhollanddrive.jpg	https://example.com/trailers/mulhollanddrive.mp4	147	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
140	Eternal Sunshine of the Spotless Mind	2004	A man learns about a procedure to erase memories of his ex-girlfriend and decides to undergo it.	https://example.com/posters/eternalsunshinespotlessmind.jpg	https://example.com/trailers/eternalsunshinespotlessmind.mp4	108	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
141	Memento	2000	A man with no short-term memory must tattoo clues on his body to find his wife's murderer.	https://example.com/posters/memento.jpg	https://example.com/trailers/memento.mp4	113	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
142	The Prestige	2006	Two magicians engage in a battle of wits after a tragic accident during a stage performance.	https://example.com/posters/theprestige.jpg	https://example.com/trailers/theprestige.mp4	130	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
143	Requiem for a Dream	2000	Four different people struggle with their addiction to drugs and other pursuits.	https://example.com/posters/requiemforadream.jpg	https://example.com/trailers/requiemforadream.mp4	102	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
144	Trainspotting	1996	Renton and his group of heroin-addicted friends struggle to escape the Edinburgh drug scene.	https://example.com/posters/trainspotting.jpg	https://example.com/trailers/trainspotting.mp4	94	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
145	Boyhood	2014	Twelve years in the life of a boy are chronicled as his parents face the challenges of love and parenting.	https://example.com/posters/boyhood.jpg	https://example.com/trailers/boyhood.mp4	165	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
146	Birdman	2014	A washed-up actor attempts to revive his career by starring in a Broadway production.	https://example.com/posters/birdman.jpg	https://example.com/trailers/birdman.mp4	119	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
147	Whiplash	2014	A promising young drummer enrolls at a cut-throat music conservatory where his dreams of greatness are mentored by an instructor.	https://example.com/posters/whiplash.jpg	https://example.com/trailers/whiplash.mp4	107	2026-12-03 13:04:09.596025	2026-12-03 13:04:09.596025
\.


--
-- Data for Name: reviews; Type: TABLE DATA; Schema: moviereview; Owner: -
--

COPY moviereview.reviews (id, user_id, movie_id, rating, text, created_at, updated_at) FROM stdin;
1	8	1	6	The film held my interest, but the dream heist could be stronger.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
2	19	1	7	I thought the dream heist worked well, despite a few weak spots.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
3	15	2	7	The film kept my interest, especially when it focused on the Joker and Batman.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
4	26	2	8	I found a lot to appreciate in the portrayal of the Joker and Batman.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
5	37	2	9	The way it explores the Joker and Batman made a real impression on me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
6	22	3	8	I liked how much care went into the space journey; it made the film stand out.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
7	29	4	9	The film's take on the simulated world was remarkable. I loved it.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
8	40	4	10	I found the simulated world utterly absorbing. This film is a personal favorite.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
9	36	5	10	The way it explores the interwoven stories makes this a favorite of mine.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
10	47	5	5	I expected more from the interwoven stories; it felt quite uneven.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
11	58	5	6	I had a decent time with the interwoven stories, but some moments fell flat.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
12	43	6	5	I wanted more from the journey through history; it felt uneven to me overall.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
13	50	7	6	I came away liking the friendship in prison, even if the whole film felt uneven.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
14	61	7	7	I thought the friendship in prison worked well, despite a few weak spots.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
15	57	8	7	There is plenty to like about the Corleone family, despite a few slow stretches.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
16	68	8	8	The way the film explores the Corleone family made it a memorable watch for me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
17	79	8	9	I found the Corleone family absorbing. This film really stayed with me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
18	64	9	8	I thought the family saga was handled beautifully, with plenty to think about.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
19	71	10	9	The portrayal of the journey to Mordor made this a standout for me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
20	82	10	10	I loved the journey to Mordor. An unforgettable film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
21	78	11	10	I loved the divided fellowship. An unforgettable film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
22	89	11	5	The film had promise, but the divided fellowship left me cold.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
23	5	11	6	I thought the divided fellowship was decent, if a little uneven.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
24	85	12	5	I expected more from the final battle for Middle-earth; it felt quite uneven.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
25	92	13	6	I liked the idea of the world of Pandora; I just wanted a bit more from it.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
26	8	13	7	I thought the world of Pandora worked well, despite a few weak spots.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
27	4	14	7	I found the underwater world of Pandora involving, even with a few rough edges.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
28	15	14	8	I really enjoyed the underwater world of Pandora; it drew me in.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
29	26	14	9	The portrayal of the underwater world of Pandora made this a standout for me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
30	11	15	8	The film made the romance aboard the ship feel vivid and absorbing to me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
31	18	16	9	This film really shines in its treatment of the Avengers coming together again.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
32	29	16	10	I loved the Avengers coming together again. An unforgettable film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
33	25	17	10	The story around the fight against Thanos has stayed with me for a long time.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
34	36	17	5	I liked parts of the fight against Thanos, but the film never fully drew me in.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
35	47	17	6	I thought the fight against Thanos was decent, if a little uneven.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
36	32	18	5	For me, the heroes coming together had potential, but too much of it fell flat.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
37	39	19	6	I liked the battle against Ultron, but wanted more.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
38	50	19	7	I liked the take on the battle against Ultron, even if it was not perfect.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
39	46	20	7	I liked Tony building his first suit, though a few parts could be stronger.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
40	57	20	8	I found myself genuinely invested in Tony building his first suit from early on.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
41	68	20	9	The portrayal of Tony building his first suit made this a standout for me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
42	53	21	8	I really enjoyed Peter finding his feet as Spider-Man; it drew me in.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
43	60	22	9	This film really shines in its treatment of Peter juggling school and heroics.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
44	71	22	10	I loved Peter juggling school and heroics. An unforgettable film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
45	67	23	10	I loved Peter facing villains from other worlds. An unforgettable film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
46	78	23	5	The film had promise, but Peter facing villains from other worlds left me cold.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
47	89	23	6	I liked Peter facing villains from other worlds, but wanted more.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
48	74	24	5	I expected more from Steve becoming Captain America; it felt quite uneven.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
49	81	25	6	The film held my interest, but the conspiracy around Steve could be stronger.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
50	92	25	7	The conspiracy kept me engaged, though some twists felt predictable.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
51	88	26	7	I was invested in Thor learning humility, though the film did not quite wow me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
52	4	26	8	I was impressed by Thor learning humility; it held my attention throughout.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
53	15	26	9	I found Thor learning humility deeply compelling and could not look away.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
54	95	27	8	I really enjoyed the battle for the Nine Realms; it drew me in.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
55	7	28	9	The story of Thor returning to Asgard completely drew me in. A wonderful film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
56	18	28	10	The way it explores Thor returning to Asgard makes this a favorite of mine.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
57	14	29	10	The story around the struggle for Wakanda has stayed with me for a long time.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
58	25	29	5	I was curious about the struggle for Wakanda, but not much of it stayed with me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
59	36	29	6	There is some appeal to the struggle for Wakanda, but I expected more.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
60	21	30	5	I expected more from the world of magic; it felt quite uneven.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
61	28	31	6	I liked the take on the unlikely group of Guardians, but it had its weak spots.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
62	39	31	7	I liked the take on the unlikely group of Guardians, even if it was not perfect.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
63	35	32	7	I was invested in the shrinking suit, though the film did not quite wow me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
64	46	32	8	I found a lot to appreciate in the portrayal of the shrinking suit.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
65	57	32	9	The care put into the shrinking suit really shows. I loved this film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
66	42	33	8	I found a lot to appreciate in the portrayal of Carol discovering her past.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
67	49	34	9	The care put into Natasha confronting her past really shows. I loved this film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
68	60	34	10	The way it explores Natasha confronting her past makes this a favorite of mine.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
69	56	35	10	I was completely captivated by the portrayal of Diana entering the world of war.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
70	67	35	5	I liked Diana entering the world of war, but the rest fell flat.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
71	78	35	6	I thought Diana entering the world of war was decent, if a little uneven.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
72	63	36	5	The take on the journey to Atlantis left me disappointed overall.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
73	70	37	6	I thought Barry experimenting with his powers was decent, if a little uneven.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
74	81	37	7	The film kept me interested, especially Barry experimenting with his powers.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
75	77	38	7	For me, Bruce becoming Batman made this a good watch, despite a few rough edges.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
76	88	38	8	I liked how the film approached Bruce becoming Batman. Really engaging.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
77	4	38	9	The way it explores Bruce becoming Batman made a real impression on me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
78	84	39	8	I really enjoyed Batman facing Bane; it drew me in.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
79	91	40	9	I was captivated by Clark discovering his powers. It made a lasting impression.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
80	7	40	10	I loved Clark discovering his powers. An unforgettable film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
81	3	41	10	I loved the conflict between Batman and Superman. An unforgettable film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
82	14	41	5	The film had promise, but the conflict between Batman and Superman left me cold.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
83	25	41	6	I liked the conflict between Batman and Superman, but wanted more.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
84	10	42	5	I wanted more from the heroes joining forces; it felt uneven to me overall.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
85	17	43	6	There is some appeal to the hunt for the shark, but I expected more.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
86	28	43	7	I liked the hunt for the shark more than I expected, though it was not perfect.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
87	24	44	7	The story around the friendship with E.T. kept me engaged for the most part.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
88	35	44	8	I found the friendship with E.T. compelling and came away glad I watched this.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
89	46	44	9	The way it explores the friendship with E.T. made a real impression on me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
90	31	45	8	I found a lot to appreciate in the portrayal of the dinosaurs on the island.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
91	38	46	9	The film's take on Simba finding his way home was remarkable. I loved it.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
92	49	46	10	The way it explores Simba finding his way home makes this a favorite of mine.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
93	45	47	10	I loved Aladdin's friendship with the genie. An unforgettable film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
94	56	47	5	The film had promise, but Aladdin's friendship with the genie left me cold.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
95	67	47	6	I liked Aladdin's friendship with the genie, but wanted more.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
96	52	48	5	I found Belle and the Beast interesting, but little else clicked.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
97	59	49	6	I liked Cinderella finding hope, though a few parts left me wanting more.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
98	70	49	7	I liked Cinderella finding hope more than I expected, though it was not perfect.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
99	66	50	7	I thought Snow White and the dwarfs worked well, despite a few weak spots.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
100	77	50	8	I found Snow White and the dwarfs compelling and the film well worth seeing.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
101	88	50	9	I found Snow White and the dwarfs absorbing. This film really stayed with me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
102	73	51	8	I found the curse on Aurora compelling and the film well worth seeing.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
103	80	52	9	This film really shines in its treatment of Ariel exploring the human world.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
104	91	52	10	The film's portrayal of Ariel exploring the human world is unforgettable to me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
105	87	53	10	The film's portrayal of the bond between the sisters is unforgettable to me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
106	3	53	5	I wanted more from the bond between the sisters; it felt uneven to me overall.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
107	14	53	6	There is some appeal to the bond between the sisters, but I expected more.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
108	94	54	5	The film had promise, but Moana crossing the ocean left me cold.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
109	6	55	6	I liked the take on Rapunzel leaving her tower, but it had its weak spots.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
110	17	55	7	I liked Rapunzel leaving her tower, though a few parts could be stronger.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
111	13	56	7	The film kept me interested, especially the friendship between Woody and Buzz.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
112	24	56	8	I really enjoyed the friendship between Woody and Buzz; it drew me in.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
113	35	56	9	I loved the friendship between Woody and Buzz; it made this memorable.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
114	20	57	8	I was impressed by the rescue of Woody; it held my attention throughout.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
115	27	58	9	This film really shines in its treatment of the toys facing an uncertain future.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
116	38	58	10	I loved the toys facing an uncertain future. An unforgettable film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
117	34	59	10	The film's portrayal of Woody finding a new purpose is unforgettable to me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
118	45	59	5	I had mixed feelings about Woody finding a new purpose. Not really for me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
119	56	59	6	There is some appeal to Woody finding a new purpose, but I expected more.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
120	41	60	5	I wanted more from the search for Nemo; it felt uneven to me overall.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
121	48	61	6	The film held my interest, but Dory searching for her family could be stronger.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
122	59	61	7	I found Dory searching for her family involving, even with a few rough edges.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
123	55	62	7	The film kept my interest, especially when it focused on the superhero family.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
124	66	62	8	I was impressed by the superhero family; it held my attention throughout.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
125	77	62	9	I found the superhero family absorbing. This film really stayed with me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
126	62	63	8	I really enjoyed the family balancing heroics and home; it drew me in.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
127	69	64	9	The portrayal of Riley and her emotions made this a standout for me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
128	80	64	10	I thought Riley and her emotions was remarkable. A truly unforgettable film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
129	76	65	10	I loved Miguel exploring his family history. An unforgettable film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
130	87	65	5	The film had promise, but Miguel exploring his family history left me cold.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
131	3	65	6	I liked Miguel exploring his family history, but wanted more.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
132	83	66	5	I found the dinosaur finding his way home interesting, but little else clicked.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
133	90	67	6	I thought Lightning learning about friendship was decent, if a little uneven.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
134	6	67	7	The film kept me interested, especially Lightning learning about friendship.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
135	2	68	7	The film kept me interested, especially Remy pursuing his dream of cooking.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
136	13	68	8	The film's take on Remy pursuing his dream of cooking really stayed with me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
137	24	68	9	The portrayal of Remy pursuing his dream of cooking made this a standout for me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
138	9	69	8	I really enjoyed the lonely robot; the film kept me invested throughout.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
139	16	70	9	This film really shines in its treatment of Carl and Russell on their journey.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
140	27	70	10	I loved Carl and Russell on their journey. An unforgettable film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
141	23	71	10	I found the monsters protecting Boo extraordinary. This one means a lot to me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
142	34	71	5	I wanted more from the monsters protecting Boo; it felt uneven to me overall.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
143	45	71	6	There is some appeal to the monsters protecting Boo, but I expected more.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
144	30	72	5	I expected more from Mike and Sulley at university; it felt quite uneven.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
145	37	73	6	I liked the ants standing up to the grasshoppers, but wanted more.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
146	48	73	7	I enjoyed the ants standing up to the grasshoppers, despite some flaws.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
147	44	74	7	The story around Merida and her mother kept me engaged for the most part.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
148	55	74	8	I really enjoyed Merida and her mother; it drew me in.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
149	66	74	9	The way it explores Merida and her mother made a real impression on me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
150	51	75	8	I found a lot to appreciate in the portrayal of the search for buried treasure.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
151	58	76	9	The story of the two outlaws on the run completely drew me in. A wonderful film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
152	69	76	10	The way it explores the two outlaws on the run makes this a favorite of mine.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
153	65	77	10	The way it explores the marshal facing the gunmen makes this a favorite of mine.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
154	76	77	5	I wanted more from the marshal facing the gunmen; it felt uneven to me overall.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
155	87	77	6	There is some appeal to the marshal facing the gunmen, but I expected more.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
156	72	78	5	I had mixed feelings about the hunt for the killer. Not really for me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
157	79	79	6	I came away liking the journey to the train, even if the whole film felt uneven.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
158	90	79	7	I thought the journey to the train worked well, despite a few weak spots.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
159	86	80	7	I thought the shift to talking pictures worked well, despite a few weak spots.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
160	2	80	8	I found the shift to talking pictures compelling and the film well worth seeing.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
161	13	80	9	I found the shift to talking pictures deeply compelling and could not look away.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
162	93	81	8	I liked how the film approached the choices facing Rick. Really engaging.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
163	5	82	9	I loved Scarlett navigating a changing world; it made this memorable.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
164	16	82	10	I loved Scarlett navigating a changing world. An unforgettable film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
165	12	83	10	I loved the investigation into Kane's life. An unforgettable film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
166	23	83	5	I expected more from the investigation into Kane's life; it felt quite uneven.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
167	34	83	6	I liked the investigation into Kane's life, but wanted more.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
168	19	84	5	I expected more from the detective's obsession; it felt quite uneven.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
169	26	85	6	The film held my interest, but the unsettling motel could be stronger.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
170	37	85	7	I thought the unsettling motel worked well, despite a few weak spots.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
171	33	86	7	The film kept me interested, especially the view into the neighbors' lives.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
172	44	86	8	The film's take on the view into the neighbors' lives really stayed with me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
173	55	86	9	The portrayal of the view into the neighbors' lives made this a standout for me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
174	40	87	8	I really enjoyed the screenwriter and the faded star; it drew me in.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
175	47	88	9	This film really shines in its treatment of the investigation into corruption.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
176	58	88	10	I loved the investigation into corruption. An unforgettable film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
177	54	89	10	The story around the mission to find Ryan has stayed with me for a long time.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
178	65	89	5	I liked parts of the mission to find Ryan, but the film never fully drew me in.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
179	76	89	6	I thought the mission to find Ryan was decent, if a little uneven.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
180	61	90	5	The story matters, but I struggled to connect with the film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
181	68	91	6	I liked the idea of the journey into Cambodia; I just wanted a bit more from it.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
182	79	91	7	I enjoyed the journey into Cambodia, despite some flaws.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
183	75	92	7	The film kept my interest, especially when it focused on Clarice and Hannibal.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
184	86	92	8	I found Clarice and Hannibal compelling and came away glad I watched this.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
185	2	92	9	I loved Clarice and Hannibal; it made this memorable.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
186	82	93	8	The film's take on the detectives pursuing the killer really stayed with me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
187	89	94	9	I loved the soldier's connection with the Sioux; it made this memorable.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
188	5	94	10	I loved the soldier's connection with the Sioux. An unforgettable film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
189	1	95	10	The story around the cyborg protecting John has stayed with me for a long time.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
190	12	95	5	I liked the cyborg protecting John, but the rest fell flat.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
191	23	95	6	I thought the cyborg protecting John was decent, if a little uneven.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
192	8	96	5	I expected more from Marty's trip to the past; it felt quite uneven.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
193	15	97	6	The film held my interest, but the boy and his psychologist could be stronger.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
194	26	97	7	I liked the boy and his psychologist, though a few parts could be stronger.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
195	22	98	7	I enjoyed the gladiator's quest for revenge, despite some flaws.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
196	33	98	8	For me, the gladiator's quest for revenge was the highlight of a very good film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
197	44	98	9	The portrayal of the gladiator's quest for revenge made this a standout for me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
198	29	99	8	I was drawn into the lives on death row and enjoyed almost every minute of it.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
199	36	100	9	I loved the father and son struggling to get by; it made this memorable.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
200	47	100	10	I loved the father and son struggling to get by. An unforgettable film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
201	43	101	10	I loved the truth behind the simulation. An unforgettable film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
202	54	101	5	I found the truth behind the simulation interesting, but little else clicked.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
203	65	101	6	I liked the truth behind the simulation, but wanted more.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
204	50	102	5	The film had promise, but the mission through the wormhole left me cold.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
205	57	103	6	I enjoyed some of Paul's journey to Arrakis, but the film felt a little uneven.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
206	68	103	7	I liked the take on Paul's journey to Arrakis, even if it was not perfect.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
207	64	104	7	The story around Paul's return to Arrakis kept me engaged for the most part.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
208	75	104	8	I was impressed by Paul's return to Arrakis; it held my attention throughout.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
209	86	104	9	I was captivated by Paul's return to Arrakis. It made a lasting impression.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
210	71	105	8	The film's take on the story of Oppenheimer really stayed with me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
211	78	106	9	This film really shines in its treatment of Barbie questioning her world.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
212	89	106	10	The way it explores Barbie questioning her world makes this a favorite of mine.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
213	85	107	10	The portrayal of the Osage murders was haunting and unforgettable.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
214	1	107	5	The film had promise, but the investigation into the Osage murders left me cold.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
215	12	107	6	I liked the investigation into the Osage murders, but wanted more.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
216	92	108	5	I was curious about the two families, but not much of it stayed with me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
217	4	109	6	I appreciated the mystery of the imprisonment, though some parts dragged for me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
218	15	109	7	I thought the mystery of the imprisonment worked well, despite a few weak spots.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
219	11	110	7	I liked the take on Chihiro in the spirit world, even if it was not perfect.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
220	22	110	8	I found a lot to appreciate in the portrayal of Chihiro in the spirit world.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
221	33	110	9	The way it explores Chihiro in the spirit world made a real impression on me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
222	18	111	8	I really enjoyed Sophie and the moving castle; it drew me in.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
223	25	112	9	This film really shines in its treatment of the siblings' struggle to survive.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
224	36	112	10	The siblings' struggle broke my heart. An unforgettable film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
225	32	113	10	The story around the conflict in the forest has stayed with me for a long time.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
226	43	113	5	I had mixed feelings about the conflict in the forest. Not really for me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
227	54	113	6	I enjoyed some of the conflict in the forest, but the film felt a little uneven.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
228	39	114	5	The film had promise, but the connection between the two strangers left me cold.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
229	46	115	6	I liked the take on the attempt to make amends, but it had its weak spots.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
230	57	115	7	The film kept me interested, especially the attempt to make amends.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
231	53	116	7	The film kept me interested, especially the complications around the apartment.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
232	64	116	8	I really enjoyed the complications around the apartment; it drew me in.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
233	75	116	9	I loved the complications around the apartment; it made this memorable.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
234	60	117	8	I really enjoyed the musicians hiding in the orchestra; it drew me in.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
235	67	118	9	I loved the trip with the heiress and reporter; it made this memorable.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
236	78	118	10	I loved the trip with the heiress and reporter. An unforgettable film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
237	74	119	10	The story around the friendship in New York has stayed with me for a long time.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
238	85	119	5	I found the friendship in New York interesting, but little else clicked.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
239	1	119	6	I liked the friendship in New York, but wanted more.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
240	81	120	5	The take on the princess exploring Rome left me disappointed overall.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
241	88	121	6	I thought the transition to sound in Hollywood was decent, if a little uneven.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
242	4	121	7	The film kept me interested, especially the transition to sound in Hollywood.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
243	95	122	7	The film kept me interested, especially the family finding its voice.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
244	11	122	8	I found myself genuinely invested in the family finding its voice from early on.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
245	22	122	9	I found the family finding its voice deeply compelling and could not look away.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
246	7	123	8	I found a lot to appreciate in the portrayal of Eliza's transformation.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
247	14	124	9	I was captivated by the journalist's life in Rome. It made a lasting impression.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
248	25	124	10	The way it explores the journalist's life in Rome makes this a favorite of mine.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
249	21	125	10	The film's portrayal of the director's creative crisis is unforgettable to me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
250	32	125	5	I wanted more from the director's creative crisis; it felt uneven to me overall.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
251	43	125	6	There is some appeal to the director's creative crisis, but I expected more.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
252	28	126	5	I expected more from the nobleman facing political change; it felt quite uneven.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
253	35	127	6	I liked the relationship shaped by memory, but wanted more.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
254	46	127	7	I enjoyed the relationship shaped by memory, despite some flaws.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
255	42	128	7	The film kept me interested, especially the criminal on the run in Paris.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
256	53	128	8	For me, the criminal on the run in Paris was the highlight of a very good film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
257	64	128	9	The portrayal of the criminal on the run in Paris made this a standout for me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
258	49	129	8	I found a lot to appreciate in the portrayal of the boy wandering through Paris.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
259	56	130	9	I found the journey into the Zone absorbing. This film really stayed with me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
260	67	130	10	The way it explores the journey into the Zone makes this a favorite of mine.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
261	63	131	10	I was moved by the memories and dreams. This film is a personal favorite.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
262	74	131	5	There were good moments in the memories and dreams, but I was left wanting more.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
263	85	131	6	I liked the idea of the memories and dreams; I just wanted a bit more from it.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
264	70	132	5	I wanted to connect with the strange space station, but never quite did.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
265	77	133	6	I liked the portrayal of war, though a few parts left me wanting more.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
266	88	133	7	I thought the portrayal of war worked well, despite a few weak spots.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
267	84	134	7	The film kept me interested, especially the knight playing chess with Death.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
268	95	134	8	I really enjoyed the knight playing chess with Death; it drew me in.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
269	11	134	9	I loved the knight playing chess with Death; it made this memorable.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
270	91	135	8	I really enjoyed the professor reflecting on his life; it drew me in.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
271	3	136	9	I found the nurse and the actress deeply compelling and could not look away.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
272	14	136	10	The way it explores the nurse and the actress makes this a favorite of mine.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
273	10	137	10	I loved the painter's life in turbulent times. An unforgettable film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
274	21	137	5	The film had promise, but the painter's life in turbulent times left me cold.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
275	32	137	6	I liked the painter's life in turbulent times, but wanted more.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
276	17	138	5	I liked the director building his replica city, but the rest fell flat.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
277	24	139	6	I thought the mystery surrounding the two women was decent, if a little uneven.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
278	35	139	7	The film kept me interested, especially the mystery surrounding the two women.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
279	31	140	7	The film kept me interested, especially the attempt to erase a relationship.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
280	42	140	8	I really enjoyed the attempt to erase a relationship; it drew me in.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
281	53	140	9	I loved the attempt to erase a relationship; it made this memorable.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
282	38	141	8	I really enjoyed the search for clues without memory; it drew me in.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
283	45	142	9	This film really shines in its treatment of the rivalry between the magicians.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
284	56	142	10	I loved the rivalry between the magicians. An unforgettable film.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
285	52	143	10	The characters' struggles with addiction hit me hard. Unforgettable.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
286	63	143	5	The film had promise, but the characters struggling with addiction left me cold.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
287	74	143	6	I liked the characters struggling with addiction, but wanted more.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
288	59	144	5	The story had promise, but I struggled to connect with the characters.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
289	66	145	6	The film held my interest, but the years of growing up could be stronger.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
290	77	145	7	I liked the take on the years of growing up, even if it was not perfect.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
291	73	146	7	The film kept me interested, especially the actor trying to revive his career.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
292	84	146	8	I really enjoyed the actor trying to revive his career; it drew me in.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
293	95	146	9	I loved the actor trying to revive his career; it made this memorable.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
294	80	147	8	The film's take on the drummer and his teacher really stayed with me.	2026-12-03 13:04:09.841334	2026-12-03 13:04:09.841334
\.


--
-- Data for Name: subscription_plans; Type: TABLE DATA; Schema: moviereview; Owner: -
--

COPY moviereview.subscription_plans (id, name, price, duration_days, created_at, updated_at) FROM stdin;
1	Free	0.00	30	2026-12-03 13:04:09.768901	2026-12-03 13:04:09.768901
2	Monthly	9.99	30	2026-12-03 13:04:09.768901	2026-12-03 13:04:09.768901
3	Yearly	99.99	365	2026-12-03 13:04:09.768901	2026-12-03 13:04:09.768901
\.


--
-- Data for Name: user_subscriptions; Type: TABLE DATA; Schema: moviereview; Owner: -
--

COPY moviereview.user_subscriptions (id, user_id, plan_id, started_at, expires_at, status, created_at) FROM stdin;
1	2	3	2026-03-15 00:00:00	2026-03-25 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
2	3	1	2026-04-22 00:00:00	2026-05-22 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
3	4	2	2026-05-01 00:00:00	2026-11-01 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
4	5	3	2026-06-08 00:00:00	2026-06-18 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
5	6	1	2026-07-15 00:00:00	2026-08-14 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
6	7	2	2026-08-22 00:00:00	2027-02-22 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
7	8	3	2026-09-01 00:00:00	2026-09-11 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
8	9	1	2026-10-08 00:00:00	2026-11-07 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
9	10	2	2026-11-15 00:00:00	2027-05-15 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
10	11	3	2026-12-22 00:00:00	2027-01-01 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
11	12	1	2026-01-01 00:00:00	2026-01-31 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
12	13	2	2026-02-08 00:00:00	2026-08-08 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
13	14	3	2026-03-15 00:00:00	2026-03-25 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
14	15	1	2026-04-22 00:00:00	2026-05-22 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
15	16	2	2026-05-01 00:00:00	2026-11-01 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
16	17	3	2026-06-08 00:00:00	2026-06-18 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
17	18	1	2026-07-15 00:00:00	2026-08-14 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
18	19	2	2026-08-22 00:00:00	2027-02-22 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
19	20	3	2026-09-01 00:00:00	2026-09-11 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
20	21	1	2026-10-08 00:00:00	2026-11-07 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
21	22	2	2026-11-15 00:00:00	2027-05-15 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
22	23	3	2026-12-22 00:00:00	2027-01-01 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
23	24	1	2026-01-01 00:00:00	2026-01-31 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
24	25	2	2026-02-08 00:00:00	2026-08-08 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
25	26	3	2026-03-15 00:00:00	2026-03-25 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
26	27	1	2026-04-22 00:00:00	2026-05-22 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
27	28	2	2026-05-01 00:00:00	2026-11-01 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
28	29	3	2026-06-08 00:00:00	2026-06-18 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
29	30	1	2026-07-15 00:00:00	2026-08-14 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
30	31	2	2026-08-22 00:00:00	2027-02-22 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
31	32	3	2026-09-01 00:00:00	2026-09-11 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
32	33	1	2026-10-08 00:00:00	2026-11-07 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
33	34	2	2026-11-15 00:00:00	2027-05-15 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
34	35	3	2026-12-22 00:00:00	2027-01-01 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
35	36	1	2026-01-01 00:00:00	2026-01-31 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
36	37	2	2026-02-08 00:00:00	2026-08-08 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
37	38	3	2026-03-15 00:00:00	2026-03-25 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
38	39	1	2026-04-22 00:00:00	2026-05-22 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
39	40	2	2026-05-01 00:00:00	2026-11-01 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
40	41	3	2026-06-08 00:00:00	2026-06-18 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
41	42	1	2026-07-15 00:00:00	2026-08-14 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
42	43	2	2026-08-22 00:00:00	2027-02-22 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
43	44	3	2026-09-01 00:00:00	2026-09-11 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
44	45	1	2026-10-08 00:00:00	2026-11-07 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
45	46	2	2026-11-15 00:00:00	2027-05-15 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
46	47	3	2026-12-22 00:00:00	2027-01-01 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
47	48	1	2026-01-01 00:00:00	2026-01-31 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
48	49	2	2026-02-08 00:00:00	2026-08-08 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
49	50	3	2026-03-15 00:00:00	2026-03-25 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
50	51	1	2026-04-22 00:00:00	2026-05-22 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
51	52	2	2026-05-01 00:00:00	2026-11-01 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
52	53	3	2026-06-08 00:00:00	2026-06-18 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
53	54	1	2026-07-15 00:00:00	2026-08-14 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
54	55	2	2026-08-22 00:00:00	2027-02-22 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
55	56	3	2026-09-01 00:00:00	2026-09-11 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
56	57	1	2026-10-08 00:00:00	2026-11-07 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
57	58	2	2026-11-15 00:00:00	2027-05-15 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
58	59	3	2026-12-22 00:00:00	2027-01-01 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
59	60	1	2026-01-01 00:00:00	2026-01-31 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
60	61	2	2026-02-08 00:00:00	2026-08-08 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
61	62	3	2026-03-15 00:00:00	2026-03-25 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
62	63	1	2026-04-22 00:00:00	2026-05-22 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
63	64	2	2026-05-01 00:00:00	2026-11-01 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
64	65	3	2026-06-08 00:00:00	2026-06-18 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
65	66	1	2026-07-15 00:00:00	2026-08-14 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
66	67	2	2026-08-22 00:00:00	2027-02-22 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
67	68	3	2026-09-01 00:00:00	2026-09-11 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
68	69	1	2026-10-08 00:00:00	2026-11-07 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
69	70	2	2026-11-15 00:00:00	2027-05-15 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
70	71	3	2026-12-22 00:00:00	2027-01-01 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
71	72	1	2026-01-01 00:00:00	2026-01-31 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
72	73	2	2026-02-08 00:00:00	2026-08-08 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
73	74	3	2026-03-15 00:00:00	2026-03-25 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
74	75	1	2026-04-22 00:00:00	2026-05-22 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
75	76	2	2026-05-01 00:00:00	2026-11-01 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
76	77	3	2026-06-08 00:00:00	2026-06-18 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
77	78	1	2026-07-15 00:00:00	2026-08-14 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
78	79	2	2026-08-22 00:00:00	2027-02-22 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
79	80	3	2026-09-01 00:00:00	2026-09-11 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
80	81	1	2026-10-08 00:00:00	2026-11-07 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
81	82	2	2026-11-15 00:00:00	2027-05-15 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
82	83	3	2026-12-22 00:00:00	2027-01-01 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
83	84	1	2026-01-01 00:00:00	2026-01-31 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
84	85	2	2026-02-08 00:00:00	2026-08-08 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
85	86	3	2026-03-15 00:00:00	2026-03-25 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
86	87	1	2026-04-22 00:00:00	2026-05-22 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
87	88	2	2026-05-01 00:00:00	2026-11-01 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
88	89	3	2026-06-08 00:00:00	2026-06-18 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
89	90	1	2026-07-15 00:00:00	2026-08-14 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
90	91	2	2026-08-22 00:00:00	2027-02-22 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
91	92	3	2026-09-01 00:00:00	2026-09-11 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
92	93	1	2026-10-08 00:00:00	2026-11-07 00:00:00	ACTIVE	2026-12-03 13:04:09.875019
93	94	2	2026-11-15 00:00:00	2027-05-15 00:00:00	EXPIRED	2026-12-03 13:04:09.875019
94	95	3	2026-12-22 00:00:00	2027-01-01 00:00:00	CANCELLED	2026-12-03 13:04:09.875019
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: moviereview; Owner: -
--

COPY moviereview.users (id, username, password_hash, role, created_at, updated_at) FROM stdin;
1	admin	$2a$12$fVFRXcc/RTXZ1u.AmZ/59e2YEb.rhiD7hz81vv4DMEJiMViR5OfFq	ADMIN	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
2	user	$2a$12$oYtqR3XZajHKgNX6kT/ntuJd52wmQPxYSyFnLENJ9d4SIEm9Kqgri	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
3	alex	$2b$12$examplehash3	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
4	Nexus541	$2b$12$pIGi7dEEv6/qCaYUFqUSmeDGUcIn727qhCmyd9MllMW9XzMXOEz22	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
5	Mike_Hernandez	$2b$12$uNV8/6pSHfys7Rs/YYMzkOMOYuIs/WYf9qor5oobFr08ZcsioF3BS	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
6	Drew_Wilson	$2b$12$3xoYQRxrvLQ/QLhBGGOj5.awRFVBYNETyar5lsy1/JONopF.LLQYS	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
7	richardtho87	$2b$12$b2vGzdZ5/uacT9CQKTa/1OSnbSZhZh0zjY/6cejvxSbqxyn39emIO	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
8	sys64	$2b$12$.3.601zFBcNYrBNx3rNlbOhcf54ak9IMIwGIp2uwCY2unbT8o2l6q	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
9	admin571	$2b$12$BHM0iRUqqIMjhPF5pUL90u6XTEcTLkDSKfcusSBixldQIFV85b2ua	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
10	Lisa_Perez	$2b$12$PW2hv9Kw3blfPz0oz3qAl.CHEHnzTITALl15yDMg/VJD7B88PNO.q	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
11	code_hacker	$2b$12$mOoju0KuFvSvncA07P2hu.fqTrcNGHPpV.JtYDc3kflzguP1FZDC6	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
12	script_master	$2b$12$zx9sKgjxxouVAwr4R1717ezkyJxmsYS3tj5cXAfyVd0dVa5vtxzjG	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
13	digital_talker	$2b$12$Bn85IrSnQXge.Esm59sGPeHmbCH2omrL0ccpuH1wtfrQDmZD4/8ru	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
14	Blake_Robinson	$2b$12$367l3UVWOOM6XMHugk37UesIVYdgq3.YAhrXt7Z.R1NsqRmk.e7g.	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
15	bin_talker	$2b$12$6l7JOTsWVj2/wqF5hqjLnueIQSBTwWZ2WfH6H5ZlzUJnurppNyCbS	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
16	tech219	$2b$12$bTaSfe3Ni0ypxvwIe4SIgOHVgpXgDmRgVviSVhM9m4/xcI3zGmV7K	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
17	net_master	$2b$12$cKDQVKFrXrltiIKCs3o5r.2zrlrDtJk3MYAq6J0uBUGxo1ksD2OL.	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
18	sarahyou92	$2b$12$44/DSKRzeMeiNXpqxdiAMeo0QWuPiyCOFjKpLFsDpis5T.lAm00P6	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
19	code833	$2b$12$KsrfmxTcWirJo98xxTwDj.A1aQqvZFSnMaKAykAG/O7CbGNCPnmp2	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
20	Phoenix845	$2b$12$4BX5s6Jqd/vDRySDmbWZC.nAzPuqeY7AF7XmGpQPbF7kjPrehFgsi	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
21	christophermar4	$2b$12$Dk4Hy.Ki/jgswgmfd27g0.NxU7VuHiGdFAdBa3KuHCr96KX1yFRIe	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
22	danieltho52	$2b$12$K9BHpDIIJAJd3WcXsKMPo.bth4VwuzQk7Uxdum4gPolYa84xiNaEO	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
23	git438	$2b$12$xHzk5APfJDAvQdnW1LSch.u2IJTSV6.vJy9AWuIMU06pAtlPdjdH6	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
24	Force452	$2b$12$cVi16DyAOpnNc8H7A1OfkOk7O4kZiarbccYGhuiTu6YBzHggLeLSe	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
25	danielwhi31	$2b$12$nRBveXXFWcm8Vj11kib0h.gU8NEJm5pDfVtX09jhhyB0.CbCX9hAC	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
26	taylorbro50	$2b$12$iMPMO1iSsG/ezP0wHlhtNeb02HsNs4KlozUPgrxuRLpP7Hi3GzRMu	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
27	Thunder627	$2b$12$zPA9HRJU2TwXUm8Q6f6nmei3TJKQq41lqW7x35sM4ssqonN17aMaO	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
28	Ninja411	$2b$12$OrhRXy2JRbc6JMidt.fcoeLTR.IJA.GazSa9vohqzXdQ6P/nKxeiS	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
29	bin_ninja	$2b$12$yY.YThgWMs6JKpstGQT/Xu/v/zFgoxGj0l9aQ3FKnqLJuiZN58glK	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
30	Thunder489	$2b$12$qtikeg7DQcY2gkr7K8bU0.hzzVkZL9bN8SMzqyPTO3Ka4hGkUE28m	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
31	jamiewhi23	$2b$12$sV4a./AU1ZVZTmEdsT8zvuj00kNs2quLZombNX3o6CAZarfL/G0gi	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
32	jessicasan24	$2b$12$KvGsaGwMwsizkn2sdvL8T.0gUqnlPKb11.Nydn8qrA2aReLQAkR1q	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
33	jordanher95	$2b$12$2UusZcCwvE2pPkhNSdgzKuEj/C0uAuPyI7GqtIqdNiislpgR1dLb6	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
34	app_guru	$2b$12$chjxJMrW0eFOr0SktcAUgu3yLZfBJjQCT.u4QP0Zq9pMLO8dPIXZy	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
35	security_guru	$2b$12$rp2lhz3ZhkiPNz5P7gEQ7u8abyLoGZMd3JNfvU1A0RN.sI5RkC7hC	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
36	Vortex721	$2b$12$kNMfH0gxWv3V0PzLTZa7ZOoHt7L4jP7xJTmPZ6FQ2d8GuF5q0hZt6	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
37	app_master	$2b$12$RpMJlDH6kIlpOEJWQBmqk.0ZL8qVnfHvQ9l8sHfWFnKQnR1lELzjG	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
38	williamand60	$2b$12$Hkq2n5nDHHJLZaKDPbPTy.YhW8p6i0KMvQnYrqB8qrLhNUl.5QZ4u	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
39	sys_admin	$2b$12$dNmCJ0F8DPpViQXMUyQxjeVqKK2m42sJPKvUNzFOjKqEQMNT2cMH2	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
40	sys316	$2b$12$Eqc7w2sGLy5h5B6p1aXzXeZU9LN8mfvQgKCqVnOqL7T2RslvI2gXu	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
41	app_talker	$2b$12$5G6w7c1ZL2jFRjKJLDrG.u3fGxE6HvAp0d8q1sFXumlJ8NhDvE3jC	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
42	MysteryX47	$2b$12$Vy9zPdLWmHXPSrMx5f8sFOsVEZQKjR1Jk3qLvMhN7nY2sO4P8X1kW	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
43	api_hacker	$2b$12$bDfXXQ8j9h7CKz5R4zPQCuTvL1Ek3pI9vDjM0sN5oL6qW0sAu2Bx2	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
44	Daniel_Jackson	$2b$12$6R2vV7aH3Jb4KmLn1YpQpuA5z8XcD0EfG1HqI2jK3lMnOp4rQq5tS	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
45	sys_hacker	$2b$12$LqRxNVjKwP2ZsAyBqC0D0eDfG1hI2jK3lM4nO5pQ6rS7tU8vW9xYza	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
46	app_boss	$2b$12$YzAbCdEfGhIjKlMnOpQrStUvWxYzAbCdEfGhIjKlMnOpQrStUvWxYz	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
47	api484	$2b$12$5yBtl1zjtWsCZkda8CBxUOmOMt7bdYRqycUylp3pfqKZV9lzRk5wO	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
48	data_hacker	$2b$12$pCokPZF/NQHfwU54i7d0yuCw8QEBOdezMDXFQDCYuHTpSQyzy2bE2	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
49	nancytho2	$2b$12$H607t8lbULyTiQVmk2cdgOtGTW.NJelKdEsZF4Z6vXPg8eT53aMaK	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
50	sys_editor	$2b$12$7KvyLHLMjq54BWX46HhHyu5KrPrYhez4i8adgkJlo/BDZ7PcI5Pu6	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
51	Storm328	$2b$12$ia7NSXYzaEaPAzkfWtNrXu0sL30WrwhtgCtLHyPxWFGsmvRhdivMy	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
52	Alex_Jackson	$2b$12$nv9EiJHKh1sKCRb./Lr9oeDonDQyg51iLrBfRcLTcN.3mlzEFGKgi	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
53	jamesmoo29	$2b$12$PzXQ3hI1aEYyTX4wtFKHE.yL30haLift0COSvEqy6gJ4ig8OBbaCm	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
54	sys_chief	$2b$12$JC8MVEoBqjbHA1kvK5R.VO50kxBwMddVbyd79/IbgOji/JLHMJLM2	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
55	sys4	$2b$12$x9EOQT5MsS38E81AWw2Tm.K1ZwovcMtB1PoyUga.WnyA/Es/YJLpK	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
56	data346	$2b$12$N279khKlc4KLww8J5Jtwb.e7cKamQsceM4oPBrQj7b53oGlBk8dIW	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
57	net_hacker	$2b$12$2c19URNZC.0FSoN3eTpMvueTD09UPWIUXcGqFfd1toGHES8jCERgK	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
58	cyber_talker	$2b$12$hYCtaibB9hg1Mxk2bU/E0uP3lvA9OdDuSZQ6pnoh/icR6YrcisInO	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
59	Sarah_Lopez	$2b$12$3oS2KY3HcZU3RXNzqddFhu3U0Cb16T0bsdsGAFjqSNkenvRZ5kWdu	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
60	christopherdav39	$2b$12$23NgdIe2x94IPcpI06TAt.94/wYdx8o4JbuIo8TLM0MGY9HK5MWsS	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
61	digital0	$2b$12$ypM3.jiUQfwJt4n6PizMnON/uBVohznTzvh1wpg9f9XHxAuR4jbDe	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
62	Sarah_Young	$2b$12$dQhPLs2JobnlbWtj/oHdUeATMNRze/ki1xtWx/HOPm77y7OfiVg6C	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
63	Viper985	$2b$12$OjQI6L9/7oZxxdh/aXPylOMCLKfZ6oA/j51hP9AedO75/uQ1PATSG	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
64	root823	$2b$12$o6KHMEn6SMg.XqaBlTiXj.tCbSvLyNsWLqidRPabsJv/SrNEcunZW	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
65	net457	$2b$12$qDXumw3HD0CHsds4ChLj7.530ZYY4BA7fJcom6ieqr9t2HNPFFt/W	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
66	app94	$2b$12$N9Xs8nnGUwW4lll9AIz1su7NPyn8yaB69LQx70BZF82wJ1uXqRzVy	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
67	jamesand39	$2b$12$yB.vZCmE8PGsn9Mq/LHbR.JGrSDFVYV3hC3SBgV.BtiomDGqXEtjK	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
68	Dragon915	$2b$12$U6vH5QiUb2NYwfGQDmvyh.D.Rl./xiccHhj5l1ebHWySnR2FC1nj2	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
69	nettech79	$2b$12$H5hW7K2nNl6VxQpOr.pQpOjA0cN1dK3eL4fM5gN6oP7qR8sT9uV0w	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
70	Shadow844	$2b$12$Z9yX8vW7uT6sR5qP8oN7mL6kJ5iH4gF3eD2cB1aZ0yX9wV8uT7sR6	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
71	app_hacker	$2b$12$O5nM4lK3jI2hG1fE0dC9bA8zY7xW6vU5tS4rQ3pO2nM1lK0jI9hG	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
72	security0	$2b$12$H8vG7fE6dC5bA4zY3xW2vU1tS0rQ9pO8nM7lK6jI5hG4fE3dC2bA	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
73	Echo768	$2b$12$O7nM6lK5jI4hG3fE2dC1bA0zY9xW8vU7tS6rQ5pO4nM3lK2jI1hG0	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
74	creator_dev	$2b$12$Z8yX7wV6uT5sR4qP3oN2mL1kJ0iH9gF8eD7cB6aZ9yX8wV7uT6sR	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
75	Blaze639	$2b$12$C9bA0zY8xW7vU6tS5rQ4pO3nM2lK1jI0hG9fE8dC7bA6zY5xW4vU	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
76	Creator456	$2b$12$T0sR9qP8oN7mL6kJ5iH4gF3eD2cB1aZ0yX9wV8uT7sR6qP5oN4m	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
77	sys_defender	$2b$12$Z1yX0wV9uT8sR7qP6oN5mL4kJ3iH2gF1eD0cB9aZ8yX7wV6uT5s	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
78	RoyalKing88	$2b$12$R2qP1oN0mL9kJ8iH7gF6eD5cB4aZ3yX2wV1uT0sR9qP8oN7mL6k	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
79	config_guru	$2b$12$J3iH2gF1eD0cB9aZ8yX7wV6uT5sR4qP3oN2mL1kJ0iH9gF8eD7c	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
80	Nexus919	$2b$12$Z4yX3wV2uT1sR0qP9oN8mL7kJ6iH5gF4eD3cB2aZ1yX0wV9uT8s	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
81	app_security	$2b$12$R5qP4oN3mL2kJ1iH0gF9eD8cB7aZ6yX5wV4uT3sR2qP1oN0mL9k	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
82	Ryan_Smith	$2b$12$K6jI5hG4fE3dC2bA1zY0xW9vU8tS7rQ6pO5nM4lK3jI2hG1fE0d	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
83	server_admin	$2b$12$C7bA6zY5xW4vU3tS2rQ1pO0nM9lK8jI7hG6fE5dC4bA3zY2xW1	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
84	gamemaster123	$2b$12$M8lK7jI6hG5fE4dC3bA2zY1xW0vU9tS8rQ7pO6nM5lK4jI3hG2	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
85	Cipher501	$2b$12$Z9yX8wV7uT6sR5qP4oN3mL2kJ1iH0gF9eD8cB7aZ6yX5wV4uT3s	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
86	sys_wizard	$2b$12$R0qP9oN8mL7kJ6iH5gF4eD3cB2aZ1yX0wV9uT8sR7qP6oN5mL4k	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
87	dev_master	$2b$12$J1iH0gF9eD8cB7aZ6yX5wV4uT3sR2qP1oN0mL9kJ8iH7gF6eD5c	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
88	Phoenix203	$2b$12$Z2yX1wV0uT9sR8qP7oN6mL5kJ4iH3gF2eD1cB0aZ9yX8wV7uT6s	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
89	code_master	$2b$12$R3qP2oN1mL0kJ9iH8gF7eD6cB5aZ4yX3wV2uT1sR0qP9oN8mL7k	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
90	python_dev	$2b$12$K4jI3hG2fE1dC0bA9zY8xW7vU6tS5rQ4pO3nM2lK1jI0hG9fE8d	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
91	MysticForce99	$2b$12$C5bA4zY3xW2vU1tS0rQ9pO8nM7lK6jI5hG4fE3dC2bA1zY0xW	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
92	admin_boss	$2b$12$M6lK5jI4hG3fE2dC1bA0zY9xW8vU7tS6rQ5pO4nM3lK2jI1hG0f	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
93	tech_master	$2b$12$Z7yX6wV5uT4sR3qP2oN1mL0kJ9iH8gF7eD6cB5aZ4yX3wV2uT1s	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
94	digital_master	$2b$12$R4qP3oN2mL1kJ0iH9gF8eD7cB6aZ5yX4wV3uT2sR1qP0oN9mL8	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
95	ultimateadmin	$2b$12$J5iH4gF3eD2cB1aZ0yX9wV8uT7sR6qP5oN4nM3lK2jI1hG0fE9	USER	2026-12-03 13:04:09.57193	2026-12-03 13:04:09.57193
\.


--
-- Data for Name: watchlists; Type: TABLE DATA; Schema: moviereview; Owner: -
--

COPY moviereview.watchlists (id, user_id, name, created_at, updated_at) FROM stdin;
1	1	Watch Soon	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
2	1	Favorites	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
3	1	Weekend Movies	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
4	2	My Favorites	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
5	2	To Watch	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
6	3	Movies for Later	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
7	3	Classics	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
8	4	Action Packed	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
9	4	Must See	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
10	5	Drama Collection	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
11	5	Sci-Fi Adventures	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
12	6	Animated Gems	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
13	6	Family Night	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
14	7	Thriller Corner	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
15	7	Revisit Soon	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
16	8	Masterpieces	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
17	8	Comedy Gold	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
18	9	Award Winners	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
19	9	Hidden Gems	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
20	10	Adventure Time	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
21	10	Fantasy Worlds	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
22	10	Crime Stories	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
23	11	Romantic Films	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
24	11	Historical Dramas	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
25	12	Indie Films	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
26	12	Art House Collection	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
27	13	Recently Watched	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
28	13	Bucket List	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
29	14	Director's Cut	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
30	14	Epic Sagas	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
31	15	Psychological Thrillers	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
32	15	Modern Cinema	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
33	16	Classic Hollywood	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
34	16	International Cinema	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
35	17	Cult Classics	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
36	17	Animation Studios	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
37	18	Oscar Contenders	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
38	18	Underrated Gems	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
39	19	Comedy Nights	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
40	19	Sci-Fi Concepts	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
41	20	Adventure Calls	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
42	20	Feel Good Movies	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
43	21	Dark Films	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
44	21	Watched Favorites	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
45	22	To Watch List	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
46	22	Rewatchable	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
47	23	Movie Marathon	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
48	23	Date Night	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
49	24	Action Heroes	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
50	24	Suspenseful Tales	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
51	25	Artistic Vision	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
52	25	Drama Heavy	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
53	26	Blockbuster Collection	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
54	26	Underground Films	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
55	27	Animation Nights	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
56	27	Fantasy Epics	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
57	28	Crime Thrillers	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
58	28	Mystery Solving	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
59	29	Romance Vibes	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
60	29	Historical Events	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
61	30	Indie Darlings	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
62	30	Experimental Works	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
63	31	Prestige Films	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
64	31	Contemporary Hits	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
65	32	Watched & Loved	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
66	32	Upcoming Releases	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
67	33	Director Showcase	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
68	33	Cinematic Gold	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
69	34	Actor Performances	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
70	34	Screenwriter Magic	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
71	35	Visual Spectacles	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
72	35	Story Driven	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
73	36	Platform Picks	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
74	36	Critics' Favorites	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
75	37	Audience Favorites	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
76	37	Hidden Treasures	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
77	38	Recently Seen	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
78	38	Want to Rewatch	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
79	39	Cinematic Journeys	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
80	39	Character Studies	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
81	40	Epic Adventures	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
82	40	Intimate Dramas	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
83	41	Watched & Cherished	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
84	41	Need to Watch	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
85	42	Festival Winners	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
86	42	Mainstream Films	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
87	43	Watched Classics	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
88	43	Modern Marvels	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
89	44	Animation Passion	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
90	44	Live Action Thrills	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
91	45	Comedy Collection	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
92	45	Serious Cinema	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
93	46	Action Nights	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
94	46	Calm Evenings	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
95	47	Watched Treasures	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
96	47	Future Watchlist	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
97	48	Director Favorites	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
98	48	Actor Vehicles	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
99	49	Watched Gems	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
100	49	Want to See	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
101	50	Cinematic Excellence	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
102	50	Story Collections	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
103	51	Watched Masterpieces	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
104	51	Next Watch Queue	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
105	52	Animation Classics	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
106	52	Modern Thrillers	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
107	53	Watched Beautiful	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
108	53	Come Back Later	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
109	54	Director Obsession	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
110	54	Actor Appreciation	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
111	55	Watched Unforgettable	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
112	55	Exciting Pipeline	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
113	56	Cinematic Passion	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
114	56	Upcoming Picks	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
115	57	Watched Remarkable	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
116	57	Should See Soon	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
117	58	Animation Worship	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
118	58	Live Thrill Ride	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
119	59	Watched Sensational	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
120	59	Next in Line	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
121	60	Director Celebration	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
122	60	Actor Tributes	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
123	61	Watched Phenomenal	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
124	61	Pipeline Queue	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
125	62	Cinematic Inspiration	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
126	62	Bookmarked Films	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
127	63	Watched Incredible	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
128	63	Added to Queue	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
129	64	Animation Devotion	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
130	64	Thriller Collection	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
131	65	Watched Amazing	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
132	65	Eager to Watch	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
133	66	Director Appreciation	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
134	66	Actor Collection	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
135	67	Watched Outstanding	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
136	67	Waiting to Watch	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
137	68	Cinematic Magic	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
138	68	Marked for Later	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
139	69	Watched Breathtaking	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
140	69	On the Horizon	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
141	70	Animation Love	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
142	70	Mystery Films	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
143	71	Watched Stunning	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
144	71	Future Viewing	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
145	72	Director Reverence	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
146	72	Actor Favorites	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
147	73	Watched Gorgeous	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
148	73	Saved for Later	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
149	74	Cinematic Wonder	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
150	74	Up Next	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
151	75	Watched Superb	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
152	75	Action Night	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
153	76	Animation Bliss	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
154	76	Drama Evening	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
155	77	Watched Perfect	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
156	77	Comedy Time	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
157	78	Director Legacy	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
158	78	Actor Vehicles	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
159	79	Watched Exquisite	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
160	79	Romance Night	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
161	80	Cinematic Treasures	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
162	80	Adventure Waiting	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
163	81	Watched Brilliant	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
164	81	Sci-Fi Queue	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
165	82	Animation Paradise	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
166	82	Fantasy Night	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
167	83	Watched Dazzling	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
168	83	Thriller Night	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
169	84	Director Works	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
170	84	Actor Vehicles	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
171	85	Watched Heavenly	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
172	85	Horror Night	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
173	86	Cinematic Collection	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
174	86	Documentary Night	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
175	87	Watched Marvelous	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
176	87	Animation Queue	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
177	88	Director Filmography	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
178	88	Actor Collection	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
179	89	Watched Divine	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
180	89	Musical Night	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
181	90	Cinematic Experience	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
182	90	War Films	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
183	91	Watched Magical	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
184	91	Western Night	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
185	92	Animation Obsession	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
186	92	Drama Night	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
187	93	Watched Elegant	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
188	93	Crime Night	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
189	94	Director Catalogue	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
190	94	Actor Showcase	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
191	95	Watched Beautiful	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
192	95	Finale Collection	2026-12-03 13:04:09.788743	2026-12-03 13:04:09.788743
\.


--
-- Name: jobid_seq; Type: SEQUENCE SET; Schema: cron; Owner: -
--

SELECT pg_catalog.setval('cron.jobid_seq', 1, true);


--
-- Name: runid_seq; Type: SEQUENCE SET; Schema: cron; Owner: -
--

SELECT pg_catalog.setval('cron.runid_seq', 1, false);


--
-- Name: actors_id_seq; Type: SEQUENCE SET; Schema: moviereview; Owner: -
--

SELECT pg_catalog.setval('moviereview.actors_id_seq', 127, true);


--
-- Name: audit_log_id_seq; Type: SEQUENCE SET; Schema: moviereview; Owner: -
--

SELECT pg_catalog.setval('moviereview.audit_log_id_seq', 1100, true);


--
-- Name: creators_id_seq; Type: SEQUENCE SET; Schema: moviereview; Owner: -
--

SELECT pg_catalog.setval('moviereview.creators_id_seq', 114, true);


--
-- Name: genres_id_seq; Type: SEQUENCE SET; Schema: moviereview; Owner: -
--

SELECT pg_catalog.setval('moviereview.genres_id_seq', 32, true);


--
-- Name: movie_ai_summaries_id_seq; Type: SEQUENCE SET; Schema: moviereview; Owner: -
--

SELECT pg_catalog.setval('moviereview.movie_ai_summaries_id_seq', 2, true);


--
-- Name: movies_id_seq; Type: SEQUENCE SET; Schema: moviereview; Owner: -
--

SELECT pg_catalog.setval('moviereview.movies_id_seq', 147, true);


--
-- Name: reviews_id_seq; Type: SEQUENCE SET; Schema: moviereview; Owner: -
--

SELECT pg_catalog.setval('moviereview.reviews_id_seq', 294, true);


--
-- Name: subscription_plans_id_seq; Type: SEQUENCE SET; Schema: moviereview; Owner: -
--

SELECT pg_catalog.setval('moviereview.subscription_plans_id_seq', 3, true);


--
-- Name: user_subscriptions_id_seq; Type: SEQUENCE SET; Schema: moviereview; Owner: -
--

SELECT pg_catalog.setval('moviereview.user_subscriptions_id_seq', 94, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: moviereview; Owner: -
--

SELECT pg_catalog.setval('moviereview.users_id_seq', 95, true);


--
-- Name: watchlists_id_seq; Type: SEQUENCE SET; Schema: moviereview; Owner: -
--

SELECT pg_catalog.setval('moviereview.watchlists_id_seq', 192, true);


--
-- Name: actors actors_pkey; Type: CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.actors
    ADD CONSTRAINT actors_pkey PRIMARY KEY (id);


--
-- Name: audit_log audit_log_pkey; Type: CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.audit_log
    ADD CONSTRAINT audit_log_pkey PRIMARY KEY (id);


--
-- Name: creators creators_pkey; Type: CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.creators
    ADD CONSTRAINT creators_pkey PRIMARY KEY (id);


--
-- Name: genres genres_name_key; Type: CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.genres
    ADD CONSTRAINT genres_name_key UNIQUE (name);


--
-- Name: genres genres_pkey; Type: CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.genres
    ADD CONSTRAINT genres_pkey PRIMARY KEY (id);


--
-- Name: movie_actors movie_actors_pkey; Type: CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.movie_actors
    ADD CONSTRAINT movie_actors_pkey PRIMARY KEY (movie_id, actor_id);


--
-- Name: movie_ai_summaries movie_ai_summaries_pkey; Type: CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.movie_ai_summaries
    ADD CONSTRAINT movie_ai_summaries_pkey PRIMARY KEY (id);


--
-- Name: movie_creators movie_creators_pkey; Type: CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.movie_creators
    ADD CONSTRAINT movie_creators_pkey PRIMARY KEY (movie_id, creator_id);


--
-- Name: movie_genres movie_genres_pkey; Type: CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.movie_genres
    ADD CONSTRAINT movie_genres_pkey PRIMARY KEY (movie_id, genre_id);


--
-- Name: movie_watchlists movie_watchlists_pkey; Type: CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.movie_watchlists
    ADD CONSTRAINT movie_watchlists_pkey PRIMARY KEY (watchlist_id, movie_id);


--
-- Name: movies movies_pkey; Type: CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.movies
    ADD CONSTRAINT movies_pkey PRIMARY KEY (id);


--
-- Name: reviews reviews_pkey; Type: CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.reviews
    ADD CONSTRAINT reviews_pkey PRIMARY KEY (id);


--
-- Name: subscription_plans subscription_plans_name_key; Type: CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.subscription_plans
    ADD CONSTRAINT subscription_plans_name_key UNIQUE (name);


--
-- Name: subscription_plans subscription_plans_pkey; Type: CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.subscription_plans
    ADD CONSTRAINT subscription_plans_pkey PRIMARY KEY (id);


--
-- Name: movie_ai_summaries unique_movie_ai_summary_movie; Type: CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.movie_ai_summaries
    ADD CONSTRAINT unique_movie_ai_summary_movie UNIQUE (movie_id);


--
-- Name: reviews unique_user_movie_review; Type: CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.reviews
    ADD CONSTRAINT unique_user_movie_review UNIQUE (user_id, movie_id);


--
-- Name: watchlists unique_user_watchlist_name; Type: CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.watchlists
    ADD CONSTRAINT unique_user_watchlist_name UNIQUE (user_id, name);


--
-- Name: user_subscriptions user_subscriptions_pkey; Type: CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.user_subscriptions
    ADD CONSTRAINT user_subscriptions_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: watchlists watchlists_pkey; Type: CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.watchlists
    ADD CONSTRAINT watchlists_pkey PRIMARY KEY (id);


--
-- Name: idx_audit_log_changed_at; Type: INDEX; Schema: moviereview; Owner: -
--

CREATE INDEX idx_audit_log_changed_at ON moviereview.audit_log USING btree (changed_at);


--
-- Name: idx_audit_log_table_record; Type: INDEX; Schema: moviereview; Owner: -
--

CREATE INDEX idx_audit_log_table_record ON moviereview.audit_log USING btree (table_name, record_id);


--
-- Name: idx_movie_actors_actor_id; Type: INDEX; Schema: moviereview; Owner: -
--

CREATE INDEX idx_movie_actors_actor_id ON moviereview.movie_actors USING btree (actor_id);


--
-- Name: idx_movie_creators_creator_id; Type: INDEX; Schema: moviereview; Owner: -
--

CREATE INDEX idx_movie_creators_creator_id ON moviereview.movie_creators USING btree (creator_id);


--
-- Name: idx_movie_genres_genre_id; Type: INDEX; Schema: moviereview; Owner: -
--

CREATE INDEX idx_movie_genres_genre_id ON moviereview.movie_genres USING btree (genre_id);


--
-- Name: idx_movie_watchlists_movie_id; Type: INDEX; Schema: moviereview; Owner: -
--

CREATE INDEX idx_movie_watchlists_movie_id ON moviereview.movie_watchlists USING btree (movie_id);


--
-- Name: idx_movies_description_trgm; Type: INDEX; Schema: moviereview; Owner: -
--

CREATE INDEX idx_movies_description_trgm ON moviereview.movies USING gin (lower(description) moviereview.gin_trgm_ops);


--
-- Name: idx_movies_title_trgm; Type: INDEX; Schema: moviereview; Owner: -
--

CREATE INDEX idx_movies_title_trgm ON moviereview.movies USING gin (lower((title)::text) moviereview.gin_trgm_ops);


--
-- Name: idx_reviews_movie_created_id; Type: INDEX; Schema: moviereview; Owner: -
--

CREATE INDEX idx_reviews_movie_created_id ON moviereview.reviews USING btree (movie_id, created_at DESC, id DESC);


--
-- Name: idx_reviews_user_id; Type: INDEX; Schema: moviereview; Owner: -
--

CREATE INDEX idx_reviews_user_id ON moviereview.reviews USING btree (user_id);


--
-- Name: idx_user_subscriptions_active_expiry; Type: INDEX; Schema: moviereview; Owner: -
--

CREATE INDEX idx_user_subscriptions_active_expiry ON moviereview.user_subscriptions USING btree (expires_at) WHERE ((status)::text = 'ACTIVE'::text);


--
-- Name: idx_user_subscriptions_plan_id; Type: INDEX; Schema: moviereview; Owner: -
--

CREATE INDEX idx_user_subscriptions_plan_id ON moviereview.user_subscriptions USING btree (plan_id);


--
-- Name: idx_user_subscriptions_user_id; Type: INDEX; Schema: moviereview; Owner: -
--

CREATE INDEX idx_user_subscriptions_user_id ON moviereview.user_subscriptions USING btree (user_id);


--
-- Name: idx_watchlists_user_id; Type: INDEX; Schema: moviereview; Owner: -
--

CREATE INDEX idx_watchlists_user_id ON moviereview.watchlists USING btree (user_id);


--
-- Name: actors trg_audit_actors; Type: TRIGGER; Schema: moviereview; Owner: -
--

CREATE TRIGGER trg_audit_actors AFTER INSERT OR DELETE OR UPDATE ON moviereview.actors FOR EACH ROW EXECUTE FUNCTION moviereview.audit_trigger();


--
-- Name: creators trg_audit_creators; Type: TRIGGER; Schema: moviereview; Owner: -
--

CREATE TRIGGER trg_audit_creators AFTER INSERT OR DELETE OR UPDATE ON moviereview.creators FOR EACH ROW EXECUTE FUNCTION moviereview.audit_trigger();


--
-- Name: genres trg_audit_genres; Type: TRIGGER; Schema: moviereview; Owner: -
--

CREATE TRIGGER trg_audit_genres AFTER INSERT OR DELETE OR UPDATE ON moviereview.genres FOR EACH ROW EXECUTE FUNCTION moviereview.audit_trigger();


--
-- Name: movie_ai_summaries trg_audit_movie_ai_summaries; Type: TRIGGER; Schema: moviereview; Owner: -
--

CREATE TRIGGER trg_audit_movie_ai_summaries AFTER INSERT OR DELETE OR UPDATE ON moviereview.movie_ai_summaries FOR EACH ROW EXECUTE FUNCTION moviereview.audit_trigger();


--
-- Name: movies trg_audit_movies; Type: TRIGGER; Schema: moviereview; Owner: -
--

CREATE TRIGGER trg_audit_movies AFTER INSERT OR DELETE OR UPDATE ON moviereview.movies FOR EACH ROW EXECUTE FUNCTION moviereview.audit_trigger();


--
-- Name: reviews trg_audit_reviews; Type: TRIGGER; Schema: moviereview; Owner: -
--

CREATE TRIGGER trg_audit_reviews AFTER INSERT OR DELETE OR UPDATE ON moviereview.reviews FOR EACH ROW EXECUTE FUNCTION moviereview.audit_trigger();


--
-- Name: subscription_plans trg_audit_subscription_plans; Type: TRIGGER; Schema: moviereview; Owner: -
--

CREATE TRIGGER trg_audit_subscription_plans AFTER INSERT OR DELETE OR UPDATE ON moviereview.subscription_plans FOR EACH ROW EXECUTE FUNCTION moviereview.audit_trigger();


--
-- Name: user_subscriptions trg_audit_user_subscriptions; Type: TRIGGER; Schema: moviereview; Owner: -
--

CREATE TRIGGER trg_audit_user_subscriptions AFTER INSERT OR DELETE OR UPDATE ON moviereview.user_subscriptions FOR EACH ROW EXECUTE FUNCTION moviereview.audit_trigger();


--
-- Name: users trg_audit_users; Type: TRIGGER; Schema: moviereview; Owner: -
--

CREATE TRIGGER trg_audit_users AFTER INSERT OR DELETE OR UPDATE ON moviereview.users FOR EACH ROW EXECUTE FUNCTION moviereview.audit_trigger();


--
-- Name: watchlists trg_audit_watchlists; Type: TRIGGER; Schema: moviereview; Owner: -
--

CREATE TRIGGER trg_audit_watchlists AFTER INSERT OR DELETE OR UPDATE ON moviereview.watchlists FOR EACH ROW EXECUTE FUNCTION moviereview.audit_trigger();


--
-- Name: audit_log fk_audit_log_changed_by; Type: FK CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.audit_log
    ADD CONSTRAINT fk_audit_log_changed_by FOREIGN KEY (changed_by) REFERENCES moviereview.users(id) ON DELETE SET NULL;


--
-- Name: movie_actors fk_movie_actors_actor; Type: FK CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.movie_actors
    ADD CONSTRAINT fk_movie_actors_actor FOREIGN KEY (actor_id) REFERENCES moviereview.actors(id) ON DELETE CASCADE;


--
-- Name: movie_actors fk_movie_actors_movie; Type: FK CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.movie_actors
    ADD CONSTRAINT fk_movie_actors_movie FOREIGN KEY (movie_id) REFERENCES moviereview.movies(id) ON DELETE CASCADE;


--
-- Name: movie_ai_summaries fk_movie_ai_summaries_movie; Type: FK CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.movie_ai_summaries
    ADD CONSTRAINT fk_movie_ai_summaries_movie FOREIGN KEY (movie_id) REFERENCES moviereview.movies(id) ON DELETE CASCADE;


--
-- Name: movie_creators fk_movie_creators_creator; Type: FK CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.movie_creators
    ADD CONSTRAINT fk_movie_creators_creator FOREIGN KEY (creator_id) REFERENCES moviereview.creators(id) ON DELETE CASCADE;


--
-- Name: movie_creators fk_movie_creators_movie; Type: FK CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.movie_creators
    ADD CONSTRAINT fk_movie_creators_movie FOREIGN KEY (movie_id) REFERENCES moviereview.movies(id) ON DELETE CASCADE;


--
-- Name: movie_genres fk_movie_genres_genre; Type: FK CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.movie_genres
    ADD CONSTRAINT fk_movie_genres_genre FOREIGN KEY (genre_id) REFERENCES moviereview.genres(id) ON DELETE CASCADE;


--
-- Name: movie_genres fk_movie_genres_movie; Type: FK CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.movie_genres
    ADD CONSTRAINT fk_movie_genres_movie FOREIGN KEY (movie_id) REFERENCES moviereview.movies(id) ON DELETE CASCADE;


--
-- Name: movie_watchlists fk_movie_watchlists_movie; Type: FK CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.movie_watchlists
    ADD CONSTRAINT fk_movie_watchlists_movie FOREIGN KEY (movie_id) REFERENCES moviereview.movies(id) ON DELETE CASCADE;


--
-- Name: movie_watchlists fk_movie_watchlists_watchlist; Type: FK CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.movie_watchlists
    ADD CONSTRAINT fk_movie_watchlists_watchlist FOREIGN KEY (watchlist_id) REFERENCES moviereview.watchlists(id) ON DELETE CASCADE;


--
-- Name: reviews fk_reviews_movie; Type: FK CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.reviews
    ADD CONSTRAINT fk_reviews_movie FOREIGN KEY (movie_id) REFERENCES moviereview.movies(id) ON DELETE CASCADE;


--
-- Name: reviews fk_reviews_user; Type: FK CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.reviews
    ADD CONSTRAINT fk_reviews_user FOREIGN KEY (user_id) REFERENCES moviereview.users(id) ON DELETE CASCADE;


--
-- Name: user_subscriptions fk_user_subscriptions_plan; Type: FK CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.user_subscriptions
    ADD CONSTRAINT fk_user_subscriptions_plan FOREIGN KEY (plan_id) REFERENCES moviereview.subscription_plans(id) ON DELETE RESTRICT;


--
-- Name: user_subscriptions fk_user_subscriptions_user; Type: FK CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.user_subscriptions
    ADD CONSTRAINT fk_user_subscriptions_user FOREIGN KEY (user_id) REFERENCES moviereview.users(id) ON DELETE CASCADE;


--
-- Name: watchlists fk_watchlists_user; Type: FK CONSTRAINT; Schema: moviereview; Owner: -
--

ALTER TABLE ONLY moviereview.watchlists
    ADD CONSTRAINT fk_watchlists_user FOREIGN KEY (user_id) REFERENCES moviereview.users(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict yFkb787pvrYcKvNu2DCOt40ufGmC60CmtSwWyeTjFg2ihvl6KLkeRP89M1WRGHE

