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
    name character varying(20) NOT NULL,
    constellation character varying(20),
    name_origin text,
    distance_to_milkyway_in_million_lightyears numeric(10,3)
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
    name character varying(20) NOT NULL,
    orbitspeed_km_sec numeric(10,2),
    description text,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_facts; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon_facts (
    moon_facts_id integer NOT NULL,
    name character varying(30) NOT NULL,
    remarks text NOT NULL,
    moon_id integer
);


ALTER TABLE public.moon_facts OWNER TO freecodecamp;

--
-- Name: moon_facts_moon_facts_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_facts_moon_facts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_facts_moon_facts_id_seq OWNER TO freecodecamp;

--
-- Name: moon_facts_moon_facts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_facts_moon_facts_id_seq OWNED BY public.moon_facts.moon_facts_id;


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
    name character varying(20) NOT NULL,
    moon_count integer,
    is_habitable boolean,
    planet_type character varying(20),
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planets_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planets_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planets_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planets_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planets_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(20) NOT NULL,
    star_type character varying(30),
    has_planets boolean,
    planet_count integer,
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
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: moon_facts moon_facts_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_facts ALTER COLUMN moon_facts_id SET DEFAULT nextval('public.moon_facts_moon_facts_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planets_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Sagittarius', 'The appearance from earth of the galaxy - a band of light', 0.000);
INSERT INTO public.galaxy VALUES (2, 'Backward Galaxy', 'Centaurus', 'It appears to rotate backwards, as the tips of the spiral arms point in the direction of rotation', 0.108);
INSERT INTO public.galaxy VALUES (3, 'Comet Galaxy', 'Sculptor', 'The galaxy is named after its unusual appearance, looking like a comet', 3300.026);
INSERT INTO public.galaxy VALUES (4, 'Dusty Hand Galaxy', 'Camelopardalis', 'Named after the dust lanes and spiral arms of the galaxy', 69.974);
INSERT INTO public.galaxy VALUES (5, 'Eye of God Galaxy', 'Eridanus', 'Named after its structural appearance', 26.050);
INSERT INTO public.galaxy VALUES (6, 'Fried Egg Galaxy', 'Pegasus', 'Due to its similar appearance to a Fried Egg', 72.400);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 1.02, 'Surface: Rocky, with many craters and ancient lava plains.', 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 2.14, 'The larger moon and is gradually spiraling inward toward Mars', 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 1.35, 'The smaller and orbits farther from the planet.', 4);
INSERT INTO public.moon VALUES (4, 'Io', 1.35, 'The most volcanically active body in the solar system', 5);
INSERT INTO public.moon VALUES (5, 'Europa', 13.70, 'An icy moon that may have a liquid-water ocean beneath its surface', 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 10.90, 'The largest moon in the solar system', 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 8.20, 'A heavily cratered moon with a very old surface', 5);
INSERT INTO public.moon VALUES (8, 'Titan', 5.57, 'Saturn’s largest moon, with a thick atmosphere', 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 13.40, 'Has icy plumes erupting from its surface', 6);
INSERT INTO public.moon VALUES (10, 'Rhea', 8.47, 'Saturn’s second-largest moon', 6);
INSERT INTO public.moon VALUES (11, 'Lapetus', 3.27, 'Has a striking bright and dark appearance', 6);
INSERT INTO public.moon VALUES (12, 'Dione', 3.56, 'One of Saturn’s larger icy moons', 6);
INSERT INTO public.moon VALUES (13, 'Tethys', 3.94, 'Known for a very large impact crater', 6);
INSERT INTO public.moon VALUES (14, 'Mimas', 14.30, 'Has a prominent giant crater', 6);
INSERT INTO public.moon VALUES (15, 'Hyperion', 5.10, 'Has an irregular shape and tumbles chaotically', 6);
INSERT INTO public.moon VALUES (16, 'Phoebe', 1.70, 'A distant moon that orbits in the opposite direction to Saturn’s rotation', 6);
INSERT INTO public.moon VALUES (17, 'Miranda', 6.70, 'smallest of the five major moons; its surface has enormous canyons and varied terrain', 7);
INSERT INTO public.moon VALUES (18, 'Ariel', 5.50, 'has a bright, heavily fractured surface with valleys and many small craters.', 7);
INSERT INTO public.moon VALUES (19, 'Umbriel', 5.50, 'dark and ancient, with many large craters', 7);
INSERT INTO public.moon VALUES (20, 'Titania', 5.50, 'the largest Uranian moon, about 1,578 km (980 miles) across', 7);
INSERT INTO public.moon VALUES (21, 'Oberon', 3.10, 'the outermost major moon; it is old and heavily cratered', 7);
INSERT INTO public.moon VALUES (22, 'Triton', 4.39, 'aLargest moon; discovered in 1846. It orbits backward relative to Neptune’s rotation, suggesting Neptune captured it.sd', 8);
INSERT INTO public.moon VALUES (23, 'Nereid', 1.10, 'Discovered in 1949; has a highly elongated orbit.', 8);
INSERT INTO public.moon VALUES (24, 'Naiad', 16.80, 'Small inner moon discovered by Voyager 2 in 1989.', 8);
INSERT INTO public.moon VALUES (25, 'Thalassa', 14.30, 'Small inner moon discovered by Voyager 2 in 1989', 8);
INSERT INTO public.moon VALUES (26, 'Despina', 12.00, 'Inner moon discovered by Voyager 2 in 1989; orbits near Neptune’s rings', 8);
INSERT INTO public.moon VALUES (27, 'Galatea', 11.00, 'Inner moon discovered by Voyager 2 in 1989', 8);
INSERT INTO public.moon VALUES (28, 'Larissa', 10.30, 'irst seen from Earth in 1981 and later confirmed by Voyager 2 in 1989.', 8);
INSERT INTO public.moon VALUES (29, 'Proteus', 7.60, 'Neptune’s second-largest moon; discovered by Voyager 2 in 1989.', 8);
INSERT INTO public.moon VALUES (30, 'Halimede', 6.40, 'Small, distant moon discovered in 2002.', 8);


--
-- Data for Name: moon_facts; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon_facts VALUES (1, 'Distance from Earth', '384,400 km', 1);
INSERT INTO public.moon_facts VALUES (2, 'Size', '3,475 km dia', 1);
INSERT INTO public.moon_facts VALUES (3, 'Mass', '7.35 x 10²² kg', 1);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 0, false, 'Terrestrial', 1);
INSERT INTO public.planet VALUES (2, 'Venus', 0, false, 'Terrestrial', 1);
INSERT INTO public.planet VALUES (3, 'Earth', 1, true, 'Terrestrial', 1);
INSERT INTO public.planet VALUES (4, 'Mars', 2, NULL, 'Terrestrial', 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 115, false, 'Gas Giant', 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 293, false, 'Gas Giant', 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 28, false, 'Gas Giant', 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 16, false, 'Gas Giant', 1);
INSERT INTO public.planet VALUES (9, 'Barnard b', 0, false, 'Terrestrial', 3);
INSERT INTO public.planet VALUES (10, 'Barnard c', 0, false, 'Terrestrial', 3);
INSERT INTO public.planet VALUES (11, 'Barnard d', 0, false, 'Terrestrial', 3);
INSERT INTO public.planet VALUES (12, 'Barnard e', 0, false, 'Terrestrial', 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Main Sequence, G-Type', true, 8, 1);
INSERT INTO public.star VALUES (2, 'Van Maanen’s Star', 'White Dwarf', NULL, NULL, 1);
INSERT INTO public.star VALUES (3, 'Barnard’s Star', 'M4 Red Dwarf', true, 4, 1);
INSERT INTO public.star VALUES (4, 'Vela Pulsar', 'Neutron Star', false, 0, 1);
INSERT INTO public.star VALUES (5, 'Betelgeuse', 'Red Super Giant', NULL, NULL, 1);
INSERT INTO public.star VALUES (6, 'Alpha Centauri A', 'Main Sequence, G2V Type', NULL, NULL, 1);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_facts_moon_facts_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_facts_moon_facts_id_seq', 3, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 30, true);


--
-- Name: planets_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planets_planet_id_seq', 12, true);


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
-- Name: moon_facts moon_facts_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_facts
    ADD CONSTRAINT moon_facts_name_key UNIQUE (name);


--
-- Name: moon_facts moon_facts_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_facts
    ADD CONSTRAINT moon_facts_pkey PRIMARY KEY (moon_facts_id);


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
-- Name: planet planets_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planets_name_key UNIQUE (name);


--
-- Name: planet planets_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planets_pkey PRIMARY KEY (planet_id);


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
-- Name: moon_facts moon_facts_moon_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_facts
    ADD CONSTRAINT moon_facts_moon_id_fkey FOREIGN KEY (moon_id) REFERENCES public.moon(moon_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planets_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planets_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

