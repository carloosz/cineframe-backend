--
-- PostgreSQL database dump
--

\restrict gE2MEi5SXO0BEN8zMe1hfzB9Vv8PoTXH1NBERD4AaJrs2oqCNmrWE1RxKPE3eWC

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
-- Name: citext; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS citext WITH SCHEMA public;


--
-- Name: EXTENSION citext; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION citext IS 'data type for case-insensitive character strings';


--
-- Name: uuid-ossp; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA public;


--
-- Name: EXTENSION "uuid-ossp"; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION "uuid-ossp" IS 'generate universally unique identifiers (UUIDs)';


--
-- Name: uploads_type_enum; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.uploads_type_enum AS ENUM (
    'avatar',
    'banner'
);


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: follow; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.follow (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    "createdAt" timestamp with time zone DEFAULT now() NOT NULL,
    "updatedAt" timestamp with time zone DEFAULT now() NOT NULL,
    "followerId" uuid NOT NULL,
    "followingId" uuid NOT NULL,
    CONSTRAINT "CHK_5879ff135a39c08c8dbe7bf602" CHECK (("followerId" <> "followingId"))
);


--
-- Name: migrations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    "timestamp" bigint NOT NULL,
    name character varying NOT NULL
);


--
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- Name: notification; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.notification (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    "createdAt" timestamp with time zone DEFAULT now() NOT NULL,
    "updatedAt" timestamp with time zone DEFAULT now() NOT NULL,
    "recipientId" uuid NOT NULL,
    "actorId" uuid NOT NULL,
    type character varying NOT NULL,
    "reviewId" uuid,
    "tmdbId" integer,
    "readAt" timestamp with time zone,
    "dedupeKey" character varying NOT NULL
);


--
-- Name: review_like; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.review_like (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    "createdAt" timestamp with time zone DEFAULT now() NOT NULL,
    "updatedAt" timestamp with time zone DEFAULT now() NOT NULL,
    "userMovieId" uuid NOT NULL,
    "userId" uuid NOT NULL
);


--
-- Name: roles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.roles (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    "createdAt" timestamp with time zone DEFAULT now() NOT NULL,
    "updatedAt" timestamp with time zone DEFAULT now() NOT NULL,
    name character varying NOT NULL
);


--
-- Name: uploads; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.uploads (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    filename character varying NOT NULL,
    mimetype character varying NOT NULL,
    type public.uploads_type_enum NOT NULL,
    active boolean DEFAULT false NOT NULL,
    "createdAt" timestamp without time zone DEFAULT now() NOT NULL,
    "userId" uuid
);


--
-- Name: user; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public."user" (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    "createdAt" timestamp with time zone DEFAULT now() NOT NULL,
    "updatedAt" timestamp with time zone DEFAULT now() NOT NULL,
    password text NOT NULL,
    salt text DEFAULT 'salt'::text NOT NULL,
    email public.citext NOT NULL,
    active boolean DEFAULT true NOT NULL,
    confirmed boolean DEFAULT false NOT NULL,
    "resetToken" uuid,
    "resetTokenExp" timestamp without time zone,
    name public.citext NOT NULL,
    nickname public.citext NOT NULL,
    bio text,
    location text,
    socialmedia text,
    "filmGenres" text,
    "googleId" character varying,
    "emailOnFollow" boolean DEFAULT true NOT NULL
);


--
-- Name: user_movie; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_movie (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    "createdAt" timestamp with time zone DEFAULT now() NOT NULL,
    "updatedAt" timestamp with time zone DEFAULT now() NOT NULL,
    "userId" uuid NOT NULL,
    "tmdbId" integer NOT NULL,
    "watchedAt" timestamp with time zone,
    favorite boolean DEFAULT false NOT NULL,
    "watchlistedAt" timestamp with time zone,
    rating smallint,
    review text,
    "ratedAt" timestamp with time zone,
    runtime smallint,
    "genreIds" integer[],
    CONSTRAINT "CHK_08529dbcd0f560bd8bce62d9c2" CHECK (((rating IS NULL) OR ((rating >= 1) AND (rating <= 5))))
);


--
-- Name: user_roles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_roles (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    "createdAt" timestamp with time zone DEFAULT now() NOT NULL,
    "updatedAt" timestamp with time zone DEFAULT now() NOT NULL,
    "userId" uuid NOT NULL,
    "roleId" uuid NOT NULL
);


--
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- Name: user_movie PK_2fe260b71a39352cfebb47ffa4a; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_movie
    ADD CONSTRAINT "PK_2fe260b71a39352cfebb47ffa4a" PRIMARY KEY (id);


--
-- Name: notification PK_705b6c7cdf9b2c2ff7ac7872cb7; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification
    ADD CONSTRAINT "PK_705b6c7cdf9b2c2ff7ac7872cb7" PRIMARY KEY (id);


--
-- Name: user_roles PK_8acd5cf26ebd158416f477de799; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_roles
    ADD CONSTRAINT "PK_8acd5cf26ebd158416f477de799" PRIMARY KEY (id);


--
-- Name: migrations PK_8c82d7f526340ab734260ea46be; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT "PK_8c82d7f526340ab734260ea46be" PRIMARY KEY (id);


--
-- Name: roles PK_c1433d71a4838793a49dcad46ab; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT "PK_c1433d71a4838793a49dcad46ab" PRIMARY KEY (id);


--
-- Name: user PK_cace4a159ff9f2512dd42373760; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."user"
    ADD CONSTRAINT "PK_cace4a159ff9f2512dd42373760" PRIMARY KEY (id);


--
-- Name: uploads PK_d1781d1eedd7459314f60f39bd3; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.uploads
    ADD CONSTRAINT "PK_d1781d1eedd7459314f60f39bd3" PRIMARY KEY (id);


--
-- Name: review_like PK_d40f62b4eca95d56b89c525a0d8; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.review_like
    ADD CONSTRAINT "PK_d40f62b4eca95d56b89c525a0d8" PRIMARY KEY (id);


--
-- Name: follow PK_fda88bc28a84d2d6d06e19df6e5; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.follow
    ADD CONSTRAINT "PK_fda88bc28a84d2d6d06e19df6e5" PRIMARY KEY (id);


--
-- Name: notification UQ_0e0a4efa44850566408fa4a1fa0; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification
    ADD CONSTRAINT "UQ_0e0a4efa44850566408fa4a1fa0" UNIQUE ("dedupeKey");


--
-- Name: follow UQ_2952595a5bec0052c5da0751cca; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.follow
    ADD CONSTRAINT "UQ_2952595a5bec0052c5da0751cca" UNIQUE ("followerId", "followingId");


--
-- Name: user UQ_470355432cc67b2c470c30bef7c; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."user"
    ADD CONSTRAINT "UQ_470355432cc67b2c470c30bef7c" UNIQUE ("googleId");


--
-- Name: review_like UQ_4c5d7d4aedf53c89781b43e5113; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.review_like
    ADD CONSTRAINT "UQ_4c5d7d4aedf53c89781b43e5113" UNIQUE ("userMovieId", "userId");


--
-- Name: roles UQ_648e3f5447f725579d7d4ffdfb7; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT "UQ_648e3f5447f725579d7d4ffdfb7" UNIQUE (name);


--
-- Name: user_movie UQ_8d77b472ae64861a93594051ce3; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_movie
    ADD CONSTRAINT "UQ_8d77b472ae64861a93594051ce3" UNIQUE ("userId", "tmdbId");


--
-- Name: user UQ_d6e8ecf5a7a4793568b2f6e0c9a; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public."user"
    ADD CONSTRAINT "UQ_d6e8ecf5a7a4793568b2f6e0c9a" UNIQUE (nickname, email);


--
-- Name: IDX_815ea7c68ec26aef801b60a48f; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "IDX_815ea7c68ec26aef801b60a48f" ON public.user_movie USING btree ("tmdbId");


--
-- Name: IDX_9561d5f9d231181193bc146334; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "IDX_9561d5f9d231181193bc146334" ON public.notification USING btree ("recipientId", "createdAt");


--
-- Name: IDX_e9f68503556c5d72a161ce3851; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX "IDX_e9f68503556c5d72a161ce3851" ON public.follow USING btree ("followingId");


--
-- Name: user_movie FK_13836cd6ae56580075e1bd33967; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_movie
    ADD CONSTRAINT "FK_13836cd6ae56580075e1bd33967" FOREIGN KEY ("userId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: review_like FK_1408d8754ded63370b73172b1b5; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.review_like
    ADD CONSTRAINT "FK_1408d8754ded63370b73172b1b5" FOREIGN KEY ("userMovieId") REFERENCES public.user_movie(id) ON DELETE CASCADE;


--
-- Name: user_roles FK_472b25323af01488f1f66a06b67; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_roles
    ADD CONSTRAINT "FK_472b25323af01488f1f66a06b67" FOREIGN KEY ("userId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: follow FK_550dce89df9570f251b6af2665a; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.follow
    ADD CONSTRAINT "FK_550dce89df9570f251b6af2665a" FOREIGN KEY ("followerId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: uploads FK_632458210d8f0159857b0f05707; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.uploads
    ADD CONSTRAINT "FK_632458210d8f0159857b0f05707" FOREIGN KEY ("userId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: user_roles FK_86033897c009fcca8b6505d6be2; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_roles
    ADD CONSTRAINT "FK_86033897c009fcca8b6505d6be2" FOREIGN KEY ("roleId") REFERENCES public.roles(id);


--
-- Name: notification FK_ab7cbe7a013ecac5da0a8f88884; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification
    ADD CONSTRAINT "FK_ab7cbe7a013ecac5da0a8f88884" FOREIGN KEY ("recipientId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: notification FK_c5133a026bd1b3d9feccac1a234; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification
    ADD CONSTRAINT "FK_c5133a026bd1b3d9feccac1a234" FOREIGN KEY ("actorId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: notification FK_d523fa0de7f08e019c81187a586; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification
    ADD CONSTRAINT "FK_d523fa0de7f08e019c81187a586" FOREIGN KEY ("reviewId") REFERENCES public.user_movie(id) ON DELETE CASCADE;


--
-- Name: follow FK_e9f68503556c5d72a161ce38513; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.follow
    ADD CONSTRAINT "FK_e9f68503556c5d72a161ce38513" FOREIGN KEY ("followingId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- Name: review_like FK_f586f7a08d5ea44e409e61e8de5; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.review_like
    ADD CONSTRAINT "FK_f586f7a08d5ea44e409e61e8de5" FOREIGN KEY ("userId") REFERENCES public."user"(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict gE2MEi5SXO0BEN8zMe1hfzB9Vv8PoTXH1NBERD4AaJrs2oqCNmrWE1RxKPE3eWC

