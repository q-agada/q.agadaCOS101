--
-- PostgreSQL database dump
--

\restrict pZsQl2VRN04WgZB3G2utYRXnU9W5HCfKQSnaesKW99LANPhSb9VwbCrySWYH50l

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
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
-- Name: project; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.project (
    pno integer NOT NULL,
    pname character varying(20) NOT NULL,
    project_managerid integer NOT NULL,
    pduration character varying(20) NOT NULL
);


ALTER TABLE public.project OWNER TO postgres;

--
-- Data for Name: project; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.project (pno, pname, project_managerid, pduration) FROM stdin;
11	A	102	9 Months
22	B	97	14 Months
33	C	120	16 Months
44	D	120	25 Months
55	E	107	9 Months
\.


--
-- Name: project project_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project
    ADD CONSTRAINT project_pkey PRIMARY KEY (pno);


--
-- PostgreSQL database dump complete
--

\unrestrict pZsQl2VRN04WgZB3G2utYRXnU9W5HCfKQSnaesKW99LANPhSb9VwbCrySWYH50l

