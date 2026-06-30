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
    name character varying(50) NOT NULL,
    description text,
    has_life integer,
    age_in_millions_of_years integer,
    galaxy_types character varying(30)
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
-- Name: galaxy_types; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy_types (
    galaxy_types_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text
);


ALTER TABLE public.galaxy_types OWNER TO freecodecamp;

--
-- Name: galaxy_types_galaxy_types_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_types_galaxy_types_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_types_galaxy_types_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_types_galaxy_types_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_types_galaxy_types_id_seq OWNED BY public.galaxy_types.galaxy_types_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    has_life integer,
    age_in_millions integer,
    is_spherical boolean,
    distance_from_earth numeric(10,2),
    planet_id integer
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
    name character varying(50) NOT NULL,
    description text,
    has_life integer,
    age_in_millions integer,
    is_spherical boolean,
    planet_types character varying(30),
    distance_from_earth numeric(10,2),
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
    name character varying(50) NOT NULL,
    description text,
    has_life integer,
    age_in_millions integer,
    distance_from_earth numeric(10,2),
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
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: galaxy_types galaxy_types_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_types ALTER COLUMN galaxy_types_id SET DEFAULT nextval('public.galaxy_types_galaxy_types_id_seq'::regclass);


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
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy', 1, 13600, 'Barred Spiral');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Closest large galaxy to us', 0, 10000, 'Spiral');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Third largest in the Local Group', 0, 12000, 'Spiral');
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'Famous interacting spiral galaxy', 0, 400, 'Grand Design Spiral');
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Bright nucleus with a large central bulge', 0, 13000, 'Unbarred Spiral');
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 'Satellite galaxy of the Milky Way', 0, 13001, 'Magellanic Spiral');


--
-- Data for Name: galaxy_types; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy_types VALUES (1, 'Spiral', 'Has long, twisting arms of stars and gas');
INSERT INTO public.galaxy_types VALUES (2, 'Elliptical', 'Egg-shaped and contains mostly older stars');
INSERT INTO public.galaxy_types VALUES (3, 'Irregular', 'Has no defined shape or structure');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (21, 'The Moon', 'Earths only natural satellite', 0, 4530, true, 0.38, 16);
INSERT INTO public.moon VALUES (22, 'Phobos', 'Larger moon of Mars', 0, 4500, false, 54.60, 17);
INSERT INTO public.moon VALUES (23, 'Deimos', 'Smaller moon of Mars', 0, 4500, false, 54.60, 17);
INSERT INTO public.moon VALUES (24, 'Io', 'Volcanically active moon of Jupiter', 0, 4503, true, 628.30, 18);
INSERT INTO public.moon VALUES (25, 'Europa', 'Subsurface ocean moon of Jupiter', 0, 4503, true, 628.30, 18);
INSERT INTO public.moon VALUES (26, 'Ganymede', 'Largest moon in the Solar System', 0, 4503, true, 628.30, 18);
INSERT INTO public.moon VALUES (27, 'Callisto', 'Heavily cratered moon of Jupiter', 0, 4503, true, 628.30, 18);
INSERT INTO public.moon VALUES (28, 'Mimas', 'Looks like the Death Star', 0, 4503, true, 1272.00, 19);
INSERT INTO public.moon VALUES (29, 'Enceladus', 'Icy geyser moon of Saturn', 0, 4503, true, 1272.00, 19);
INSERT INTO public.moon VALUES (30, 'Tethys', 'Mid-sized icy moon of Saturn', 0, 4503, true, 1272.00, 19);
INSERT INTO public.moon VALUES (31, 'Dione', 'Heavily cratered icy moon', 0, 4503, true, 1272.00, 19);
INSERT INTO public.moon VALUES (32, 'Rhea', 'Saturns second-largest moon', 0, 4503, true, 1272.00, 19);
INSERT INTO public.moon VALUES (33, 'Titan', 'Has a dense atmosphere and organic lakes', 0, 4503, true, 1272.00, 19);
INSERT INTO public.moon VALUES (34, 'Iapetus', 'Two-toned moon of Saturn', 0, 4503, true, 1272.00, 19);
INSERT INTO public.moon VALUES (35, 'Sirius Moon A', 'Hypothetical rocky moon', 0, 200, true, 8.60, 20);
INSERT INTO public.moon VALUES (36, 'Sirius Moon B', 'Small asteroid capture', 0, 200, false, 8.61, 20);
INSERT INTO public.moon VALUES (37, 'Alpha Cen Moon 1', 'Exomoon orbiting Alpha Cen A1', 0, 5000, true, 4.37, 22);
INSERT INTO public.moon VALUES (38, 'Betelgeuse Dust Moon', 'Scorched rocky chunk', 0, 7000, false, 642.00, 23);
INSERT INTO public.moon VALUES (39, 'Rigel Ice Lump', 'Frozen solid captured object', 0, 6000, false, 860.00, 24);
INSERT INTO public.moon VALUES (40, 'Vega Dust Ball', 'Young accumulator of debris', 0, 400, false, 25.00, 25);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (14, 'Mercury', 'Closest planet to the Sun', 0, 4503, true, 'Terrestrial', 0.61, 1);
INSERT INTO public.planet VALUES (15, 'Venus', 'Second planet from the Sun', 0, 4503, true, 'Terrestrial', 0.28, 1);
INSERT INTO public.planet VALUES (16, 'Earth', 'Our home planet with life', 1, 4543, true, 'Terrestrial', 0.00, 1);
INSERT INTO public.planet VALUES (17, 'Mars', 'The Red Planet', 0, 4603, true, 'Terrestrial', 0.52, 1);
INSERT INTO public.planet VALUES (18, 'Jupiter', 'Largest planet in our system', 0, 4503, true, 'Gas Giant', 4.20, 1);
INSERT INTO public.planet VALUES (19, 'Saturn', 'Famous for its ring system', 0, 4503, true, 'Gas Giant', 8.00, 1);
INSERT INTO public.planet VALUES (20, 'Sirius b1', 'Exoplanet near Sirius', 0, 200, true, 'Super Earth', 8.60, 2);
INSERT INTO public.planet VALUES (21, 'Sirius b2', 'Gas giant near Sirius', 0, 240, true, 'Gas Giant', 8.65, 2);
INSERT INTO public.planet VALUES (22, 'Alpha Cen A1', 'Rocky planet in closest system', 0, 5000, true, 'Terrestrial', 4.37, 3);
INSERT INTO public.planet VALUES (23, 'Betelgeuse Prime', 'Massive scorched world', 0, 7000, true, 'Hot Jupiter', 642.00, 4);
INSERT INTO public.planet VALUES (24, 'Rigel Minor', 'Icy planet far from its supergiant', 0, 6000, true, 'Ice Giant', 860.00, 5);
INSERT INTO public.planet VALUES (25, 'Vega Prime', 'Young planet surrounded by dust', 0, 400, true, 'Exoplanet', 25.00, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'The star at the center of our Solar System', 1, 4603, 0.00, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 'The brightest star in the night sky', 0, 242, 8.60, 1);
INSERT INTO public.star VALUES (3, 'Alpha Centauri A', 'Closest star system to the Solar System', 0, 5300, 4.37, 1);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 'A distinct reddish semiregular variable star', 0, 8000, 642.50, 1);
INSERT INTO public.star VALUES (5, 'Rigel', 'A blue supergiant star in the constellation of Orion', 0, 8000, 860.00, 1);
INSERT INTO public.star VALUES (6, 'Vega', 'The fifth-brightest star in the night sky', 0, 455, 25.04, 1);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: galaxy_types_galaxy_types_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_types_galaxy_types_id_seq', 3, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 40, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 25, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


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
-- Name: galaxy_types galaxy_types_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_types
    ADD CONSTRAINT galaxy_types_name_key UNIQUE (name);


--
-- Name: galaxy_types galaxy_types_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_types
    ADD CONSTRAINT galaxy_types_pkey PRIMARY KEY (galaxy_types_id);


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
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

