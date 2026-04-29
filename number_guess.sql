--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer,
    number_of_guesses integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 5, 826);
INSERT INTO public.games VALUES (2, 5, 229);
INSERT INTO public.games VALUES (3, 6, 578);
INSERT INTO public.games VALUES (4, 6, 77);
INSERT INTO public.games VALUES (5, 5, 533);
INSERT INTO public.games VALUES (6, 5, 830);
INSERT INTO public.games VALUES (7, 5, 73);
INSERT INTO public.games VALUES (8, 7, 11);
INSERT INTO public.games VALUES (9, 8, 987);
INSERT INTO public.games VALUES (10, 8, 422);
INSERT INTO public.games VALUES (11, 9, 655);
INSERT INTO public.games VALUES (12, 9, 523);
INSERT INTO public.games VALUES (13, 8, 579);
INSERT INTO public.games VALUES (14, 8, 364);
INSERT INTO public.games VALUES (15, 8, 451);
INSERT INTO public.games VALUES (16, 10, 757);
INSERT INTO public.games VALUES (17, 10, 847);
INSERT INTO public.games VALUES (18, 11, 636);
INSERT INTO public.games VALUES (19, 11, 595);
INSERT INTO public.games VALUES (20, 10, 599);
INSERT INTO public.games VALUES (21, 10, 455);
INSERT INTO public.games VALUES (22, 10, 40);
INSERT INTO public.games VALUES (23, 12, 970);
INSERT INTO public.games VALUES (24, 12, 625);
INSERT INTO public.games VALUES (25, 13, 44);
INSERT INTO public.games VALUES (26, 13, 792);
INSERT INTO public.games VALUES (27, 12, 17);
INSERT INTO public.games VALUES (28, 12, 34);
INSERT INTO public.games VALUES (29, 12, 878);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'user_1777475641033');
INSERT INTO public.users VALUES (2, 'user_1777475641032');
INSERT INTO public.users VALUES (3, 'user_1777475835297');
INSERT INTO public.users VALUES (4, 'user_1777475835296');
INSERT INTO public.users VALUES (5, 'user_1777476169277');
INSERT INTO public.users VALUES (6, 'user_1777476169276');
INSERT INTO public.users VALUES (7, 'jsh');
INSERT INTO public.users VALUES (8, 'user_1777476360439');
INSERT INTO public.users VALUES (9, 'user_1777476360438');
INSERT INTO public.users VALUES (10, 'user_1777476977820');
INSERT INTO public.users VALUES (11, 'user_1777476977819');
INSERT INTO public.users VALUES (12, 'user_1777477086301');
INSERT INTO public.users VALUES (13, 'user_1777477086300');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 29, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 13, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

