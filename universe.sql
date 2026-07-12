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
    distance_in_ly integer,
    galaxy_type character varying(30),
    has_black_hole boolean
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
    distance_from_planet_in_thousand_km numeric(5,1),
    planet_id integer NOT NULL,
    spherical_id integer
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
    star_id integer NOT NULL,
    planet_size_in_km integer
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
-- Name: spherical; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.spherical (
    spherical_id integer NOT NULL,
    name character varying(30) NOT NULL,
    status boolean
);


ALTER TABLE public.spherical OWNER TO freecodecamp;

--
-- Name: spherical_spherical_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.spherical_spherical_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.spherical_spherical_id_seq OWNER TO freecodecamp;

--
-- Name: spherical_spherical_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.spherical_spherical_id_seq OWNED BY public.spherical.spherical_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    is_supernova boolean,
    galaxy_id integer NOT NULL,
    age_in_billion_years numeric(4,2)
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
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: spherical spherical_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.spherical ALTER COLUMN spherical_id SET DEFAULT nextval('public.spherical_spherical_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 100000, NULL, NULL);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 152000, NULL, NULL);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 60000, NULL, NULL);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 72000, NULL, NULL);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 50000, NULL, NULL);
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 14000, NULL, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 363.3, 3, 1);
INSERT INTO public.moon VALUES (2, 'Phobos', 9.3, 4, NULL);
INSERT INTO public.moon VALUES (3, 'Deimos', 23.4, 4, NULL);
INSERT INTO public.moon VALUES (4, 'Io', 421.7, 5, NULL);
INSERT INTO public.moon VALUES (5, 'Europa', 670.9, 5, NULL);
INSERT INTO public.moon VALUES (6, 'Ganymede', 1070.4, 5, NULL);
INSERT INTO public.moon VALUES (7, 'Titan', 1221.8, 6, NULL);
INSERT INTO public.moon VALUES (8, 'Enceladus', 238.0, 6, NULL);
INSERT INTO public.moon VALUES (9, 'Titania', 435.9, 7, NULL);
INSERT INTO public.moon VALUES (10, 'Oberon', 583.5, 7, NULL);
INSERT INTO public.moon VALUES (11, 'Prime-Alpha', 150.5, 8, NULL);
INSERT INTO public.moon VALUES (12, 'Pup-X', 45.6, 10, NULL);
INSERT INTO public.moon VALUES (13, 'Triton', 354.7, 14, 1);
INSERT INTO public.moon VALUES (14, 'Proteus', 117.6, 14, 2);
INSERT INTO public.moon VALUES (15, 'Nereid', 1353.6, 14, 2);
INSERT INTO public.moon VALUES (16, 'Larissa', 73.5, 14, 2);
INSERT INTO public.moon VALUES (17, 'Galatea', 61.9, 14, 2);
INSERT INTO public.moon VALUES (18, 'Orion-X', 420.5, 15, NULL);
INSERT INTO public.moon VALUES (19, 'North-Starlet', 88.2, 16, NULL);
INSERT INTO public.moon VALUES (20, 'Beetle-Dust', 150.9, 17, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (11, 'Xoret', 'A planet described in-game as having "seen rough times".', 6, NULL);
INSERT INTO public.planet VALUES (13, 'Nill', 'A freezing, desolate planet layered completely in "dry ice".', 6, NULL);
INSERT INTO public.planet VALUES (1, 'Mercury', 'The smallest and closest planet to the Sun, with extreme temperature variations.', 1, 4879);
INSERT INTO public.planet VALUES (2, 'Venus', 'The hottest planet in our solar system due to a thick, heat-trapping atmosphere.', 1, 12104);
INSERT INTO public.planet VALUES (3, 'Earth', 'Our home planet, and the only known astronomical object to harbor life and liquid water.', 1, 12742);
INSERT INTO public.planet VALUES (4, 'Mars', 'Known as the Red Planet, it features a cold desert landscape rich in iron oxide.', 1, 6779);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'The largest planet in our solar system, famous for its giant storm called the Great Red Spot.', 1, 139820);
INSERT INTO public.planet VALUES (6, 'Saturn', 'A massive gas giant easily recognized by its spectacular and extensive ring system.', 1, 116460);
INSERT INTO public.planet VALUES (7, 'Uranus', 'An ice giant that uniquely rotates on a nearly ninety-degree tilt on its side.', 1, 50724);
INSERT INTO public.planet VALUES (8, 'Sirius Prime', 'A rocky, high-gravity world positioned closest to Sirius, scorched by intense ultraviolet radiation.', 2, 18500);
INSERT INTO public.planet VALUES (9, 'Dog Star Major', 'A massive gas giant with a dense, shimmering atmosphere, named after the famous nickname of its parent star.', 2, 125000);
INSERT INTO public.planet VALUES (10, 'Canis Minoris', 'A freezing, ice-covered planet located on the outer fringes of the system, named after the companion constellation.', 2, 8200);
INSERT INTO public.planet VALUES (12, 'Pegas', 'A world uniquely characterized by having atmospheres where "water vapour still remains".', 6, 9500);
INSERT INTO public.planet VALUES (14, 'Neptune', 'The eighth and most distant planet from the Sun, known for its deep blue color, extreme winds, and supersonic storms.', 1, 49244);
INSERT INTO public.planet VALUES (15, 'Rigel Prime', 'A massive super-earth planet illuminated by the brilliant blue-white light of Rigel.', 3, 22000);
INSERT INTO public.planet VALUES (16, 'Polaria', 'A frozen desert world that remains locked in a fixed position relative to its northern star.', 4, NULL);
INSERT INTO public.planet VALUES (17, 'Arrakis-7', 'A scorched planet with a reddish sky, orbiting dangerously close to the dying supergiant star.', 5, 14100);


--
-- Data for Name: spherical; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.spherical VALUES (1, 'Yes', true);
INSERT INTO public.spherical VALUES (2, 'No', false);
INSERT INTO public.spherical VALUES (3, 'Unknown', false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', false, 1, NULL);
INSERT INTO public.star VALUES (2, 'Sirius', false, 1, NULL);
INSERT INTO public.star VALUES (3, 'Rigel', true, 1, NULL);
INSERT INTO public.star VALUES (4, 'Polaris', false, 1, NULL);
INSERT INTO public.star VALUES (5, 'Betelgeuse', true, 1, NULL);
INSERT INTO public.star VALUES (6, 'Vega', false, 1, NULL);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 1, false);


--
-- Name: spherical_spherical_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.spherical_spherical_id_seq', 1, false);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


--
-- Name: galaxy galaxy_galaxy_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_id_key UNIQUE (galaxy_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_moon_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_id_key UNIQUE (moon_id);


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
-- Name: planet planet_planet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_id_key UNIQUE (planet_id);


--
-- Name: spherical spherical_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.spherical
    ADD CONSTRAINT spherical_pkey PRIMARY KEY (spherical_id);


--
-- Name: spherical spherical_spherical_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.spherical
    ADD CONSTRAINT spherical_spherical_id_key UNIQUE (spherical_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_star_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_id_key UNIQUE (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: moon moon_spherical_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_spherical_id_fkey FOREIGN KEY (spherical_id) REFERENCES public.spherical(spherical_id);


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

