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
    galaxy_types character varying(30) NOT NULL,
    description text,
    est_star_count_in_billion integer,
    est_distance_in_mil_ly numeric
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
-- Name: mission; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.mission (
    mission_id integer NOT NULL,
    name character varying(50) NOT NULL,
    destination character varying(30) NOT NULL,
    visited_year integer NOT NULL,
    mission_successful boolean NOT NULL,
    description text
);


ALTER TABLE public.mission OWNER TO freecodecamp;

--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    age_in_millions_of_years integer,
    has_life boolean,
    is_spherical boolean,
    distance_from_earth numeric,
    planet_id integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: moon_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_galaxy_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    planet_types character varying(30) NOT NULL,
    description text,
    age_in_millions_of_years integer,
    has_life boolean,
    is_spherical boolean,
    star_id integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: planet_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_galaxy_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    temp_in_kelvin integer,
    age_in_millions_of_years integer,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: star_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_galaxy_id_seq OWNED BY public.star.star_id;


--
-- Name: visited_visited_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.visited_visited_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.visited_visited_id_seq OWNER TO freecodecamp;

--
-- Name: visited_visited_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.visited_visited_id_seq OWNED BY public.mission.mission_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: mission mission_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission ALTER COLUMN mission_id SET DEFAULT nextval('public.visited_visited_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_galaxy_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_galaxy_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_galaxy_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 'The galaxy that contains our Solar System and billions of other stars.', 2000, 0.026);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 'A large spiral galaxy and the nearest major galaxy to the Milky Way.', 10000, 2.537);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 'A spiral galaxy located in the constellation Triangulum and part of the Local Group.', 400, 2.730);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Spiral', 'A galaxy known for its bright central bulge and prominent dark dust lane.', 8000, 31.100);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Spiral', 'A beautiful spiral galaxy known for its well-defined spiral arms and interacting companion galaxy.', 1000, 23.000);
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 'Irregular', 'An irregular dwarf galaxy that is a satellite of the Milky Way.', 300, 0.163);


--
-- Data for Name: mission; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.mission VALUES (1, 'Apollo 11', 'Moon', 1969, true, 'First crewed mission to land humans on the Moon.');
INSERT INTO public.mission VALUES (2, 'Viking 1', 'Mars', 1976, true, 'First successful US landing mission on Mars.');
INSERT INTO public.mission VALUES (3, 'Voyager 1', 'Jupiter', 1979, true, 'Space probe that explored Jupiter and its moons.');
INSERT INTO public.mission VALUES (4, 'Cassini', 'Saturn', 2004, true, 'Spacecraft that studied Saturn and its moons.');
INSERT INTO public.mission VALUES (5, 'New Horizons', 'Pluto', 2015, true, 'Space probe that performed the first close flyby of Pluto.');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Earth natural satellite and the fifth largest moon in the Solar System.', 4500, false, true, 0.3844, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'The larger and closer of the two moons orbiting Mars.', 4500, false, false, 78.3, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'The smaller and more distant natural satellite of Mars.', 4500, false, false, 78.3, 4);
INSERT INTO public.moon VALUES (4, 'Io', 'A volcanic moon of Jupiter known for its extremely active surface.', 4500, false, true, 628.3, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 'An icy moon of Jupiter believed to have a subsurface ocean.', 4500, false, true, 628.3, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'The largest moon in the Solar System and the only known moon with its own magnetic field.', 4500, false, true, 628.3, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 'A heavily cratered moon of Jupiter with an ancient surface.', 4500, false, true, 628.3, 5);
INSERT INTO public.moon VALUES (8, 'Amalthea', 'A small irregular moon of Jupiter with a reddish surface.', 4500, false, false, 628.3, 5);
INSERT INTO public.moon VALUES (9, 'Titan', 'Saturn largest moon, known for its thick atmosphere and methane lakes.', 4500, false, true, 1275, 6);
INSERT INTO public.moon VALUES (10, 'Enceladus', 'An icy moon of Saturn that releases water vapor and ice particles into space.', 4500, false, true, 1275, 6);
INSERT INTO public.moon VALUES (11, 'Rhea', 'The second largest moon of Saturn, consisting mostly of ice.', 4500, false, true, 1275, 6);
INSERT INTO public.moon VALUES (12, 'Iapetus', 'A moon of Saturn known for its unusual contrast between bright and dark hemispheres.', 4500, false, true, 1275, 6);
INSERT INTO public.moon VALUES (13, 'Dione', 'An icy moon of Saturn with bright ice cliffs and numerous craters.', 4500, false, true, 1275, 6);
INSERT INTO public.moon VALUES (14, 'Tethys', 'An icy moon of Saturn featuring a large impact crater called Odysseus.', 4500, false, true, 1275, 6);
INSERT INTO public.moon VALUES (15, 'Mimas', 'A small moon of Saturn famous for its large Herschel impact crater.', 4500, false, true, 1275, 6);
INSERT INTO public.moon VALUES (16, 'Miranda', 'A small moon of Uranus with an unusual surface of cliffs and valleys.', 4500, false, true, 2720, 7);
INSERT INTO public.moon VALUES (17, 'Ariel', 'An icy moon of Uranus with a surface marked by valleys and craters.', 4500, false, true, 2720, 7);
INSERT INTO public.moon VALUES (18, 'Umbriel', 'A dark icy moon of Uranus with an ancient heavily cratered surface.', 4500, false, true, 2720, 7);
INSERT INTO public.moon VALUES (19, 'Titania', 'The largest moon of Uranus, featuring large canyons and impact craters.', 4500, false, true, 2720, 7);
INSERT INTO public.moon VALUES (20, 'Triton', 'The largest moon of Neptune, orbiting in the opposite direction of Neptune rotation.', 4500, false, true, 4350, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Terrestrial', 'The smallest planet in the Solar System and the closest to the Sun.', 4500, false, true, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Terrestrial', 'A rocky planet with an extremely hot atmosphere rich in carbon dioxide.', 4500, false, true, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Terrestrial', 'The only known planet to support life, with liquid water on its surface.', 4540, true, true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'Terrestrial', 'A cold desert planet known for its reddish appearance and evidence of ancient water.', 4500, false, true, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Gas Giant', 'The largest planet in the Solar System, famous for its Great Red Spot.', 4500, false, true, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Gas Giant', 'A gas giant famous for its large and beautiful ring system.', 4500, false, true, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice Giant', 'An ice giant that rotates on its side and has a blue-green atmosphere.', 4500, false, true, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Ice Giant', 'A distant ice giant known for its strong winds and deep blue appearance.', 4500, false, true, 1);
INSERT INTO public.planet VALUES (9, 'TRAPPIST-1 b', 'Terrestrial', 'A rocky exoplanet orbiting the red dwarf star TRAPPIST-1.', 7600, false, true, 5);
INSERT INTO public.planet VALUES (10, 'TRAPPIST-1 c', 'Terrestrial', 'A rocky exoplanet with a dense atmosphere that may contain carbon dioxide.', 7600, false, true, 5);
INSERT INTO public.planet VALUES (11, 'TRAPPIST-1 d', 'Terrestrial', 'A small rocky exoplanet orbiting within the TRAPPIST-1 planetary system.', 7600, false, true, 5);
INSERT INTO public.planet VALUES (12, 'TRAPPIST-1 e', 'Terrestrial', 'A rocky exoplanet located in the habitable zone of the TRAPPIST-1 system.', 7600, false, true, 5);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'The star at the center of our solar system', 5778, 4600, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 'The brightest star in the night sky', 9940, 242, 1);
INSERT INTO public.star VALUES (3, 'Proxima Centauri', 'The closest known star to the Sun', 3042, 4850, 1);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 'A red supergiant star in the Orion constellation', 3600, 10, 1);
INSERT INTO public.star VALUES (5, 'Vega', 'A bright blue-white star in the Lyra constellation', 9602, 455, 1);
INSERT INTO public.star VALUES (6, 'Rigel', 'A blue supergiant star in the Orion constellation', 11000, 8, 1);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_galaxy_id_seq', 20, true);


--
-- Name: planet_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_galaxy_id_seq', 12, true);


--
-- Name: star_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_galaxy_id_seq', 6, true);


--
-- Name: visited_visited_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.visited_visited_id_seq', 5, true);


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
-- Name: moon moon_moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_name_key UNIQUE (name);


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
-- Name: mission visited_mission_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission
    ADD CONSTRAINT visited_mission_name_key UNIQUE (name);


--
-- Name: mission visited_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.mission
    ADD CONSTRAINT visited_pkey PRIMARY KEY (mission_id);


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

