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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(30) NOT NULL,
    size integer,
    planet_id integer,
    composition text
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    size_lightyears numeric(12,2),
    description text,
    mass_in_billion integer,
    shape character varying(30)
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
    name character varying(50) NOT NULL,
    in_orbit boolean,
    planet_id integer,
    gravity numeric(4,2),
    size integer,
    is_destroyed boolean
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
    is_rogue boolean,
    star_id integer,
    in_orbit boolean,
    age_in_million integer,
    gravity_ms2 numeric(4,2),
    star_name character varying(30)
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
    in_orbit boolean,
    galaxy_id integer,
    is_alive boolean,
    solar_radii numeric(10,2),
    age_in_million integer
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
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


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
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Phobos', 14, 4, 'Dark, carbon-rich rock(C-type material simiar to carbonaceous chondrite asteroids)');
INSERT INTO public.asteroid VALUES (2, 'Himalia', 87, 5, 'Dark carbonaceous rock (C- or D-type asteroid material)');
INSERT INTO public.asteroid VALUES (3, 'Phoebe', 132, 6, 'Roughly 50% rock and 50% water ice, covered in a dark carbonaceous surface layer');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 105700.00, 'Our home galaxy containing the solar system, featuring a central bar structure and four major spiral arms', 1500, 'Barred Spiral');
INSERT INTO public.galaxy VALUES (2, 'Andromeda (M31)', 152000.00, 'The closest major galaxy to the Milky Way and the alrgest member of the Local Group', 1500, 'Barred Spiral');
INSERT INTO public.galaxy VALUES (3, 'Triangulum (M33)', 61100.00, 'The third-largest member of the Local Group, known for its high rate of active star formation', 50, 'Spiral');
INSERT INTO public.galaxy VALUES (4, 'Messier 87 (M87)', 132000.00, 'A massive galaxy in the Virgo Cluster famous for its relativistic plasma jet and imaged supermassive black hole', 2400, 'Supergiant Elliptical');
INSERT INTO public.galaxy VALUES (5, 'Sombrero (M104)', 49000.00, 'Characterized by a bright nucleus, a large central bulge, anda prominent dark dust lane in its inclined disk.', 800, 'Unbarred Spiral');
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 14000.00, 'A nearby satellite galaxy of the Milky Way disrupted by tidal interactions, containing the Tarantula Nebula', 10, 'Irregular');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', true, 3, 1.62, 1737, false);
INSERT INTO public.moon VALUES (2, 'Phobos', true, 4, 0.01, 11, false);
INSERT INTO public.moon VALUES (3, 'Deimos', true, 4, 0.00, 6, false);
INSERT INTO public.moon VALUES (4, 'Io', true, 5, 1.80, 1822, false);
INSERT INTO public.moon VALUES (5, 'Europa', true, 5, 1.32, 1561, false);
INSERT INTO public.moon VALUES (6, 'Ganymede', true, 5, 1.43, 2634, false);
INSERT INTO public.moon VALUES (7, 'Callisto', true, 5, 1.24, 2410, false);
INSERT INTO public.moon VALUES (8, 'Amalthea', true, 5, 0.02, 84, false);
INSERT INTO public.moon VALUES (9, 'Titan', true, 6, 1.35, 2575, false);
INSERT INTO public.moon VALUES (10, 'Enceladus', true, 6, 0.11, 252, false);
INSERT INTO public.moon VALUES (11, 'Mimas', true, 6, 0.06, 198, false);
INSERT INTO public.moon VALUES (12, 'Tethys', true, 6, 0.15, 531, false);
INSERT INTO public.moon VALUES (13, 'Dione', true, 6, 0.23, 561, false);
INSERT INTO public.moon VALUES (14, 'Rhea', true, 6, 0.26, 764, false);
INSERT INTO public.moon VALUES (15, 'Iapetus', true, 6, 0.22, 735, false);
INSERT INTO public.moon VALUES (16, 'Chrysalis', false, 6, 0.10, 200, true);
INSERT INTO public.moon VALUES (17, 'Titania', true, 7, 0.38, 788, false);
INSERT INTO public.moon VALUES (18, 'Oberon', true, 7, 0.35, 761, false);
INSERT INTO public.moon VALUES (19, 'Miranda', true, 7, 0.08, 236, false);
INSERT INTO public.moon VALUES (20, 'Triton', true, 8, 0.78, 1353, false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', false, 1, false, 4503, 3.70, NULL);
INSERT INTO public.planet VALUES (2, 'Venus', false, 1, false, 4503, 8.87, NULL);
INSERT INTO public.planet VALUES (3, 'Earth', false, 1, true, 4543, 9.81, NULL);
INSERT INTO public.planet VALUES (4, 'Mars', false, 1, true, 4603, 3.72, NULL);
INSERT INTO public.planet VALUES (5, 'Jupiter', false, 1, true, 4603, 24.79, NULL);
INSERT INTO public.planet VALUES (6, 'Saturn', false, 1, true, 4503, 10.44, NULL);
INSERT INTO public.planet VALUES (7, 'Uranus', false, 1, true, 4503, 8.69, NULL);
INSERT INTO public.planet VALUES (8, 'Neptune', false, 1, true, 4503, 11.15, NULL);
INSERT INTO public.planet VALUES (9, 'PSO J318.5-22', true, 2, false, 23, 15.80, NULL);
INSERT INTO public.planet VALUES (10, 'OGLE-2016-BLG-1928', true, 3, false, 5000, 8.50, NULL);
INSERT INTO public.planet VALUES (11, 'CFBDSIR 2149-0403', true, 4, false, 120, 19.95, NULL);
INSERT INTO public.planet VALUES (12, 'SIMP 0136+0933', true, 5, false, 200, 31.60, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', true, 1, true, 1.00, 4600);
INSERT INTO public.star VALUES (2, 'Sirius A', false, 1, true, 1.71, 242);
INSERT INTO public.star VALUES (3, 'Betelgeuse', false, 1, true, 764.00, 10);
INSERT INTO public.star VALUES (4, 'AE Andromedae', false, 2, true, 55.00, 4);
INSERT INTO public.star VALUES (5, 'Var 83', false, 3, true, 150.00, 3);
INSERT INTO public.star VALUES (6, 'Sanduleak-69202', false, 6, false, 40.00, 12);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 3, true);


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

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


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
-- Name: asteroid asteroid_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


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

