--
-- PostgreSQL database dump
--

\restrict csVKMDTziWqDeABF8V2LeBM84wLK6wC2LytMeDHOG9HuVuceOMGMaYgZwzFUe4T

-- Dumped from database version 16.10 (Debian 16.10-1.pgdg13+1)
-- Dumped by pg_dump version 16.10

-- Started on 2026-11-05 07:56:04 UTC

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

--
-- TOC entry 9 (class 2615 OID 115496)
-- Name: analytics_kasturagi; Type: SCHEMA; Schema: -; Owner: superset
--

CREATE SCHEMA analytics_kasturagi;


ALTER SCHEMA analytics_kasturagi OWNER TO superset;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 251 (class 1259 OID 115497)
-- Name: browser_analytics; Type: TABLE; Schema: analytics_kasturagi; Owner: superset
--

CREATE TABLE analytics_kasturagi.browser_analytics (
    id bigint NOT NULL,
    date date NOT NULL,
    browser character varying(100),
    new_users integer DEFAULT 0,
    returning_users integer DEFAULT 0,
    views integer DEFAULT 0,
    filter_date character varying(7)
);


ALTER TABLE analytics_kasturagi.browser_analytics OWNER TO superset;

--
-- TOC entry 252 (class 1259 OID 115503)
-- Name: browser_analytics_id_seq; Type: SEQUENCE; Schema: analytics_kasturagi; Owner: superset
--

CREATE SEQUENCE analytics_kasturagi.browser_analytics_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE analytics_kasturagi.browser_analytics_id_seq OWNER TO superset;

--
-- TOC entry 3611 (class 0 OID 0)
-- Dependencies: 252
-- Name: browser_analytics_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics_kasturagi; Owner: superset
--

ALTER SEQUENCE analytics_kasturagi.browser_analytics_id_seq OWNED BY analytics_kasturagi.browser_analytics.id;


--
-- TOC entry 253 (class 1259 OID 115504)
-- Name: device_user_analytics; Type: TABLE; Schema: analytics_kasturagi; Owner: superset
--

CREATE TABLE analytics_kasturagi.device_user_analytics (
    id integer NOT NULL,
    date date NOT NULL,
    device_category character varying(20) NOT NULL,
    new_users integer DEFAULT 0 NOT NULL,
    returning_users integer DEFAULT 0 NOT NULL,
    views integer DEFAULT 0 NOT NULL,
    filter_date character varying(7) NOT NULL
);


ALTER TABLE analytics_kasturagi.device_user_analytics OWNER TO superset;

--
-- TOC entry 254 (class 1259 OID 115510)
-- Name: device_user_analytics_id_seq; Type: SEQUENCE; Schema: analytics_kasturagi; Owner: superset
--

CREATE SEQUENCE analytics_kasturagi.device_user_analytics_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE analytics_kasturagi.device_user_analytics_id_seq OWNER TO superset;

--
-- TOC entry 3612 (class 0 OID 0)
-- Dependencies: 254
-- Name: device_user_analytics_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics_kasturagi; Owner: superset
--

ALTER SEQUENCE analytics_kasturagi.device_user_analytics_id_seq OWNED BY analytics_kasturagi.device_user_analytics.id;


--
-- TOC entry 267 (class 1259 OID 115646)
-- Name: legacy_analytics_events; Type: TABLE; Schema: analytics_kasturagi; Owner: superset
--

CREATE TABLE analytics_kasturagi.legacy_analytics_events (
    id integer NOT NULL,
    activity_date character varying(20),
    recorded_timestamp bigint,
    action_name character varying(100),
    client_uid character varying(100),
    device_type character varying(50),
    operating_system character varying(50),
    browser_name character varying(50),
    country_name character varying(50),
    city_name character varying(50),
    source_url text,
    webpage_title text,
    session_identifier bigint,
    is_engaged character varying(10),
    ui_element_label character varying(100),
    trigger_type character varying(100),
    synced_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE analytics_kasturagi.legacy_analytics_events OWNER TO superset;

--
-- TOC entry 266 (class 1259 OID 115645)
-- Name: legacy_analytics_events_id_seq; Type: SEQUENCE; Schema: analytics_kasturagi; Owner: superset
--

CREATE SEQUENCE analytics_kasturagi.legacy_analytics_events_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE analytics_kasturagi.legacy_analytics_events_id_seq OWNER TO superset;

--
-- TOC entry 3613 (class 0 OID 0)
-- Dependencies: 266
-- Name: legacy_analytics_events_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics_kasturagi; Owner: superset
--

ALTER SEQUENCE analytics_kasturagi.legacy_analytics_events_id_seq OWNED BY analytics_kasturagi.legacy_analytics_events.id;


--
-- TOC entry 255 (class 1259 OID 115511)
-- Name: location_os_analytics; Type: TABLE; Schema: analytics_kasturagi; Owner: superset
--

CREATE TABLE analytics_kasturagi.location_os_analytics (
    id bigint NOT NULL,
    analytics_date date NOT NULL,
    town_city character varying(150),
    country character varying(100),
    region character varying(150),
    operating_system character varying(100),
    new_users integer DEFAULT 0 NOT NULL,
    returning_users integer DEFAULT 0 NOT NULL,
    views integer,
    filter_date character varying(7) NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE analytics_kasturagi.location_os_analytics OWNER TO superset;

--
-- TOC entry 256 (class 1259 OID 115519)
-- Name: location_os_analytics_id_seq; Type: SEQUENCE; Schema: analytics_kasturagi; Owner: superset
--

CREATE SEQUENCE analytics_kasturagi.location_os_analytics_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE analytics_kasturagi.location_os_analytics_id_seq OWNER TO superset;

--
-- TOC entry 3614 (class 0 OID 0)
-- Dependencies: 256
-- Name: location_os_analytics_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics_kasturagi; Owner: superset
--

ALTER SEQUENCE analytics_kasturagi.location_os_analytics_id_seq OWNED BY analytics_kasturagi.location_os_analytics.id;


--
-- TOC entry 257 (class 1259 OID 115520)
-- Name: monument_check_in; Type: TABLE; Schema: analytics_kasturagi; Owner: superset
--

CREATE TABLE analytics_kasturagi.monument_check_in (
    id bigint NOT NULL,
    monument text,
    date date,
    count integer,
    filter_date text
);


ALTER TABLE analytics_kasturagi.monument_check_in OWNER TO superset;

--
-- TOC entry 258 (class 1259 OID 115525)
-- Name: monument_history; Type: TABLE; Schema: analytics_kasturagi; Owner: superset
--

CREATE TABLE analytics_kasturagi.monument_history (
    id bigint NOT NULL,
    monument text,
    date date,
    count integer,
    filter_date text
);


ALTER TABLE analytics_kasturagi.monument_history OWNER TO superset;

--
-- TOC entry 259 (class 1259 OID 115530)
-- Name: monument_history_id             _seq; Type: SEQUENCE; Schema: analytics_kasturagi; Owner: superset
--

CREATE SEQUENCE analytics_kasturagi."monument_history_id             _seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE analytics_kasturagi."monument_history_id             _seq" OWNER TO superset;

--
-- TOC entry 3615 (class 0 OID 0)
-- Dependencies: 259
-- Name: monument_history_id             _seq; Type: SEQUENCE OWNED BY; Schema: analytics_kasturagi; Owner: superset
--

ALTER SEQUENCE analytics_kasturagi."monument_history_id             _seq" OWNED BY analytics_kasturagi.monument_history.id;


--
-- TOC entry 260 (class 1259 OID 115531)
-- Name: os_counts; Type: TABLE; Schema: analytics_kasturagi; Owner: superset
--

CREATE TABLE analytics_kasturagi.os_counts (
    id integer NOT NULL,
    date_en date NOT NULL,
    date character varying(16) NOT NULL,
    os text,
    count integer NOT NULL,
    filter_date text,
    CONSTRAINT os_counts_os_check CHECK ((os = ANY (ARRAY['Android'::text, 'iPhone'::text])))
);


ALTER TABLE analytics_kasturagi.os_counts OWNER TO superset;

--
-- TOC entry 261 (class 1259 OID 115537)
-- Name: os_counts_id_seq; Type: SEQUENCE; Schema: analytics_kasturagi; Owner: superset
--

CREATE SEQUENCE analytics_kasturagi.os_counts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE analytics_kasturagi.os_counts_id_seq OWNER TO superset;

--
-- TOC entry 3616 (class 0 OID 0)
-- Dependencies: 261
-- Name: os_counts_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics_kasturagi; Owner: superset
--

ALTER SEQUENCE analytics_kasturagi.os_counts_id_seq OWNED BY analytics_kasturagi.os_counts.id;


--
-- TOC entry 262 (class 1259 OID 115538)
-- Name: 最新ログイン情報; Type: TABLE; Schema: analytics_kasturagi; Owner: superset
--

CREATE TABLE analytics_kasturagi."最新ログイン情報" (
    id bigint NOT NULL,
    "ログインユーザ名" text,
    "性別" text,
    "登録時に指定する国" text,
    "年齢層" text,
    "eメール" text,
    os text,
    "ログイン日" timestamp without time zone,
    filter_date text
);


ALTER TABLE analytics_kasturagi."最新ログイン情報" OWNER TO superset;

--
-- TOC entry 263 (class 1259 OID 115543)
-- Name: 最新ログイン情報_id_seq; Type: SEQUENCE; Schema: analytics_kasturagi; Owner: superset
--

CREATE SEQUENCE analytics_kasturagi."最新ログイン情報_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE analytics_kasturagi."最新ログイン情報_id_seq" OWNER TO superset;

--
-- TOC entry 3617 (class 0 OID 0)
-- Dependencies: 263
-- Name: 最新ログイン情報_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics_kasturagi; Owner: superset
--

ALTER SEQUENCE analytics_kasturagi."最新ログイン情報_id_seq" OWNED BY analytics_kasturagi."最新ログイン情報".id;


--
-- TOC entry 264 (class 1259 OID 115544)
-- Name: 登録ユーザ情報; Type: TABLE; Schema: analytics_kasturagi; Owner: superset
--

CREATE TABLE analytics_kasturagi."登録ユーザ情報" (
    id bigint NOT NULL,
    "登録ユーザ名" text,
    "性別" text,
    "登録時に指定する国" text,
    "年齢層" text,
    "eメール" text,
    os text,
    "登録日" timestamp without time zone,
    filter_date text
);


ALTER TABLE analytics_kasturagi."登録ユーザ情報" OWNER TO superset;

--
-- TOC entry 265 (class 1259 OID 115549)
-- Name: 登録ユーザ情報_id_seq; Type: SEQUENCE; Schema: analytics_kasturagi; Owner: superset
--

CREATE SEQUENCE analytics_kasturagi."登録ユーザ情報_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE analytics_kasturagi."登録ユーザ情報_id_seq" OWNER TO superset;

--
-- TOC entry 3618 (class 0 OID 0)
-- Dependencies: 265
-- Name: 登録ユーザ情報_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics_kasturagi; Owner: superset
--

ALTER SEQUENCE analytics_kasturagi."登録ユーザ情報_id_seq" OWNED BY analytics_kasturagi."登録ユーザ情報".id;


--
-- TOC entry 3386 (class 2604 OID 115550)
-- Name: browser_analytics id; Type: DEFAULT; Schema: analytics_kasturagi; Owner: superset
--

ALTER TABLE ONLY analytics_kasturagi.browser_analytics ALTER COLUMN id SET DEFAULT nextval('analytics_kasturagi.browser_analytics_id_seq'::regclass);


--
-- TOC entry 3390 (class 2604 OID 115551)
-- Name: device_user_analytics id; Type: DEFAULT; Schema: analytics_kasturagi; Owner: superset
--

ALTER TABLE ONLY analytics_kasturagi.device_user_analytics ALTER COLUMN id SET DEFAULT nextval('analytics_kasturagi.device_user_analytics_id_seq'::regclass);


--
-- TOC entry 3402 (class 2604 OID 115649)
-- Name: legacy_analytics_events id; Type: DEFAULT; Schema: analytics_kasturagi; Owner: superset
--

ALTER TABLE ONLY analytics_kasturagi.legacy_analytics_events ALTER COLUMN id SET DEFAULT nextval('analytics_kasturagi.legacy_analytics_events_id_seq'::regclass);


--
-- TOC entry 3394 (class 2604 OID 115552)
-- Name: location_os_analytics id; Type: DEFAULT; Schema: analytics_kasturagi; Owner: superset
--

ALTER TABLE ONLY analytics_kasturagi.location_os_analytics ALTER COLUMN id SET DEFAULT nextval('analytics_kasturagi.location_os_analytics_id_seq'::regclass);


--
-- TOC entry 3398 (class 2604 OID 115553)
-- Name: monument_history id; Type: DEFAULT; Schema: analytics_kasturagi; Owner: superset
--

ALTER TABLE ONLY analytics_kasturagi.monument_history ALTER COLUMN id SET DEFAULT nextval('analytics_kasturagi."monument_history_id             _seq"'::regclass);


--
-- TOC entry 3399 (class 2604 OID 115554)
-- Name: os_counts id; Type: DEFAULT; Schema: analytics_kasturagi; Owner: superset
--

ALTER TABLE ONLY analytics_kasturagi.os_counts ALTER COLUMN id SET DEFAULT nextval('analytics_kasturagi.os_counts_id_seq'::regclass);


--
-- TOC entry 3400 (class 2604 OID 115555)
-- Name: 最新ログイン情報 id; Type: DEFAULT; Schema: analytics_kasturagi; Owner: superset
--

ALTER TABLE ONLY analytics_kasturagi."最新ログイン情報" ALTER COLUMN id SET DEFAULT nextval('analytics_kasturagi."最新ログイン情報_id_seq"'::regclass);


--
-- TOC entry 3401 (class 2604 OID 115556)
-- Name: 登録ユーザ情報 id; Type: DEFAULT; Schema: analytics_kasturagi; Owner: superset
--

ALTER TABLE ONLY analytics_kasturagi."登録ユーザ情報" ALTER COLUMN id SET DEFAULT nextval('analytics_kasturagi."登録ユーザ情報_id_seq"'::regclass);


--
-- TOC entry 3589 (class 0 OID 115497)
-- Dependencies: 251
-- Data for Name: browser_analytics; Type: TABLE DATA; Schema: analytics_kasturagi; Owner: superset
--



--
-- TOC entry 3591 (class 0 OID 115504)
-- Dependencies: 253
-- Data for Name: device_user_analytics; Type: TABLE DATA; Schema: analytics_kasturagi; Owner: superset
--



--
-- TOC entry 3605 (class 0 OID 115646)
-- Dependencies: 267
-- Data for Name: legacy_analytics_events; Type: TABLE DATA; Schema: analytics_kasturagi; Owner: superset
--

INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (141, '20261028', 1793176018635878, 'first_visit', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793176018, '0', '', '', '2026-10-30 10:05:32.687599');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (142, '20261028', 1793176018635878, 'session_start', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793176018, '0', '', '', '2026-10-30 10:05:32.752413');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (143, '20261028', 1793176018635878, 'page_view', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793176018, '0', '', '', '2026-10-30 10:05:32.776826');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (144, '20261028', 1793176039714264, 'page_view', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793176018, '1', '', '', '2026-10-30 10:05:32.789921');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (145, '20261028', 1793176043693203, 'scroll', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793176018, '1', '', '', '2026-10-30 10:05:32.806873');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (146, '20261028', 1793176043705919, 'user_engagement', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793176018, '1', '', '', '2026-10-30 10:05:32.824114');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (147, '20261028', 1793176043736477, 'page_view', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793176018, '1', '', '', '2026-10-30 10:05:32.841569');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (148, '20261028', 1793176048899914, 'scroll', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793176018, '1', '', '', '2026-10-30 10:05:32.857317');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (149, '20261028', 1793181062190865, 'session_start', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '0', '', '', '2026-10-30 10:05:32.873674');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (150, '20261028', 1793181062190865, 'page_view', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '0', '', '', '2026-10-30 10:05:32.903289');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (151, '20261028', 1793181083127897, 'page_view', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '1', '', '', '2026-10-30 10:05:32.915236');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (152, '20261028', 1793181088994199, 'scroll', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '1', '', '', '2026-10-30 10:05:32.941941');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (153, '20261028', 1793181090098008, 'page_view', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '1', '', '', '2026-10-30 10:05:32.956173');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (154, '20261028', 1793181095948936, 'scroll', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '1', '', '', '2026-10-30 10:05:32.97259');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (155, '20261028', 1793181097816306, 'page_view', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '1', '', '', '2026-10-30 10:05:32.9818');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (156, '20261028', 1793181102951145, 'scroll', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '1', '', '', '2026-10-30 10:05:32.989539');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (157, '20261028', 1793181107495474, 'page_view', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '1', '', '', '2026-10-30 10:05:33.032683');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (158, '20261028', 1793181112947434, 'scroll', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '1', '', '', '2026-10-30 10:05:33.05');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (159, '20261028', 1793181122287337, 'page_view', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '1', '', '', '2026-10-30 10:05:33.065566');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (160, '20261028', 1793181127991998, 'scroll', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '1', '', '', '2026-10-30 10:05:33.094691');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (161, '20261028', 1793181190461278, 'page_view', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '1', '', '', '2026-10-30 10:05:33.109621');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (162, '20261028', 1793181195954661, 'scroll', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '1', '', '', '2026-10-30 10:05:33.133589');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (163, '20261028', 1793181200935684, 'page_view', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '1', '', '', '2026-10-30 10:05:33.157623');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (164, '20261028', 1793181201111708, 'scroll', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '1', '', '', '2026-10-30 10:05:33.174034');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (165, '20261028', 1793181201211023, 'page_view', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '1', '', '', '2026-10-30 10:05:33.208591');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (166, '20261028', 1793181201903739, 'scroll', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '1', '', '', '2026-10-30 10:05:33.24459');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (167, '20261028', 1793181201916891, 'page_view', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '1', '', '', '2026-10-30 10:05:33.263171');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (168, '20261028', 1793181202382113, 'scroll', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '1', '', '', '2026-10-30 10:05:33.280666');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (169, '20261028', 1793181202398965, 'page_view', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '1', '', '', '2026-10-30 10:05:33.295615');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (170, '20261028', 1793181207956731, 'scroll', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '1', '', '', '2026-10-30 10:05:33.323763');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (171, '20261028', 1793181625449709, 'page_view', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '1', '', '', '2026-10-30 10:05:33.352299');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (172, '20261028', 1793181629996045, 'scroll', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '1', '', '', '2026-10-30 10:05:33.384761');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (173, '20261028', 1793181661294470, 'page_view', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '1', '', '', '2026-10-30 10:05:33.40361');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (174, '20261028', 1793181666999218, 'scroll', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793181061, '1', '', '', '2026-10-30 10:05:33.427248');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (175, '20261028', 1793184039813649, 'session_start', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793184039, '0', '', '', '2026-10-30 10:05:33.450299');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (176, '20261028', 1793184039813649, 'user_engagement', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793184039, '0', '', '', '2026-10-30 10:05:33.491608');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (177, '20261028', 1793184045967549, 'page_view', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793184039, '1', '', '', '2026-10-30 10:05:33.524712');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (178, '20261028', 1793185010542762, 'scroll', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793184039, '1', '', '', '2026-10-30 10:05:33.557498');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (179, '20261028', 1793185015410934, 'button_click', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793184039, '1', 'Sign Up', 'signup_click', '2026-10-30 10:05:33.580629');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (180, '20261028', 1793206747623225, 'session_start', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793206747, '0', 'Sign Up', 'signup_click', '2026-10-30 10:05:33.601663');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (181, '20261028', 1793206747623225, 'button_click', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793206747, '0', 'Sign Up', 'signup_click', '2026-10-30 10:05:33.621617');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (182, '20261028', 1793206754207307, 'poc_action', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793206747, '0', '', '', '2026-10-30 10:05:33.640444');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (183, '20261028', 1793209060498804, 'session_start', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793209059, '0', '', '', '2026-10-30 10:05:33.662636');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (184, '20261028', 1793209060498804, 'user_engagement', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793209059, '0', '', '', '2026-10-30 10:05:33.674623');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (185, '20261028', 1793179363774292, 'first_visit', '2095663689.1793179364', 'desktop', 'Windows', 'Edge', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793179363, '0', '', '', '2026-10-30 10:05:33.690599');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (186, '20261028', 1793179363774292, 'session_start', '2095663689.1793179364', 'desktop', 'Windows', 'Edge', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793179363, '0', '', '', '2026-10-30 10:05:33.700347');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (187, '20261028', 1793179363774292, 'page_view', '2095663689.1793179364', 'desktop', 'Windows', 'Edge', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793179363, '0', '', '', '2026-10-30 10:05:33.717677');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (188, '20261028', 1793179367614824, 'button_click', '2095663689.1793179364', 'desktop', 'Windows', 'Edge', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793179363, '0', 'Sign Up', 'signup_click', '2026-10-30 10:05:33.734104');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (190, '20261028', 1793179367614824, 'poc_action', '2095663689.1793179364', 'desktop', 'Windows', 'Edge', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793179363, '0', '', '', '2026-10-30 10:05:33.760997');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (193, '20261028', 1793179368077913, 'scroll', '2095663689.1793179364', 'desktop', 'Windows', 'Edge', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793179363, '0', '', '', '2026-10-30 10:05:33.788766');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (194, '20261028', 1793179373961858, 'poc_action', '2095663689.1793179364', 'desktop', 'Windows', 'Edge', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793179363, '0', '', '', '2026-10-30 10:05:33.801681');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (198, '20261028', 1793179385159121, 'user_engagement', '2095663689.1793179364', 'desktop', 'Windows', 'Edge', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793179363, '0', '', '', '2026-10-30 10:05:33.832289');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (199, '20261028', 1793179395081733, 'first_visit', '914577297.1793179395', 'desktop', 'Windows', 'Edge', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793179395, '0', '', '', '2026-10-30 10:05:33.849865');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (200, '20261028', 1793179395081733, 'session_start', '914577297.1793179395', 'desktop', 'Windows', 'Edge', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793179395, '0', '', '', '2026-10-30 10:05:33.868946');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (201, '20261028', 1793179395081733, 'page_view', '914577297.1793179395', 'desktop', 'Windows', 'Edge', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793179395, '0', '', '', '2026-10-30 10:05:33.88269');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (202, '20261028', 1793179399001768, 'button_click', '914577297.1793179395', 'desktop', 'Windows', 'Edge', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793179395, '0', 'Sign Up', 'signup_click', '2026-10-30 10:05:33.901055');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (205, '20261028', 1793179399001768, 'poc_action', '914577297.1793179395', 'desktop', 'Windows', 'Edge', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793179395, '0', '', '', '2026-10-30 10:05:33.929659');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (208, '20261028', 1793179399564886, 'scroll', '914577297.1793179395', 'desktop', 'Windows', 'Edge', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793179395, '0', '', '', '2026-10-30 10:05:33.959693');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (209, '20261028', 1793179401465223, 'poc_action', '914577297.1793179395', 'desktop', 'Windows', 'Edge', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793179395, '0', '', '', '2026-10-30 10:05:33.976258');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (210, '20261028', 1793179401465223, 'user_engagement', '914577297.1793179395', 'desktop', 'Windows', 'Edge', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793179395, '0', '', '', '2026-10-30 10:05:33.996084');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (211, '20261029', 1793251267968728, 'session_start', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793251267, '0', '', '', '2026-10-30 10:05:34.011122');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (212, '20261029', 1793251267968728, 'page_view', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793251267, '0', '', '', '2026-10-30 10:05:34.024986');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (213, '20261029', 1793251329369516, 'scroll', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793251267, '1', '', '', '2026-10-30 10:05:34.041526');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (214, '20261029', 1793251335325130, 'button_click', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793251267, '1', 'Sign Up', 'signup_click', '2026-10-30 10:05:34.056585');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (215, '20261029', 1793251335325130, 'poc_action', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793251267, '1', '', '', '2026-10-30 10:05:34.080103');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (218, '20261029', 1793256088842551, 'session_start', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793256088, '0', '', '', '2026-10-30 10:05:34.104928');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (219, '20261029', 1793256088842551, 'poc_action', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793256088, '0', '', '', '2026-10-30 10:05:34.117082');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (220, '20261029', 1793256094383829, 'poc_action', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793256088, '0', '', '', '2026-10-30 10:05:34.138597');
INSERT INTO analytics_kasturagi.legacy_analytics_events VALUES (221, '20261029', 1793256094383829, 'button_click', '629217676.1793175074', 'desktop', 'Windows', 'Chrome', 'India', 'Bengaluru', 'http://127.0.0.1/frontend/index.html', 'GA4 + BigQuery POC Test Site', 1793256088, '0', 'Sign Up', 'signup_click', '2026-10-30 10:05:34.216261');


--
-- TOC entry 3593 (class 0 OID 115511)
-- Dependencies: 255
-- Data for Name: location_os_analytics; Type: TABLE DATA; Schema: analytics_kasturagi; Owner: superset
--



--
-- TOC entry 3595 (class 0 OID 115520)
-- Dependencies: 257
-- Data for Name: monument_check_in; Type: TABLE DATA; Schema: analytics_kasturagi; Owner: superset
--



--
-- TOC entry 3596 (class 0 OID 115525)
-- Dependencies: 258
-- Data for Name: monument_history; Type: TABLE DATA; Schema: analytics_kasturagi; Owner: superset
--



--
-- TOC entry 3598 (class 0 OID 115531)
-- Dependencies: 260
-- Data for Name: os_counts; Type: TABLE DATA; Schema: analytics_kasturagi; Owner: superset
--



--
-- TOC entry 3600 (class 0 OID 115538)
-- Dependencies: 262
-- Data for Name: 最新ログイン情報; Type: TABLE DATA; Schema: analytics_kasturagi; Owner: superset
--

INSERT INTO analytics_kasturagi."最新ログイン情報" VALUES (55, '浜端　佑記', '男性', 'JP', '30-40', 'hamabata_y0001@pref.wakayama.lg.jp', NULL, '2026-10-22 12:02:00', '2026/10');
INSERT INTO analytics_kasturagi."最新ログイン情報" VALUES (56, 'Hibi', '男性', 'Japan', '20-30', 'hibi00373@gmail.com', NULL, '2026-10-13 10:55:00', '2026/10');
INSERT INTO analytics_kasturagi."最新ログイン情報" VALUES (57, '白石清', '男性', 'JP', '60-70', 'shiraishi@ndr.co.jp', NULL, '2026-10-13 10:28:00', '2026/10');
INSERT INTO analytics_kasturagi."最新ログイン情報" VALUES (58, '永原隆嗣', '男性', 'JP', NULL, 'nagahara@ndr.co.jp', NULL, '2026-10-13 09:55:00', '2026/10');


--
-- TOC entry 3602 (class 0 OID 115544)
-- Dependencies: 264
-- Data for Name: 登録ユーザ情報; Type: TABLE DATA; Schema: analytics_kasturagi; Owner: superset
--

INSERT INTO analytics_kasturagi."登録ユーザ情報" VALUES (52, 'Hibi', '男性', 'JP', '20-30', 'hibi00373@gmail.com', 'iOS', '2026-10-07 10:23:00', '2026/10');
INSERT INTO analytics_kasturagi."登録ユーザ情報" VALUES (53, '浜端　佑記', '男性', 'JP', '30-40', 'hamabata_y0001@pref.wakayama.lg.jp', NULL, '2026-10-22 11:56:00', '2026/10');


--
-- TOC entry 3619 (class 0 OID 0)
-- Dependencies: 252
-- Name: browser_analytics_id_seq; Type: SEQUENCE SET; Schema: analytics_kasturagi; Owner: superset
--

SELECT pg_catalog.setval('analytics_kasturagi.browser_analytics_id_seq', 50, true);


--
-- TOC entry 3620 (class 0 OID 0)
-- Dependencies: 254
-- Name: device_user_analytics_id_seq; Type: SEQUENCE SET; Schema: analytics_kasturagi; Owner: superset
--

SELECT pg_catalog.setval('analytics_kasturagi.device_user_analytics_id_seq', 50, true);


--
-- TOC entry 3621 (class 0 OID 0)
-- Dependencies: 266
-- Name: legacy_analytics_events_id_seq; Type: SEQUENCE SET; Schema: analytics_kasturagi; Owner: superset
--

SELECT pg_catalog.setval('analytics_kasturagi.legacy_analytics_events_id_seq', 222, true);


--
-- TOC entry 3622 (class 0 OID 0)
-- Dependencies: 256
-- Name: location_os_analytics_id_seq; Type: SEQUENCE SET; Schema: analytics_kasturagi; Owner: superset
--

SELECT pg_catalog.setval('analytics_kasturagi.location_os_analytics_id_seq', 51, true);


--
-- TOC entry 3623 (class 0 OID 0)
-- Dependencies: 259
-- Name: monument_history_id             _seq; Type: SEQUENCE SET; Schema: analytics_kasturagi; Owner: superset
--

SELECT pg_catalog.setval('analytics_kasturagi."monument_history_id             _seq"', 50, true);


--
-- TOC entry 3624 (class 0 OID 0)
-- Dependencies: 261
-- Name: os_counts_id_seq; Type: SEQUENCE SET; Schema: analytics_kasturagi; Owner: superset
--

SELECT pg_catalog.setval('analytics_kasturagi.os_counts_id_seq', 50, true);


--
-- TOC entry 3625 (class 0 OID 0)
-- Dependencies: 263
-- Name: 最新ログイン情報_id_seq; Type: SEQUENCE SET; Schema: analytics_kasturagi; Owner: superset
--

SELECT pg_catalog.setval('analytics_kasturagi."最新ログイン情報_id_seq"', 58, true);


--
-- TOC entry 3626 (class 0 OID 0)
-- Dependencies: 265
-- Name: 登録ユーザ情報_id_seq; Type: SEQUENCE SET; Schema: analytics_kasturagi; Owner: superset
--

SELECT pg_catalog.setval('analytics_kasturagi."登録ユーザ情報_id_seq"', 53, true);


--
-- TOC entry 3406 (class 2606 OID 115558)
-- Name: browser_analytics browser_analytics_pkey; Type: CONSTRAINT; Schema: analytics_kasturagi; Owner: superset
--

ALTER TABLE ONLY analytics_kasturagi.browser_analytics
    ADD CONSTRAINT browser_analytics_pkey PRIMARY KEY (id);


--
-- TOC entry 3408 (class 2606 OID 115560)
-- Name: device_user_analytics device_user_analytics_pkey; Type: CONSTRAINT; Schema: analytics_kasturagi; Owner: superset
--

ALTER TABLE ONLY analytics_kasturagi.device_user_analytics
    ADD CONSTRAINT device_user_analytics_pkey PRIMARY KEY (id);


--
-- TOC entry 3443 (class 2606 OID 115654)
-- Name: legacy_analytics_events legacy_analytics_events_pkey; Type: CONSTRAINT; Schema: analytics_kasturagi; Owner: superset
--

ALTER TABLE ONLY analytics_kasturagi.legacy_analytics_events
    ADD CONSTRAINT legacy_analytics_events_pkey PRIMARY KEY (id);


--
-- TOC entry 3413 (class 2606 OID 115562)
-- Name: location_os_analytics location_os_analytics_pkey; Type: CONSTRAINT; Schema: analytics_kasturagi; Owner: superset
--

ALTER TABLE ONLY analytics_kasturagi.location_os_analytics
    ADD CONSTRAINT location_os_analytics_pkey PRIMARY KEY (id);


--
-- TOC entry 3417 (class 2606 OID 115564)
-- Name: monument_check_in monument_check_in_pkey; Type: CONSTRAINT; Schema: analytics_kasturagi; Owner: superset
--

ALTER TABLE ONLY analytics_kasturagi.monument_check_in
    ADD CONSTRAINT monument_check_in_pkey PRIMARY KEY (id);


--
-- TOC entry 3421 (class 2606 OID 115566)
-- Name: monument_history monument_history_pkey; Type: CONSTRAINT; Schema: analytics_kasturagi; Owner: superset
--

ALTER TABLE ONLY analytics_kasturagi.monument_history
    ADD CONSTRAINT monument_history_pkey PRIMARY KEY (id);


--
-- TOC entry 3427 (class 2606 OID 115568)
-- Name: os_counts os_counts_pkey; Type: CONSTRAINT; Schema: analytics_kasturagi; Owner: superset
--

ALTER TABLE ONLY analytics_kasturagi.os_counts
    ADD CONSTRAINT os_counts_pkey PRIMARY KEY (id);


--
-- TOC entry 3445 (class 2606 OID 115656)
-- Name: legacy_analytics_events uq_legacy_record; Type: CONSTRAINT; Schema: analytics_kasturagi; Owner: superset
--

ALTER TABLE ONLY analytics_kasturagi.legacy_analytics_events
    ADD CONSTRAINT uq_legacy_record UNIQUE (recorded_timestamp, client_uid, action_name);


--
-- TOC entry 3434 (class 2606 OID 115570)
-- Name: 最新ログイン情報 最新ログイン情報_pkey; Type: CONSTRAINT; Schema: analytics_kasturagi; Owner: superset
--

ALTER TABLE ONLY analytics_kasturagi."最新ログイン情報"
    ADD CONSTRAINT "最新ログイン情報_pkey" PRIMARY KEY (id);


--
-- TOC entry 3441 (class 2606 OID 115572)
-- Name: 登録ユーザ情報 登録ユーザ情報_pkey; Type: CONSTRAINT; Schema: analytics_kasturagi; Owner: superset
--

ALTER TABLE ONLY analytics_kasturagi."登録ユーザ情報"
    ADD CONSTRAINT "登録ユーザ情報_pkey" PRIMARY KEY (id);


--
-- TOC entry 3422 (class 1259 OID 115573)
-- Name: idx_filter_date; Type: INDEX; Schema: analytics_kasturagi; Owner: superset
--

CREATE INDEX idx_filter_date ON analytics_kasturagi.os_counts USING btree (filter_date);


--
-- TOC entry 3414 (class 1259 OID 115574)
-- Name: idx_filter_date_monument_check_in; Type: INDEX; Schema: analytics_kasturagi; Owner: superset
--

CREATE INDEX idx_filter_date_monument_check_in ON analytics_kasturagi.monument_check_in USING btree (filter_date) WITH (fillfactor='100', deduplicate_items='true');


--
-- TOC entry 3418 (class 1259 OID 115575)
-- Name: idx_filter_date_monument_history; Type: INDEX; Schema: analytics_kasturagi; Owner: superset
--

CREATE INDEX idx_filter_date_monument_history ON analytics_kasturagi.monument_history USING btree (filter_date);


--
-- TOC entry 3428 (class 1259 OID 115576)
-- Name: idx_filter_date_最新ログイン情報; Type: INDEX; Schema: analytics_kasturagi; Owner: superset
--

CREATE INDEX "idx_filter_date_最新ログイン情報" ON analytics_kasturagi."最新ログイン情報" USING btree (filter_date);


--
-- TOC entry 3435 (class 1259 OID 115577)
-- Name: idx_filter_date_登録ユーザ情報; Type: INDEX; Schema: analytics_kasturagi; Owner: superset
--

CREATE INDEX "idx_filter_date_登録ユーザ情報" ON analytics_kasturagi."登録ユーザ情報" USING btree (filter_date);


--
-- TOC entry 3409 (class 1259 OID 115578)
-- Name: idx_location_os_analytics_country; Type: INDEX; Schema: analytics_kasturagi; Owner: superset
--

CREATE INDEX idx_location_os_analytics_country ON analytics_kasturagi.location_os_analytics USING btree (country);


--
-- TOC entry 3410 (class 1259 OID 115579)
-- Name: idx_location_os_analytics_date; Type: INDEX; Schema: analytics_kasturagi; Owner: superset
--

CREATE INDEX idx_location_os_analytics_date ON analytics_kasturagi.location_os_analytics USING btree (analytics_date);


--
-- TOC entry 3411 (class 1259 OID 115580)
-- Name: idx_location_os_analytics_filter_date; Type: INDEX; Schema: analytics_kasturagi; Owner: superset
--

CREATE INDEX idx_location_os_analytics_filter_date ON analytics_kasturagi.location_os_analytics USING btree (filter_date);


--
-- TOC entry 3415 (class 1259 OID 115581)
-- Name: idx_monument_check_in_date_monument; Type: INDEX; Schema: analytics_kasturagi; Owner: superset
--

CREATE INDEX idx_monument_check_in_date_monument ON analytics_kasturagi.monument_check_in USING btree (date, monument) WITH (fillfactor='100', deduplicate_items='true');


--
-- TOC entry 3419 (class 1259 OID 115582)
-- Name: idx_monument_history_date_monument; Type: INDEX; Schema: analytics_kasturagi; Owner: superset
--

CREATE INDEX idx_monument_history_date_monument ON analytics_kasturagi.monument_history USING btree (date, monument);


--
-- TOC entry 3423 (class 1259 OID 115583)
-- Name: idx_os_counts_date_os; Type: INDEX; Schema: analytics_kasturagi; Owner: superset
--

CREATE INDEX idx_os_counts_date_os ON analytics_kasturagi.os_counts USING btree (date, os);


--
-- TOC entry 3424 (class 1259 OID 115584)
-- Name: idx_os_counts_month_os; Type: INDEX; Schema: analytics_kasturagi; Owner: superset
--

CREATE INDEX idx_os_counts_month_os ON analytics_kasturagi.os_counts USING btree (date_en, os);


--
-- TOC entry 3425 (class 1259 OID 115585)
-- Name: idx_os_counts_os; Type: INDEX; Schema: analytics_kasturagi; Owner: superset
--

CREATE INDEX idx_os_counts_os ON analytics_kasturagi.os_counts USING btree (os);


--
-- TOC entry 3429 (class 1259 OID 115586)
-- Name: idx_最新ログイン情報_os; Type: INDEX; Schema: analytics_kasturagi; Owner: superset
--

CREATE INDEX "idx_最新ログイン情報_os" ON analytics_kasturagi."最新ログイン情報" USING btree (os);


--
-- TOC entry 3430 (class 1259 OID 115587)
-- Name: idx_最新ログイン情報_ログイン日; Type: INDEX; Schema: analytics_kasturagi; Owner: superset
--

CREATE INDEX "idx_最新ログイン情報_ログイン日" ON analytics_kasturagi."最新ログイン情報" USING btree ("ログイン日" DESC);


--
-- TOC entry 3431 (class 1259 OID 115588)
-- Name: idx_最新ログイン情報_年齢層; Type: INDEX; Schema: analytics_kasturagi; Owner: superset
--

CREATE INDEX "idx_最新ログイン情報_年齢層" ON analytics_kasturagi."最新ログイン情報" USING btree ("年齢層");


--
-- TOC entry 3432 (class 1259 OID 115589)
-- Name: idx_最新ログイン情報_性別; Type: INDEX; Schema: analytics_kasturagi; Owner: superset
--

CREATE INDEX "idx_最新ログイン情報_性別" ON analytics_kasturagi."最新ログイン情報" USING btree ("性別");


--
-- TOC entry 3436 (class 1259 OID 115590)
-- Name: idx_登録ユーザ情報_os; Type: INDEX; Schema: analytics_kasturagi; Owner: superset
--

CREATE INDEX "idx_登録ユーザ情報_os" ON analytics_kasturagi."登録ユーザ情報" USING btree (os);


--
-- TOC entry 3437 (class 1259 OID 115591)
-- Name: idx_登録ユーザ情報_年齢層; Type: INDEX; Schema: analytics_kasturagi; Owner: superset
--

CREATE INDEX "idx_登録ユーザ情報_年齢層" ON analytics_kasturagi."登録ユーザ情報" USING btree ("年齢層");


--
-- TOC entry 3438 (class 1259 OID 115592)
-- Name: idx_登録ユーザ情報_性別; Type: INDEX; Schema: analytics_kasturagi; Owner: superset
--

CREATE INDEX "idx_登録ユーザ情報_性別" ON analytics_kasturagi."登録ユーザ情報" USING btree ("性別");


--
-- TOC entry 3439 (class 1259 OID 115593)
-- Name: idx_登録ユーザ情報_登録日; Type: INDEX; Schema: analytics_kasturagi; Owner: superset
--

CREATE INDEX "idx_登録ユーザ情報_登録日" ON analytics_kasturagi."登録ユーザ情報" USING btree ("登録日" DESC);


-- Completed on 2026-11-05 07:56:04 UTC

--
-- PostgreSQL database dump complete
--

\unrestrict csVKMDTziWqDeABF8V2LeBM84wLK6wC2LytMeDHOG9HuVuceOMGMaYgZwzFUe4T

