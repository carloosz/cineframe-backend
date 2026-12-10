--
-- PostgreSQL database dump
--

\restrict GXKPIaA1llKm8a4QeiPxd8AlI61r1FhFaRgK0bxoJrCxlkRygBfaNjCXJEveNIE

-- Dumped from database version 18.7 (1a43115)
-- Dumped by pg_dump version 18.7 (Debian 18.7-1.pgdg13+5)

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

--
-- Data for Name: migrations; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.migrations (id, "timestamp", name) FROM stdin;
1	1790655091933	AdicionaColunas1790655091933
2	1790812774756	MudancaDeColunas1790812774756
3	1790813124859	MudancaDeColunas21790813124859
4	1791232710693	AdicionaColunaDeGeneros1791232710693
5	1791494084721	AdicionaUserMovieEntity1791494084721
6	1791925342530	AdicionaIndexTmdbId1791925342530
7	1792034983874	AdicionaEntidadeReviewLike1792034983874
8	1792615030335	AdicionaEntidadeFollow1792615030335
9	1793302834159	AdicionaColunaGoogleId1793302834159
10	1793316609830	AdicionaColunaRuntime1793316609830
11	1793824060228	CriaEntidadeNotification1793824060228
12	1794339474211	AdicionaColunaEmUser1794339474211
13	1794515279707	AdicionaColunaGenreIds1794515279707
\.


--
-- Name: migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.migrations_id_seq', 13, true);


--
-- PostgreSQL database dump complete
--

\unrestrict GXKPIaA1llKm8a4QeiPxd8AlI61r1FhFaRgK0bxoJrCxlkRygBfaNjCXJEveNIE

