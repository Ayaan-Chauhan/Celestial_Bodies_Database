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
    name character varying(50) NOT NULL,
    diameter_in_km integer,
    is_hazardous boolean,
    star_id integer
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
    constellation character varying(40),
    description text,
    designations text,
    our_galaxy boolean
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
    name character varying(40) NOT NULL,
    diameter_in_km integer NOT NULL,
    temprature_in_celcius integer NOT NULL,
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
    has_life boolean,
    star_id integer,
    distance_in_lightyears numeric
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
    distance_in_lightyears numeric NOT NULL,
    galaxy_id integer,
    star_class character varying(30)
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

INSERT INTO public.asteroid VALUES (1, 'Ceres', 939, false, 2);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 525, false, 2);
INSERT INTO public.asteroid VALUES (3, 'Pallas', 512, false, 2);
INSERT INTO public.asteroid VALUES (4, 'Hygiea', 434, false, 2);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Andromeda', 'Andromeda', 'Andromeda is the closest big galaxy to the Milky Way and is expected to collide with the Milky Way around 4.5 billion years from now. The two will eventually merge into a single new galaxy called Milkdromeda According to simulations, this object would probably be a giant elliptical galaxy, but with a centre showing less stellar density than current elliptical galaxies.', 'M31, NGC 224, UGC 454, PGC 2557', false);
INSERT INTO public.galaxy VALUES (2, 'Backward Galaxy', 'Centaurus', 'It seems to rotate in the opposite direction to what it should according to its shape.', 'NGC 4622, PGC 42701', false);
INSERT INTO public.galaxy VALUES (3, 'Butterfly Galaxies', 'Virgo', 'Binary galaxies. It looks like a pair of butterfly wings.', 'NGC 4567 & 4568, UGC 7776 & 7777, PGC 42064 & 42069', false);
INSERT INTO public.galaxy VALUES (4, 'Comet Galaxy', 'Sculptor', 'The comet effect is caused by tidal stripping by its galaxy cluster, Abell 2667.', 'VCC 1217, IC 3418', false);
INSERT INTO public.galaxy VALUES (5, 'Hoag’s Galaxy', 'Serpens', 'It is of the subtype Hoag-type galaxy, and may in fact be a polar-ring galaxy with the ring in the plane of rotation of the central object.', 'PGC 54559', false);
INSERT INTO public.galaxy VALUES (6, 'Milky Way', 'Sagittarius', 'The appearance from Earth of the galaxy—a band of light. The galaxy containing the Sun and its Solar System, and therefore Earth.', '', true);
INSERT INTO public.galaxy VALUES (7, 'Tadpole Galaxy', 'Draco', 'It has a long tail, like a tadpole.', 'UGC 10214, Arp 188, PGC 57129', false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Phobos', 22, -40, 13);
INSERT INTO public.moon VALUES (2, 'Deimos', 12, -40, 13);
INSERT INTO public.moon VALUES (3, 'Io', 3643, -155, 14);
INSERT INTO public.moon VALUES (4, 'Callisto', 4821, -155, 14);
INSERT INTO public.moon VALUES (5, 'Ganymede', 5268, -160, 14);
INSERT INTO public.moon VALUES (6, 'Europa', 3122, -170, 14);
INSERT INTO public.moon VALUES (7, 'Mimas', 397, -200, 15);
INSERT INTO public.moon VALUES (8, 'Enceladus', 499, -200, 15);
INSERT INTO public.moon VALUES (9, 'Tethys', 1060, -187, 15);
INSERT INTO public.moon VALUES (10, 'Dione', 1118, -186, 15);
INSERT INTO public.moon VALUES (11, 'Rhea', 1528, -174, 15);
INSERT INTO public.moon VALUES (12, 'Titan', 5150, -178, 15);
INSERT INTO public.moon VALUES (13, 'Iapetus', 1436, -143, 15);
INSERT INTO public.moon VALUES (14, 'Miranda', 472, -187, 17);
INSERT INTO public.moon VALUES (15, 'Ariel', 1158, -213, 17);
INSERT INTO public.moon VALUES (16, 'Umbriel', 1169, -198, 17);
INSERT INTO public.moon VALUES (17, 'Titania', 1578, -203, 17);
INSERT INTO public.moon VALUES (18, 'Oberon', 1523, -203, 17);
INSERT INTO public.moon VALUES (19, 'Triton', 2700, -235, 16);
INSERT INTO public.moon VALUES (20, 'Proteus', 420, -220, 16);
INSERT INTO public.moon VALUES (21, 'Nereid', 340, -220, 16);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Proxima Centauri b', false, 1, 4.2);
INSERT INTO public.planet VALUES (2, 'Proxima Centauri c', false, 1, 4.2);
INSERT INTO public.planet VALUES (3, 'Proxima Centauri d', false, 1, 4.2);
INSERT INTO public.planet VALUES (4, 'Barnard''s Star b', false, 1, 6);
INSERT INTO public.planet VALUES (5, 'Wolf 359 b', false, 2, 7.9);
INSERT INTO public.planet VALUES (6, 'Wolf 359 c', false, 2, 7.9);
INSERT INTO public.planet VALUES (7, 'Lalande 21185 c', false, 2, 8.3);
INSERT INTO public.planet VALUES (8, 'Luyten 726-8 A b', false, 2, 8.9);
INSERT INTO public.planet VALUES (9, 'Epsilon Eridani b', false, 2, 10.5);
INSERT INTO public.planet VALUES (10, 'Epsilon Eridani c', false, 2, 10.5);
INSERT INTO public.planet VALUES (11, 'Mercury', false, 2, 0.00000055);
INSERT INTO public.planet VALUES (12, 'Venus', false, 2, 0.00000044);
INSERT INTO public.planet VALUES (13, 'Mars', false, 2, 0.00000068);
INSERT INTO public.planet VALUES (14, 'Jupiter', false, 2, 0.0000055);
INSERT INTO public.planet VALUES (15, 'Saturn', false, 2, 0.000012);
INSERT INTO public.planet VALUES (16, 'Neptune', false, 2, 0.000040);
INSERT INTO public.planet VALUES (17, 'Uranus', false, 2, 0.000025);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'α Centauri B (Toliman)', 4.36, 6, 'Orange dwarf');
INSERT INTO public.star VALUES (2, 'Sun', 0.0000158, 6, 'Yellow dwarf');
INSERT INTO public.star VALUES (3, 'Tau Ceti', 11.75, 6, 'Yellow dwarf');
INSERT INTO public.star VALUES (4, 'Luyten’s Star', 12.20, 6, 'Red dwarf');
INSERT INTO public.star VALUES (5, 'Rigel', 860, 6, 'Blue supergiant');
INSERT INTO public.star VALUES (6, 'Sirius', 8.6, 6, 'White main-sequence');
INSERT INTO public.star VALUES (8, 'HD 155520', 3400, 3, 'Hot white dwarf');
INSERT INTO public.star VALUES (7, 'Canopus', 310, 6, 'Bright giant');


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 4, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 17, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 8, true);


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
-- Name: asteroid asteroid_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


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
-- Name: star star_from_galaxy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_from_galaxy_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

