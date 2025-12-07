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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    width numeric NOT NULL,
    age integer NOT NULL,
    cool boolean,
    pretty boolean,
    description text DEFAULT ''::text NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying NOT NULL,
    width numeric NOT NULL,
    age integer NOT NULL,
    cool boolean,
    pretty boolean,
    planet_id integer NOT NULL,
    description text DEFAULT ''::text NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: nebula; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.nebula (
    name character varying(30) NOT NULL,
    width numeric NOT NULL,
    age integer NOT NULL,
    cool boolean,
    pretty boolean,
    description text,
    galaxy_id integer NOT NULL,
    nebula_id integer NOT NULL
);


ALTER TABLE public.nebula OWNER TO freecodecamp;

--
-- Name: nebula_nebula_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.nebula_nebula_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.nebula_nebula_id_seq OWNER TO freecodecamp;

--
-- Name: nebula_nebula_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.nebula_nebula_id_seq OWNED BY public.nebula.nebula_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying NOT NULL,
    width numeric NOT NULL,
    age integer NOT NULL,
    cool boolean,
    pretty boolean,
    star_id integer NOT NULL,
    description text DEFAULT ''::text NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying NOT NULL,
    width numeric NOT NULL,
    age integer NOT NULL,
    cool boolean,
    pretty boolean,
    galaxy_id integer NOT NULL,
    description text DEFAULT ''::text NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_id_seq OWNER TO freecodecamp;

--
-- Name: star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_id_seq'::regclass);


--
-- Name: nebula nebula_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebula ALTER COLUMN nebula_id SET DEFAULT nextval('public.nebula_nebula_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 105700.5, 13600, true, true, '');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 220000.0, 10000, false, true, '');
INSERT INTO public.galaxy VALUES (3, 'Sombrero', 49000.2, 12700, true, false, '');
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 60000.0, 12000, true, true, 'Famous spiral galaxy with distinct arms.');
INSERT INTO public.galaxy VALUES (5, 'Triangulum', 30000.0, 13000, false, true, 'A small spiral galaxy in the Local Group.');
INSERT INTO public.galaxy VALUES (6, 'Pinwheel', 170000.0, 14000, true, true, 'A massive face-on spiral galaxy.');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 0.27, 4500, true, true, 3, '');
INSERT INTO public.moon VALUES (2, 'Phobos', 0.01, 4500, false, false, 4, '');
INSERT INTO public.moon VALUES (3, 'Deimos', 0.006, 4500, false, false, 4, '');
INSERT INTO public.moon VALUES (4, 'Europa', 0.24, 4500, true, true, 5, '');
INSERT INTO public.moon VALUES (5, 'Ganymede', 0.41, 4500, false, true, 5, '');
INSERT INTO public.moon VALUES (6, 'Callisto', 0.38, 4500, false, false, 5, '');
INSERT INTO public.moon VALUES (7, 'Io', 0.29, 4500, true, false, 5, '');
INSERT INTO public.moon VALUES (8, 'Titan', 0.40, 4500, false, true, 6, 'Largest moon of Saturn.');
INSERT INTO public.moon VALUES (9, 'Rhea', 0.15, 4500, false, false, 6, 'Moon of Saturn.');
INSERT INTO public.moon VALUES (10, 'Iapetus', 0.14, 4500, false, false, 6, 'Moon of Saturn.');
INSERT INTO public.moon VALUES (11, 'Proxima b-I', 0.3, 4500, true, false, 7, 'Moon of Proxima b.');
INSERT INTO public.moon VALUES (12, 'Proxima b-II', 0.25, 4500, false, true, 7, 'Second moon of Proxima b.');
INSERT INTO public.moon VALUES (13, 'Proxima c-I', 0.35, 4500, true, true, 8, 'Moon of Proxima c.');
INSERT INTO public.moon VALUES (14, 'Proxima c-II', 0.28, 4500, false, false, 8, 'Second moon of Proxima c.');
INSERT INTO public.moon VALUES (15, 'Sirius Planet A-I', 0.2, 240, true, true, 9, 'Moon of Sirius Planet A.');
INSERT INTO public.moon VALUES (16, 'Sirius Planet A-II', 0.15, 240, false, false, 9, 'Second moon of Sirius Planet A.');
INSERT INTO public.moon VALUES (17, 'Sirius Planet B-I', 0.25, 240, true, false, 10, 'Moon of Sirius Planet B.');
INSERT INTO public.moon VALUES (18, 'Sirius Planet B-II', 0.22, 240, false, true, 10, 'Second moon of Sirius Planet B.');
INSERT INTO public.moon VALUES (19, 'Andromeda Prime-I', 0.5, 6000, true, true, 11, 'Moon of Andromeda Prime.');
INSERT INTO public.moon VALUES (20, 'Andromeda Secundus-I', 0.4, 6000, false, true, 12, 'Moon of Andromeda Secundus.');


--
-- Data for Name: nebula; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.nebula VALUES ('Orion Nebula', 24.0, 3000, true, true, 'A bright stellar nursery in the Milky Way.', 1, 1);
INSERT INTO public.nebula VALUES ('Crab Nebula', 11.0, 1000, false, true, 'A supernova remnant in the Milky Way.', 1, 2);
INSERT INTO public.nebula VALUES ('Sombrero Nebula', 15.5, 5000, true, false, 'A faint nebula in the Sombrero galaxy.', 3, 3);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 0.38, 4500, false, false, 1, '');
INSERT INTO public.planet VALUES (2, 'Venus', 0.95, 4500, false, true, 1, '');
INSERT INTO public.planet VALUES (3, 'Earth', 1.0, 4500, true, true, 1, '');
INSERT INTO public.planet VALUES (4, 'Mars', 0.53, 4500, false, false, 1, '');
INSERT INTO public.planet VALUES (5, 'Jupiter', 11.2, 4500, false, true, 1, '');
INSERT INTO public.planet VALUES (6, 'Saturn', 9.4, 4500, false, true, 1, '');
INSERT INTO public.planet VALUES (7, 'Proxima b', 1.1, 4500, true, false, 2, 'Exoplanet orbiting Proxima Centauri.');
INSERT INTO public.planet VALUES (8, 'Proxima c', 1.3, 4500, false, false, 2, 'Second exoplanet orbiting Proxima Centauri.');
INSERT INTO public.planet VALUES (9, 'Sirius Planet A', 0.9, 240, true, true, 3, 'Orbiting Sirius A.');
INSERT INTO public.planet VALUES (10, 'Sirius Planet B', 1.5, 240, false, false, 3, 'Second planet orbiting Sirius A.');
INSERT INTO public.planet VALUES (11, 'Andromeda Prime', 2.0, 6000, true, true, 4, 'Fictional planet in Andromeda.');
INSERT INTO public.planet VALUES (12, 'Andromeda Secundus', 1.7, 6000, false, true, 5, 'Second fictional planet in Andromeda.');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sol', 1.0, 4600, true, true, 1, '');
INSERT INTO public.star VALUES (2, 'Alpha Centauri A', 1.2, 5500, false, true, 1, '');
INSERT INTO public.star VALUES (3, 'Sirius A', 1.7, 242, true, false, 1, '');
INSERT INTO public.star VALUES (4, 'Andromeda Star A', 2.1, 6000, false, false, 2, '');
INSERT INTO public.star VALUES (5, 'Andromeda Star B', 1.4, 4300, true, false, 2, '');
INSERT INTO public.star VALUES (6, 'Sombrero Prime', 1.9, 5000, false, true, 3, '');


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 1, false);


--
-- Name: moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_seq', 1, false);


--
-- Name: nebula_nebula_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.nebula_nebula_id_seq', 1, false);


--
-- Name: planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_seq', 1, false);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 1, false);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: nebula nebula_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebula
    ADD CONSTRAINT nebula_name_key UNIQUE (name);


--
-- Name: nebula nebula_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebula
    ADD CONSTRAINT nebula_pkey PRIMARY KEY (nebula_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: nebula nebula_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebula
    ADD CONSTRAINT nebula_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: planet planet_star_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

