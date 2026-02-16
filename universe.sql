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
    description text,
    types_of_galaxy_id integer,
    age_in_billions_of_years numeric(100,1)
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    circumference_in_km integer,
    planet_id integer,
    is_spherical boolean
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    has_life boolean,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    age_in_millions_of_years integer,
    description text,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: types_of_galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.types_of_galaxy (
    types_of_galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text
);


ALTER TABLE public.types_of_galaxy OWNER TO freecodecamp;

--
-- Name: types_of_galaxy_types_of_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.types_of_galaxy_types_of_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.types_of_galaxy_types_of_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: types_of_galaxy_types_of_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.types_of_galaxy_types_of_galaxy_id_seq OWNED BY public.types_of_galaxy.types_of_galaxy_id;


--
-- Name: types_of_planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.types_of_planet (
    types_of_planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text
);


ALTER TABLE public.types_of_planet OWNER TO freecodecamp;

--
-- Name: types_of_planet_types_of_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.types_of_planet_types_of_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.types_of_planet_types_of_planet_id_seq OWNER TO freecodecamp;

--
-- Name: types_of_planet_types_of_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.types_of_planet_types_of_planet_id_seq OWNED BY public.types_of_planet.types_of_planet_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Name: types_of_galaxy types_of_galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.types_of_galaxy ALTER COLUMN types_of_galaxy_id SET DEFAULT nextval('public.types_of_galaxy_types_of_galaxy_id_seq'::regclass);


--
-- Name: types_of_planet types_of_planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.types_of_planet ALTER COLUMN types_of_planet_id SET DEFAULT nextval('public.types_of_planet_types_of_planet_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky way', NULL, 1, 13.6);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', NULL, 1, 10.0);
INSERT INTO public.galaxy VALUES (3, 'Messier 87', NULL, 2, 12.0);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', NULL, 3, 12.0);
INSERT INTO public.galaxy VALUES (5, 'Large Magellanic Cloud', NULL, 4, 13.0);
INSERT INTO public.galaxy VALUES (6, 'Whirlpool', NULL, 1, 8.0);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Ganymede', 16530, 14, true);
INSERT INTO public.moon VALUES (2, 'Callisto', 15140, 14, true);
INSERT INTO public.moon VALUES (3, 'Io', 11450, 14, true);
INSERT INTO public.moon VALUES (4, 'Europa', 9400, 14, true);
INSERT INTO public.moon VALUES (5, 'Amalthea', 525, 14, false);
INSERT INTO public.moon VALUES (6, 'Himalia', 530, 14, false);
INSERT INTO public.moon VALUES (7, 'Elara', 260, 14, false);
INSERT INTO public.moon VALUES (8, 'Thebe', 310, 14, false);
INSERT INTO public.moon VALUES (9, 'Titan', 16180, 13, true);
INSERT INTO public.moon VALUES (10, 'Rhea', 4770, 13, true);
INSERT INTO public.moon VALUES (11, 'Iapetus', 4620, 13, true);
INSERT INTO public.moon VALUES (12, 'Dione', 3520, 13, true);
INSERT INTO public.moon VALUES (13, 'Tethys', 3340, 13, true);
INSERT INTO public.moon VALUES (14, 'Mimas', 1250, 13, true);
INSERT INTO public.moon VALUES (15, 'Titania', 4940, 15, true);
INSERT INTO public.moon VALUES (16, 'Oberon', 4780, 15, true);
INSERT INTO public.moon VALUES (17, 'Miranda', 1480, 15, true);
INSERT INTO public.moon VALUES (18, 'Triton', 8440, 16, true);
INSERT INTO public.moon VALUES (19, 'Proteus', 1310, 16, false);
INSERT INTO public.moon VALUES (20, 'Nereid', 1060, 16, false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (13, 'Saturn', NULL, false, 7);
INSERT INTO public.planet VALUES (14, 'Jupiter', NULL, false, 7);
INSERT INTO public.planet VALUES (15, 'Uranus', NULL, false, 7);
INSERT INTO public.planet VALUES (16, 'Neptune', NULL, false, 7);
INSERT INTO public.planet VALUES (17, 'Mars', NULL, false, 7);
INSERT INTO public.planet VALUES (18, 'Earth', NULL, true, 7);
INSERT INTO public.planet VALUES (19, 'Mercury', NULL, false, 7);
INSERT INTO public.planet VALUES (20, 'Venus', NULL, false, 7);
INSERT INTO public.planet VALUES (21, 'Kepler-90h', NULL, false, 8);
INSERT INTO public.planet VALUES (22, 'Kepler-90g', NULL, false, 8);
INSERT INTO public.planet VALUES (23, 'Kepler-90f', NULL, false, 8);
INSERT INTO public.planet VALUES (24, 'Kepler-90e', NULL, false, 8);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (7, 'Sun', 4600, NULL, 1);
INSERT INTO public.star VALUES (8, 'Kepler-90', 2000, NULL, 1);
INSERT INTO public.star VALUES (9, 'S2', 6, NULL, 1);
INSERT INTO public.star VALUES (10, 'Proxima Centauri', 4850, NULL, 1);
INSERT INTO public.star VALUES (11, 'RS Puppis', 40, NULL, 1);
INSERT INTO public.star VALUES (12, 'R123a1', 2, NULL, 5);


--
-- Data for Name: types_of_galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.types_of_galaxy VALUES (1, 'Spiral', NULL);
INSERT INTO public.types_of_galaxy VALUES (2, 'Elliptical', NULL);
INSERT INTO public.types_of_galaxy VALUES (3, 'Lenticular', NULL);
INSERT INTO public.types_of_galaxy VALUES (4, 'Irregular', NULL);
INSERT INTO public.types_of_galaxy VALUES (5, 'Dwarf', NULL);


--
-- Data for Name: types_of_planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.types_of_planet VALUES (1, 'Terrestrial', NULL);
INSERT INTO public.types_of_planet VALUES (2, 'Gas Giant', NULL);
INSERT INTO public.types_of_planet VALUES (3, 'Ice Giant', NULL);
INSERT INTO public.types_of_planet VALUES (4, 'Dwarf', NULL);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 24, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 12, true);


--
-- Name: types_of_galaxy_types_of_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.types_of_galaxy_types_of_galaxy_id_seq', 5, true);


--
-- Name: types_of_planet_types_of_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.types_of_planet_types_of_planet_id_seq', 4, true);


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
-- Name: types_of_galaxy types_of_galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.types_of_galaxy
    ADD CONSTRAINT types_of_galaxy_name_key UNIQUE (name);


--
-- Name: types_of_galaxy types_of_galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.types_of_galaxy
    ADD CONSTRAINT types_of_galaxy_pkey PRIMARY KEY (types_of_galaxy_id);


--
-- Name: types_of_planet types_of_planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.types_of_planet
    ADD CONSTRAINT types_of_planet_name_key UNIQUE (name);


--
-- Name: types_of_planet types_of_planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.types_of_planet
    ADD CONSTRAINT types_of_planet_pkey PRIMARY KEY (types_of_planet_id);


--
-- Name: galaxy galaxy_types_of_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_types_of_galaxy_id_fkey FOREIGN KEY (types_of_galaxy_id) REFERENCES public.types_of_galaxy(types_of_galaxy_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

