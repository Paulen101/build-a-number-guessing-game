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
    user_id integer NOT NULL,
    guesses integer NOT NULL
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

INSERT INTO public.games VALUES (1, 1, 633);
INSERT INTO public.games VALUES (2, 1, 138);
INSERT INTO public.games VALUES (3, 2, 620);
INSERT INTO public.games VALUES (4, 2, 798);
INSERT INTO public.games VALUES (5, 1, 827);
INSERT INTO public.games VALUES (6, 1, 49);
INSERT INTO public.games VALUES (7, 1, 346);
INSERT INTO public.games VALUES (8, 3, 91);
INSERT INTO public.games VALUES (9, 3, 477);
INSERT INTO public.games VALUES (10, 4, 133);
INSERT INTO public.games VALUES (11, 4, 771);
INSERT INTO public.games VALUES (12, 3, 881);
INSERT INTO public.games VALUES (13, 3, 395);
INSERT INTO public.games VALUES (14, 3, 276);
INSERT INTO public.games VALUES (15, 5, 666);
INSERT INTO public.games VALUES (16, 5, 450);
INSERT INTO public.games VALUES (17, 6, 864);
INSERT INTO public.games VALUES (18, 6, 562);
INSERT INTO public.games VALUES (19, 5, 274);
INSERT INTO public.games VALUES (20, 5, 740);
INSERT INTO public.games VALUES (21, 5, 581);
INSERT INTO public.games VALUES (22, 8, 689);
INSERT INTO public.games VALUES (23, 8, 822);
INSERT INTO public.games VALUES (24, 9, 8);
INSERT INTO public.games VALUES (25, 9, 389);
INSERT INTO public.games VALUES (26, 8, 348);
INSERT INTO public.games VALUES (27, 8, 309);
INSERT INTO public.games VALUES (28, 8, 654);
INSERT INTO public.games VALUES (29, 10, 605);
INSERT INTO public.games VALUES (30, 10, 300);
INSERT INTO public.games VALUES (31, 11, 570);
INSERT INTO public.games VALUES (32, 11, 926);
INSERT INTO public.games VALUES (33, 10, 264);
INSERT INTO public.games VALUES (34, 10, 969);
INSERT INTO public.games VALUES (35, 10, 164);
INSERT INTO public.games VALUES (36, 12, 333);
INSERT INTO public.games VALUES (37, 12, 223);
INSERT INTO public.games VALUES (38, 13, 333);
INSERT INTO public.games VALUES (39, 13, 330);
INSERT INTO public.games VALUES (40, 12, 628);
INSERT INTO public.games VALUES (41, 12, 872);
INSERT INTO public.games VALUES (42, 12, 810);
INSERT INTO public.games VALUES (43, 14, 84);
INSERT INTO public.games VALUES (44, 14, 850);
INSERT INTO public.games VALUES (45, 15, 218);
INSERT INTO public.games VALUES (46, 15, 467);
INSERT INTO public.games VALUES (47, 14, 922);
INSERT INTO public.games VALUES (48, 14, 618);
INSERT INTO public.games VALUES (49, 14, 225);
INSERT INTO public.games VALUES (50, 16, 808);
INSERT INTO public.games VALUES (51, 16, 467);
INSERT INTO public.games VALUES (52, 17, 187);
INSERT INTO public.games VALUES (53, 17, 534);
INSERT INTO public.games VALUES (54, 16, 534);
INSERT INTO public.games VALUES (55, 16, 351);
INSERT INTO public.games VALUES (56, 16, 43);
INSERT INTO public.games VALUES (57, 18, 262);
INSERT INTO public.games VALUES (58, 18, 784);
INSERT INTO public.games VALUES (59, 19, 955);
INSERT INTO public.games VALUES (60, 19, 374);
INSERT INTO public.games VALUES (61, 18, 744);
INSERT INTO public.games VALUES (62, 18, 547);
INSERT INTO public.games VALUES (63, 18, 267);
INSERT INTO public.games VALUES (64, 20, 295);
INSERT INTO public.games VALUES (65, 20, 841);
INSERT INTO public.games VALUES (66, 21, 718);
INSERT INTO public.games VALUES (67, 21, 998);
INSERT INTO public.games VALUES (68, 20, 775);
INSERT INTO public.games VALUES (69, 20, 924);
INSERT INTO public.games VALUES (70, 20, 737);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'user_1777439383551');
INSERT INTO public.users VALUES (2, 'user_1777439383550');
INSERT INTO public.users VALUES (3, 'user_1777439688636');
INSERT INTO public.users VALUES (4, 'user_1777439688635');
INSERT INTO public.users VALUES (5, 'user_1777439805514');
INSERT INTO public.users VALUES (6, 'user_1777439805513');
INSERT INTO public.users VALUES (7, 'as');
INSERT INTO public.users VALUES (8, 'user_1777439870174');
INSERT INTO public.users VALUES (9, 'user_1777439870173');
INSERT INTO public.users VALUES (10, 'user_1777440068715');
INSERT INTO public.users VALUES (11, 'user_1777440068714');
INSERT INTO public.users VALUES (12, 'user_1777440081069');
INSERT INTO public.users VALUES (13, 'user_1777440081068');
INSERT INTO public.users VALUES (14, 'user_1777440090427');
INSERT INTO public.users VALUES (15, 'user_1777440090426');
INSERT INTO public.users VALUES (16, 'user_1777440249615');
INSERT INTO public.users VALUES (17, 'user_1777440249614');
INSERT INTO public.users VALUES (18, 'user_1777440257585');
INSERT INTO public.users VALUES (19, 'user_1777440257584');
INSERT INTO public.users VALUES (20, 'user_1777440263296');
INSERT INTO public.users VALUES (21, 'user_1777440263295');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 70, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 21, true);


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

