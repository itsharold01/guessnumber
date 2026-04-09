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
    best_guess integer NOT NULL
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
    username character varying(22) NOT NULL,
    frequent_games integer DEFAULT 0 NOT NULL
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

INSERT INTO public.games VALUES (1, 1, 48);
INSERT INTO public.games VALUES (2, 1, 611);
INSERT INTO public.games VALUES (3, 2, 81);
INSERT INTO public.games VALUES (4, 2, 444);
INSERT INTO public.games VALUES (5, 1, 205);
INSERT INTO public.games VALUES (6, 1, 340);
INSERT INTO public.games VALUES (7, 1, 413);
INSERT INTO public.games VALUES (8, 3, 525);
INSERT INTO public.games VALUES (9, 3, 171);
INSERT INTO public.games VALUES (10, 4, 118);
INSERT INTO public.games VALUES (11, 4, 369);
INSERT INTO public.games VALUES (12, 3, 978);
INSERT INTO public.games VALUES (13, 3, 602);
INSERT INTO public.games VALUES (14, 3, 565);
INSERT INTO public.games VALUES (15, 5, 323);
INSERT INTO public.games VALUES (16, 5, 766);
INSERT INTO public.games VALUES (17, 6, 446);
INSERT INTO public.games VALUES (18, 6, 923);
INSERT INTO public.games VALUES (19, 5, 376);
INSERT INTO public.games VALUES (20, 5, 25);
INSERT INTO public.games VALUES (21, 5, 426);
INSERT INTO public.games VALUES (22, 7, 39);
INSERT INTO public.games VALUES (23, 7, 902);
INSERT INTO public.games VALUES (24, 8, 903);
INSERT INTO public.games VALUES (25, 8, 866);
INSERT INTO public.games VALUES (26, 7, 727);
INSERT INTO public.games VALUES (27, 7, 502);
INSERT INTO public.games VALUES (28, 7, 230);
INSERT INTO public.games VALUES (29, 9, 459);
INSERT INTO public.games VALUES (30, 9, 926);
INSERT INTO public.games VALUES (31, 10, 156);
INSERT INTO public.games VALUES (32, 10, 451);
INSERT INTO public.games VALUES (33, 9, 422);
INSERT INTO public.games VALUES (34, 9, 65);
INSERT INTO public.games VALUES (35, 9, 309);
INSERT INTO public.games VALUES (36, 11, 107);
INSERT INTO public.games VALUES (37, 11, 436);
INSERT INTO public.games VALUES (38, 12, 897);
INSERT INTO public.games VALUES (39, 12, 813);
INSERT INTO public.games VALUES (40, 11, 280);
INSERT INTO public.games VALUES (41, 11, 978);
INSERT INTO public.games VALUES (42, 11, 537);
INSERT INTO public.games VALUES (43, 13, 291);
INSERT INTO public.games VALUES (44, 13, 168);
INSERT INTO public.games VALUES (45, 14, 183);
INSERT INTO public.games VALUES (46, 14, 586);
INSERT INTO public.games VALUES (47, 13, 31);
INSERT INTO public.games VALUES (48, 13, 384);
INSERT INTO public.games VALUES (49, 13, 252);
INSERT INTO public.games VALUES (50, 15, 612);
INSERT INTO public.games VALUES (51, 15, 87);
INSERT INTO public.games VALUES (52, 16, 361);
INSERT INTO public.games VALUES (53, 16, 436);
INSERT INTO public.games VALUES (54, 15, 270);
INSERT INTO public.games VALUES (55, 15, 402);
INSERT INTO public.games VALUES (56, 15, 111);
INSERT INTO public.games VALUES (57, 17, 191);
INSERT INTO public.games VALUES (58, 17, 401);
INSERT INTO public.games VALUES (59, 18, 323);
INSERT INTO public.games VALUES (60, 18, 74);
INSERT INTO public.games VALUES (61, 17, 738);
INSERT INTO public.games VALUES (62, 17, 464);
INSERT INTO public.games VALUES (63, 17, 868);
INSERT INTO public.games VALUES (64, 19, 56);
INSERT INTO public.games VALUES (65, 19, 363);
INSERT INTO public.games VALUES (66, 20, 718);
INSERT INTO public.games VALUES (67, 20, 118);
INSERT INTO public.games VALUES (68, 19, 864);
INSERT INTO public.games VALUES (69, 19, 154);
INSERT INTO public.games VALUES (70, 19, 612);
INSERT INTO public.games VALUES (71, 21, 678);
INSERT INTO public.games VALUES (72, 21, 77);
INSERT INTO public.games VALUES (73, 22, 610);
INSERT INTO public.games VALUES (74, 22, 403);
INSERT INTO public.games VALUES (75, 21, 529);
INSERT INTO public.games VALUES (76, 21, 414);
INSERT INTO public.games VALUES (77, 21, 611);
INSERT INTO public.games VALUES (78, 23, 654);
INSERT INTO public.games VALUES (79, 23, 669);
INSERT INTO public.games VALUES (80, 24, 172);
INSERT INTO public.games VALUES (81, 24, 830);
INSERT INTO public.games VALUES (82, 23, 445);
INSERT INTO public.games VALUES (83, 23, 193);
INSERT INTO public.games VALUES (84, 23, 739);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (2, 'user_1775713316183', 2);
INSERT INTO public.users VALUES (1, 'user_1775713316184', 5);
INSERT INTO public.users VALUES (24, 'user_1775714993882', 2);
INSERT INTO public.users VALUES (4, 'user_1775713439928', 2);
INSERT INTO public.users VALUES (3, 'user_1775713439929', 5);
INSERT INTO public.users VALUES (23, 'user_1775714993883', 5);
INSERT INTO public.users VALUES (6, 'user_1775713510244', 2);
INSERT INTO public.users VALUES (5, 'user_1775713510245', 5);
INSERT INTO public.users VALUES (8, 'user_1775713540681', 2);
INSERT INTO public.users VALUES (7, 'user_1775713540682', 5);
INSERT INTO public.users VALUES (10, 'user_1775713588542', 2);
INSERT INTO public.users VALUES (9, 'user_1775713588543', 5);
INSERT INTO public.users VALUES (12, 'user_1775713799600', 2);
INSERT INTO public.users VALUES (11, 'user_1775713799601', 5);
INSERT INTO public.users VALUES (14, 'user_1775714661297', 2);
INSERT INTO public.users VALUES (13, 'user_1775714661298', 5);
INSERT INTO public.users VALUES (16, 'user_1775714695582', 2);
INSERT INTO public.users VALUES (15, 'user_1775714695583', 5);
INSERT INTO public.users VALUES (18, 'user_1775714737949', 2);
INSERT INTO public.users VALUES (17, 'user_1775714737950', 5);
INSERT INTO public.users VALUES (20, 'user_1775714895050', 2);
INSERT INTO public.users VALUES (19, 'user_1775714895051', 5);
INSERT INTO public.users VALUES (22, 'user_1775714981446', 2);
INSERT INTO public.users VALUES (21, 'user_1775714981447', 5);


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 84, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 24, true);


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

