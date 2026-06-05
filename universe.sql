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
-- Name: dummy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.dummy (
    dummy_id integer NOT NULL,
    name character varying(20) NOT NULL,
    id integer
);


ALTER TABLE public.dummy OWNER TO freecodecamp;

--
-- Name: dummy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.dummy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.dummy_id_seq OWNER TO freecodecamp;

--
-- Name: dummy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.dummy_id_seq OWNED BY public.dummy.dummy_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    stars integer,
    planets integer,
    moons integer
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
    planet_id integer NOT NULL,
    habitable boolean DEFAULT false,
    population numeric(15,1)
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
    star_id integer NOT NULL,
    description text,
    habitable boolean,
    civilization_size numeric(15,1),
    moons integer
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
    galaxy_id integer NOT NULL,
    main_planets integer,
    under_republic boolean DEFAULT false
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
-- Name: dummy dummy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.dummy ALTER COLUMN dummy_id SET DEFAULT nextval('public.dummy_id_seq'::regclass);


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
-- Data for Name: dummy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.dummy VALUES (1, 'X', NULL);
INSERT INTO public.dummy VALUES (2, 'Y', NULL);
INSERT INTO public.dummy VALUES (3, 'Z', NULL);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Inner Rim', NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (2, 'Mid Rim', NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (3, 'Outer Rim', NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (4, 'Core Worlds', NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (5, 'Corporate Sector', NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (6, 'Wild Space', NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (7, 'Unknown Region', NULL, NULL, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (2, 'Ghomrassen', 18, false, NULL);
INSERT INTO public.moon VALUES (3, 'Guermessa', 18, false, NULL);
INSERT INTO public.moon VALUES (4, 'Chenini', 18, false, NULL);
INSERT INTO public.moon VALUES (5, 'Centax 1', 1, false, NULL);
INSERT INTO public.moon VALUES (6, 'Centax 2', 1, false, NULL);
INSERT INTO public.moon VALUES (7, 'Centax 3', 1, false, NULL);
INSERT INTO public.moon VALUES (8, 'Hesperidium', 1, false, NULL);
INSERT INTO public.moon VALUES (9, 'Ohma Dun', 5, false, NULL);
INSERT INTO public.moon VALUES (10, 'Rori', 5, false, NULL);
INSERT INTO public.moon VALUES (11, 'Tasia', 5, false, NULL);
INSERT INTO public.moon VALUES (12, 'Hoth I, II, III', 24, false, NULL);
INSERT INTO public.moon VALUES (13, 'Forest Moon', 22, false, NULL);
INSERT INTO public.moon VALUES (14, 'Kef Bir', 22, false, NULL);
INSERT INTO public.moon VALUES (15, 'Yavin 4', 23, false, NULL);
INSERT INTO public.moon VALUES (16, 'Yavin 8', 23, false, NULL);
INSERT INTO public.moon VALUES (17, 'Yavin 13', 23, false, NULL);
INSERT INTO public.moon VALUES (18, 'Draconis', 13, false, NULL);
INSERT INTO public.moon VALUES (19, 'H shishi', 13, false, NULL);
INSERT INTO public.moon VALUES (20, 'Bahryn', 2, false, NULL);
INSERT INTO public.moon VALUES (21, 'Concordia', 14, false, NULL);
INSERT INTO public.moon VALUES (22, 'Gus Talon', 4, false, NULL);
INSERT INTO public.moon VALUES (23, 'Gus Treta', 4, false, NULL);
INSERT INTO public.moon VALUES (24, 'Kashyyyk Major & Minor', 11, false, NULL);
INSERT INTO public.moon VALUES (25, 'Bile', 7, false, NULL);
INSERT INTO public.moon VALUES (26, 'Wind', 7, false, NULL);
INSERT INTO public.moon VALUES (27, 'Eiska', 8, false, NULL);
INSERT INTO public.moon VALUES (28, 'Enak', 8, false, NULL);
INSERT INTO public.moon VALUES (29, 'Soomana', 8, false, NULL);
INSERT INTO public.moon VALUES (30, 'Yasooska', 8, false, NULL);
INSERT INTO public.moon VALUES (31, 'Chandra', 9, false, NULL);
INSERT INTO public.moon VALUES (32, 'Chandrakant', 9, false, NULL);
INSERT INTO public.moon VALUES (33, 'Sulon', 3, false, NULL);
INSERT INTO public.moon VALUES (34, 'Umnub', 3, false, NULL);
INSERT INTO public.moon VALUES (35, 'Korsa', 10, false, NULL);
INSERT INTO public.moon VALUES (36, 'Moon of Alderaan', 6, false, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Corusant', 19, 'A world-spanning metropolis (ecumenopolis) acting as the historical political heart of galactic governments.', true, 2000000000000.0, 4);
INSERT INTO public.planet VALUES (2, 'Geonosis', 10, 'A rocky desert planet ringed by asteroid debris, populated by insectoid Geonosians and heavy droid foundries.', true, 100000000000.0, 15);
INSERT INTO public.planet VALUES (3, 'Sullust', 14, 'A highly volcanic, mineral-rich world where the native Sullustans live inside hyper-advanced subterranean cities.', true, 18400000000.0, 2);
INSERT INTO public.planet VALUES (4, 'Corellia', 20, 'An industrial planet covered in immense shipyards, legendary for producing iconic starships and rogue pilots like Han Solo.', true, 15000000000.0, 2);
INSERT INTO public.planet VALUES (5, 'Naboo', 2, 'A lush, verdant planet known for its peaceful human culture and the underwater-dwelling Gungans.', true, 4500000000.0, 2);
INSERT INTO public.planet VALUES (6, 'Alderaan', 22, 'A brilliant blue-green terrestrial jewel celebrated for its pacifist culture, art, and tragic destruction by the Death Star.', true, 2000000000.0, 1);
INSERT INTO public.planet VALUES (7, 'Ryloth', 12, 'A harsh, rocky world with extreme desert climates and cavern networks; homeworld of the Twi-lek species.', true, 1500000000.0, 5);
INSERT INTO public.planet VALUES (8, 'Rodia', 13, 'A hot, humid world blanketed by dense tropical rainforests and swamps, homeworld of the Rodian bounty hunters.', true, 1300000000.0, 4);
INSERT INTO public.planet VALUES (9, 'Chandrilla', 21, 'A peaceful planet of rolling hills and calm seas, birthplace of Mon Mothma and initial capital of the New Republic.', true, 1200000000.0, 2);
INSERT INTO public.planet VALUES (10, 'Kamino', 24, 'A remote ocean planet subject to perpetual global storms, famous for its hyper-advanced cloning facilities.', true, 1000000000.0, 3);
INSERT INTO public.planet VALUES (11, 'Kashyyyk', 3, 'A dense, jungle-covered world blanketed by massive Wroshyr trees; homeworld of the Wookiees.', true, 56000000.0, 2);
INSERT INTO public.planet VALUES (12, 'Exegol', 25, 'A dark, arid desert world hidden behind a cosmic navigation barrier, acting as an ancient redoubt of the Sith.', true, 10000000.0, 0);
INSERT INTO public.planet VALUES (13, 'Bespin', 9, 'A massive gas giant notable for Cloud City, a floating metropolis dedicated to Tibanna gas mining.', false, 6000000.0, 2);
INSERT INTO public.planet VALUES (14, 'Mandalore', 11, 'A culturally rich planet with a fierce warrior history, left structurally devastated by centuries of internal warfare.', true, 4000000.0, 2);
INSERT INTO public.planet VALUES (15, 'Cantonica', 23, 'A dry, desert world artificially terraformed to host the luxurious casino city-resort of Canto Bight.', true, 3500000.0, 2);
INSERT INTO public.planet VALUES (16, 'Lothal', 18, 'An outer rim savanna planet with unique spire rock formations, heavily exploited by the Empire for manufacturing.', true, 1200000.0, 2);
INSERT INTO public.planet VALUES (17, 'Jakku', 1, 'A desolate, lawless desert planet filled with old military wreckage from the final battle of the Galactic Civil War.', true, 500000.0, 0);
INSERT INTO public.planet VALUES (18, 'Tatooine', 5, 'A harsh desert planet famed as the childhood home of both Anakin and Luke Skywalker.', true, 200000.0, 3);
INSERT INTO public.planet VALUES (19, 'Dantooine', 15, 'A serene, agrarian world dominated by vast grasslands and olive steppes, home to an early, abandoned Rebel base.', true, 150000.0, 2);
INSERT INTO public.planet VALUES (20, 'Takodana', 4, 'A peaceful lake-and-forest planet known as a historical neutral haven for travelers, smugglers, and Maz Kanata castle.', true, 50000.0, 3);
INSERT INTO public.planet VALUES (21, 'Mustafar', 16, 'A volatile, young world covered in active volcanoes and rivers of liquid lava, rich in heavy minerals.', false, 20000.0, 0);
INSERT INTO public.planet VALUES (22, 'Endor', 7, 'A giant silvery gas giant famous for its forest moon where the second Death Star shield generator was placed.', false, 0.0, 2);
INSERT INTO public.planet VALUES (23, 'Yavin', 8, 'A massive red gas giant orbited by several significant moons, most notably the ancient jungle world of Yavin 4.', false, 0.0, 3);
INSERT INTO public.planet VALUES (24, 'Hoth', 6, 'A desolate, remote ice planet that briefly served as the hiding spot for the Rebel Alliance Echo Base.', true, 0.0, 3);
INSERT INTO public.planet VALUES (25, 'Dagobah', 17, 'A remote, swamp-covered world thick with ancient forests and bayous, exceptionally rich in the Living Force.', true, 1.0, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Jakku Prime', 1, 1, false);
INSERT INTO public.star VALUES (4, 'Takodana Prime', 2, 1, false);
INSERT INTO public.star VALUES (6, 'Hoth Prime', 3, 1, false);
INSERT INTO public.star VALUES (7, 'Endor Prime', 3, 1, false);
INSERT INTO public.star VALUES (8, 'Yavin Prime', 3, 1, false);
INSERT INTO public.star VALUES (9, 'Bespin Prime', 3, 1, false);
INSERT INTO public.star VALUES (10, 'Ea', 3, 1, false);
INSERT INTO public.star VALUES (11, 'Mandalore', 3, 1, false);
INSERT INTO public.star VALUES (16, 'Priam', 3, 1, false);
INSERT INTO public.star VALUES (17, 'Darlo', 3, 1, false);
INSERT INTO public.star VALUES (23, 'Cantonica Prime', 5, 1, false);
INSERT INTO public.star VALUES (25, 'Exegol', 7, 1, false);
INSERT INTO public.star VALUES (5, 'Tatoo I & II Binary Sun', 3, 1, false);
INSERT INTO public.star VALUES (2, 'Naboo Prime', 2, 1, true);
INSERT INTO public.star VALUES (3, 'Kashyyyk Prime', 2, 1, true);
INSERT INTO public.star VALUES (12, 'Ryloth Prime', 3, 1, true);
INSERT INTO public.star VALUES (13, 'Tyrius', 3, 1, true);
INSERT INTO public.star VALUES (14, 'Sullust', 3, 1, true);
INSERT INTO public.star VALUES (15, 'Dina', 3, 1, true);
INSERT INTO public.star VALUES (18, 'Lothal Prime', 3, 1, true);
INSERT INTO public.star VALUES (19, 'Corusant Prime', 4, 1, true);
INSERT INTO public.star VALUES (20, 'Corell', 4, 1, true);
INSERT INTO public.star VALUES (21, 'Chandrila Prime', 4, 1, true);
INSERT INTO public.star VALUES (22, 'Alderaan Prime', 4, 1, true);
INSERT INTO public.star VALUES (24, 'Kamino Prime', 6, 1, true);


--
-- Name: dummy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.dummy_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 1, false);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 25, true);


--
-- Name: dummy dummy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.dummy
    ADD CONSTRAINT dummy_name_key UNIQUE (name);


--
-- Name: dummy dummy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.dummy
    ADD CONSTRAINT dummy_pkey PRIMARY KEY (dummy_id);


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

