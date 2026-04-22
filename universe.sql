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
    name character varying(60) NOT NULL,
    age_in_millions_of_years bigint NOT NULL,
    description text,
    distance_from_earth numeric(15,2),
    celestial_coordinates point NOT NULL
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
    name character varying(60) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    description text,
    distance_from_earth numeric(15,2),
    is_spherical boolean NOT NULL,
    planet_id integer NOT NULL,
    celestial_coordinates point NOT NULL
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
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(60) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    description text,
    has_life boolean NOT NULL,
    distance_from_earth numeric(15,2),
    star_id integer NOT NULL,
    celestial_coordinates point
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
-- Name: satellite; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.satellite (
    name character varying(30) NOT NULL,
    country character varying(60) NOT NULL,
    is_operational boolean NOT NULL,
    distance_from_earth numeric(15,2),
    launched date NOT NULL,
    satellite_id integer NOT NULL
);


ALTER TABLE public.satellite OWNER TO freecodecamp;

--
-- Name: satellite_satellite_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.satellite_satellite_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.satellite_satellite_id_seq OWNER TO freecodecamp;

--
-- Name: satellite_satellite_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.satellite_satellite_id_seq OWNED BY public.satellite.satellite_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(60) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    description text,
    distance_from_earth numeric(15,2),
    galaxy_id integer NOT NULL,
    celestial_coordinates point NOT NULL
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
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_id_seq'::regclass);


--
-- Name: satellite satellite_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.satellite ALTER COLUMN satellite_id SET DEFAULT nextval('public.satellite_satellite_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'milky way', 13600000000, NULL, NULL, '(266.4168,-29.0078)');
INSERT INTO public.galaxy VALUES (2, 'andromeda', 10000000000, NULL, NULL, '(10.6847,41.2692)');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 12000000000, NULL, NULL, '(23.4583,30.6601)');
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 13000000000, NULL, NULL, '(190,-11.6231)');
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 400000000, NULL, NULL, '(202.4696,47.1953)');
INSERT INTO public.galaxy VALUES (6, 'redeemer', 3000000, NULL, NULL, '(-7.6847,-7.2692)');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 4510, 'The only natural satellite of Earth.', 0.38, true, 1, '(0.5,0.5)');
INSERT INTO public.moon VALUES (2, 'Phobos', 4500, 'Larger and closer of the two Martian moons.', 225.00, false, 2, '(1.2,3.4)');
INSERT INTO public.moon VALUES (3, 'Deimos', 4500, 'Smaller, outermost moon of Mars.', 225.00, false, 2, '(1.5,3.8)');
INSERT INTO public.moon VALUES (4, 'Io', 4500, 'Most geologically active object in the solar system.', 628.70, true, 3, '(10.1,20.2)');
INSERT INTO public.moon VALUES (5, 'Europa', 4500, 'Possesses a subsurface ocean of liquid water.', 628.70, true, 3, '(10.5,20.6)');
INSERT INTO public.moon VALUES (6, 'Ganymede', 4500, 'Largest moon in the solar system.', 628.70, true, 3, '(11,21)');
INSERT INTO public.moon VALUES (7, 'Callisto', 4500, 'Heavily cratered and ancient surface.', 628.70, true, 3, '(11.5,21.5)');
INSERT INTO public.moon VALUES (8, 'Triton', 4500, 'Orbits in a direction opposite to planet rotation.', 4300.00, true, 4, '(50,60)');
INSERT INTO public.moon VALUES (9, 'Proteus', 4500, 'One of the darkest objects in the solar system.', 4300.00, false, 4, '(50.5,60.5)');
INSERT INTO public.moon VALUES (10, 'Proxima-1', 4850, 'Hypothetical rocky moon.', 40208000.00, true, 5, '(100.1,100.1)');
INSERT INTO public.moon VALUES (11, 'Wolf-Alpha', 4000, 'Exomoon orbiting a red dwarf planet.', 132400000.00, true, 6, '(200.2,200.2)');
INSERT INTO public.moon VALUES (12, 'Gliese-Exo', 2000, 'Large icy moon.', 223000000.00, true, 7, '(300.3,300.3)');
INSERT INTO public.moon VALUES (13, 'Trappist-Moon-A', 7000, 'Small rocky moon.', 378000000.00, true, 8, '(400.4,400.4)');
INSERT INTO public.moon VALUES (14, 'Trappist-Moon-B', 7000, 'Tiny asteroid-like moon.', 378000000.00, false, 8, '(400.5,400.5)');
INSERT INTO public.moon VALUES (15, 'LHS-S1', 5000, 'Super-Earth moon.', 380000000.00, true, 9, '(500.5,500.5)');
INSERT INTO public.moon VALUES (16, 'TOI-700-I', 1500, 'Young volcanic moon.', 950000000.00, true, 10, '(600.6,600.6)');
INSERT INTO public.moon VALUES (17, 'Kepler-186-m1', 4000, 'Distant exomoon.', 5500000000.00, true, 11, '(700.7,700.7)');
INSERT INTO public.moon VALUES (18, 'Kepler-186-m2', 4000, 'Non-spherical satellite.', 5500000000.00, false, 11, '(700.8,700.8)');
INSERT INTO public.moon VALUES (19, 'Kepler-442-alpha', 2900, 'Potentially habitable moon.', 11000000000.00, true, 12, '(800.8,800.8)');
INSERT INTO public.moon VALUES (20, 'Kepler-442-beta', 2900, 'Small dusty moon.', 11000000000.00, false, 12, '(800.9,800.9)');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 4540, 'Our home planet; only world known to support life.', true, 0.00, 1, NULL);
INSERT INTO public.planet VALUES (2, 'Mars', 4500, 'Red planet; home to Olympus Mons and ancient dry riverbeds.', false, 0.00, 1, NULL);
INSERT INTO public.planet VALUES (3, 'Jupiter', 4603, 'Massive gas giant with a centuries-old storm system. ', false, 0.00, 1, NULL);
INSERT INTO public.planet VALUES (4, 'Neptune', 4503, 'Windy ice giant at the edge of our solar system.', false, 0.00, 1, NULL);
INSERT INTO public.planet VALUES (5, 'Proxima b', 4850, 'Terrestrial planet orbiting the closest star to our Sun.', true, 4.24, 2, NULL);
INSERT INTO public.planet VALUES (6, 'Wolf 1061c', 4500, 'Rocky super-Earth located in a nearby red dwarf system.', true, 14.10, 3, NULL);
INSERT INTO public.planet VALUES (7, 'Gliese 667 Cc', 2000, 'Super-Earth receiving similar energy levels to Earth.', true, 23.60, 4, NULL);
INSERT INTO public.planet VALUES (8, 'TRAPPIST-1e', 7600, 'Extremely similar to Earth in size and density.', false, 40.70, 5, NULL);
INSERT INTO public.planet VALUES (9, 'LHS 1140 b', 5000, 'Massive rocky planet, prime target for atmosphere search.', false, 41.00, 6, NULL);
INSERT INTO public.planet VALUES (10, 'TOI-700 d', 1500, ' First Earth-sized habitable zone planet found by TESS.', false, 101.40, 6, NULL);
INSERT INTO public.planet VALUES (11, ' Kepler-186f', 4000, 'First planet found in another stars liquid water zone.', true, 580.00, 4, NULL);
INSERT INTO public.planet VALUES (12, 'Kepler-442b', 2900, 'Rocky world that may be more habitable than Earth itself.', true, 1200.00, 4, NULL);


--
-- Data for Name: satellite; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.satellite VALUES ('ISS', 'multinational', true, 408.00, '1998-11-20', 1);
INSERT INTO public.satellite VALUES ('Hubble', 'United States', true, 547.00, '1990-04-24', 2);
INSERT INTO public.satellite VALUES ('Sputnik 1', 'Soviet Union', false, 577.00, '1957-10-04', 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sirius A', 230, 'The brightest star in our night sky; a white main-sequence star.', 8.60, 1, '(101.2872,-16.7161)');
INSERT INTO public.star VALUES (2, 'Betelgeuse', 14, 'A massive red supergiant in Orion; it is expected to go supernova soon in cosmic time.', 642.00, 1, '(88.7929,7.4071)');
INSERT INTO public.star VALUES (3, 'Vega', 455, 'A blue-white star that was once the Northern Pole Star; it rotates very rapidly.', 25.00, 1, '(279.2347,38.7837)');
INSERT INTO public.star VALUES (4, 'Rigel', 10, 'A brilliant blue supergiant in Orion and one of the most luminous stars known.', 860.00, 1, '(78.6345,-8.2016)');
INSERT INTO public.star VALUES (5, 'Antares', 11, 'A red supergiant often called the "Heart of the Scorpion" due to its distinct color.', 550.00, 1, '(247.3519,-26.432)');
INSERT INTO public.star VALUES (6, 'UY Scuti', 20, 'One of the largest known stars by radius; a red supergiant near the galactic center.', 9500.00, 1, '(277.1425,-12.4552)');


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 6, true);


--
-- Name: moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_seq', 20, true);


--
-- Name: planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_id_seq', 12, true);


--
-- Name: satellite_satellite_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.satellite_satellite_id_seq', 3, true);


--
-- Name: star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_id_seq', 6, true);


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
-- Name: satellite satellite_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.satellite
    ADD CONSTRAINT satellite_name_key UNIQUE (name);


--
-- Name: satellite satellite_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.satellite
    ADD CONSTRAINT satellite_pkey PRIMARY KEY (satellite_id);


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

