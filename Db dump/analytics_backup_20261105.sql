--
-- PostgreSQL database dump
--

\restrict wIWuTfT0UApTSgxHC2C6KSKQawCU7NhjrKf8jcUeVXzFq8lOsLdZZow9hKjWsbt

-- Dumped from database version 16.10 (Debian 16.10-1.pgdg13+1)
-- Dumped by pg_dump version 16.10

-- Started on 2026-11-05 05:50:16 UTC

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
-- TOC entry 6 (class 2615 OID 74195)
-- Name: analytics; Type: SCHEMA; Schema: -; Owner: superset
--

CREATE SCHEMA analytics;


ALTER SCHEMA analytics OWNER TO superset;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 248 (class 1259 OID 115443)
-- Name: browser_analytics; Type: TABLE; Schema: analytics; Owner: superset
--

CREATE TABLE analytics.browser_analytics (
    id bigint NOT NULL,
    date date NOT NULL,
    browser character varying(100),
    new_users integer DEFAULT 0,
    returning_users integer DEFAULT 0,
    views integer DEFAULT 0,
    filter_date character varying(7)
);


ALTER TABLE analytics.browser_analytics OWNER TO superset;

--
-- TOC entry 247 (class 1259 OID 115442)
-- Name: browser_analytics_id_seq; Type: SEQUENCE; Schema: analytics; Owner: superset
--

CREATE SEQUENCE analytics.browser_analytics_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE analytics.browser_analytics_id_seq OWNER TO superset;

--
-- TOC entry 3602 (class 0 OID 0)
-- Dependencies: 247
-- Name: browser_analytics_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics; Owner: superset
--

ALTER SEQUENCE analytics.browser_analytics_id_seq OWNED BY analytics.browser_analytics.id;


--
-- TOC entry 246 (class 1259 OID 115423)
-- Name: device_user_analytics; Type: TABLE; Schema: analytics; Owner: superset
--

CREATE TABLE analytics.device_user_analytics (
    id integer NOT NULL,
    date date NOT NULL,
    device_category character varying(20) NOT NULL,
    new_users integer DEFAULT 0 NOT NULL,
    returning_users integer DEFAULT 0 NOT NULL,
    views integer DEFAULT 0 NOT NULL,
    filter_date character varying(7) NOT NULL
);


ALTER TABLE analytics.device_user_analytics OWNER TO superset;

--
-- TOC entry 245 (class 1259 OID 115422)
-- Name: device_user_analytics_id_seq; Type: SEQUENCE; Schema: analytics; Owner: superset
--

CREATE SEQUENCE analytics.device_user_analytics_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE analytics.device_user_analytics_id_seq OWNER TO superset;

--
-- TOC entry 3603 (class 0 OID 0)
-- Dependencies: 245
-- Name: device_user_analytics_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics; Owner: superset
--

ALTER SEQUENCE analytics.device_user_analytics_id_seq OWNED BY analytics.device_user_analytics.id;


--
-- TOC entry 250 (class 1259 OID 115457)
-- Name: location_os_analytics; Type: TABLE; Schema: analytics; Owner: superset
--

CREATE TABLE analytics.location_os_analytics (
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


ALTER TABLE analytics.location_os_analytics OWNER TO superset;

--
-- TOC entry 249 (class 1259 OID 115456)
-- Name: location_os_analytics_id_seq; Type: SEQUENCE; Schema: analytics; Owner: superset
--

CREATE SEQUENCE analytics.location_os_analytics_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE analytics.location_os_analytics_id_seq OWNER TO superset;

--
-- TOC entry 3604 (class 0 OID 0)
-- Dependencies: 249
-- Name: location_os_analytics_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics; Owner: superset
--

ALTER SEQUENCE analytics.location_os_analytics_id_seq OWNED BY analytics.location_os_analytics.id;


--
-- TOC entry 244 (class 1259 OID 115395)
-- Name: monument_check_in; Type: TABLE; Schema: analytics; Owner: superset
--

CREATE TABLE analytics.monument_check_in (
    id bigint NOT NULL,
    monument text,
    date date,
    count integer,
    filter_date text
);


ALTER TABLE analytics.monument_check_in OWNER TO superset;

--
-- TOC entry 220 (class 1259 OID 74198)
-- Name: monument_history; Type: TABLE; Schema: analytics; Owner: superset
--

CREATE TABLE analytics.monument_history (
    id bigint NOT NULL,
    monument text,
    date date,
    count integer,
    filter_date text
);


ALTER TABLE analytics.monument_history OWNER TO superset;

--
-- TOC entry 221 (class 1259 OID 74203)
-- Name: monument_history_id             _seq; Type: SEQUENCE; Schema: analytics; Owner: superset
--

CREATE SEQUENCE analytics."monument_history_id             _seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE analytics."monument_history_id             _seq" OWNER TO superset;

--
-- TOC entry 3605 (class 0 OID 0)
-- Dependencies: 221
-- Name: monument_history_id             _seq; Type: SEQUENCE OWNED BY; Schema: analytics; Owner: superset
--

ALTER SEQUENCE analytics."monument_history_id             _seq" OWNED BY analytics.monument_history.id;


--
-- TOC entry 222 (class 1259 OID 74204)
-- Name: os_counts; Type: TABLE; Schema: analytics; Owner: superset
--

CREATE TABLE analytics.os_counts (
    id integer NOT NULL,
    date_en date NOT NULL,
    date character varying(16) NOT NULL,
    os text,
    count integer NOT NULL,
    filter_date text,
    CONSTRAINT os_counts_os_check CHECK ((os = ANY (ARRAY['Android'::text, 'iPhone'::text])))
);


ALTER TABLE analytics.os_counts OWNER TO superset;

--
-- TOC entry 223 (class 1259 OID 74210)
-- Name: os_counts_id_seq; Type: SEQUENCE; Schema: analytics; Owner: superset
--

CREATE SEQUENCE analytics.os_counts_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE analytics.os_counts_id_seq OWNER TO superset;

--
-- TOC entry 3606 (class 0 OID 0)
-- Dependencies: 223
-- Name: os_counts_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics; Owner: superset
--

ALTER SEQUENCE analytics.os_counts_id_seq OWNED BY analytics.os_counts.id;


--
-- TOC entry 224 (class 1259 OID 74211)
-- Name: 最新ログイン情報; Type: TABLE; Schema: analytics; Owner: superset
--

CREATE TABLE analytics."最新ログイン情報" (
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


ALTER TABLE analytics."最新ログイン情報" OWNER TO superset;

--
-- TOC entry 225 (class 1259 OID 74216)
-- Name: 最新ログイン情報_id_seq; Type: SEQUENCE; Schema: analytics; Owner: superset
--

CREATE SEQUENCE analytics."最新ログイン情報_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE analytics."最新ログイン情報_id_seq" OWNER TO superset;

--
-- TOC entry 3607 (class 0 OID 0)
-- Dependencies: 225
-- Name: 最新ログイン情報_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics; Owner: superset
--

ALTER SEQUENCE analytics."最新ログイン情報_id_seq" OWNED BY analytics."最新ログイン情報".id;


--
-- TOC entry 226 (class 1259 OID 74217)
-- Name: 登録ユーザ情報; Type: TABLE; Schema: analytics; Owner: superset
--

CREATE TABLE analytics."登録ユーザ情報" (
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


ALTER TABLE analytics."登録ユーザ情報" OWNER TO superset;

--
-- TOC entry 227 (class 1259 OID 74222)
-- Name: 登録ユーザ情報_id_seq; Type: SEQUENCE; Schema: analytics; Owner: superset
--

CREATE SEQUENCE analytics."登録ユーザ情報_id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE analytics."登録ユーザ情報_id_seq" OWNER TO superset;

--
-- TOC entry 3608 (class 0 OID 0)
-- Dependencies: 227
-- Name: 登録ユーザ情報_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics; Owner: superset
--

ALTER SEQUENCE analytics."登録ユーザ情報_id_seq" OWNED BY analytics."登録ユーザ情報".id;


--
-- TOC entry 3393 (class 2604 OID 115446)
-- Name: browser_analytics id; Type: DEFAULT; Schema: analytics; Owner: superset
--

ALTER TABLE ONLY analytics.browser_analytics ALTER COLUMN id SET DEFAULT nextval('analytics.browser_analytics_id_seq'::regclass);


--
-- TOC entry 3389 (class 2604 OID 115426)
-- Name: device_user_analytics id; Type: DEFAULT; Schema: analytics; Owner: superset
--

ALTER TABLE ONLY analytics.device_user_analytics ALTER COLUMN id SET DEFAULT nextval('analytics.device_user_analytics_id_seq'::regclass);


--
-- TOC entry 3397 (class 2604 OID 115460)
-- Name: location_os_analytics id; Type: DEFAULT; Schema: analytics; Owner: superset
--

ALTER TABLE ONLY analytics.location_os_analytics ALTER COLUMN id SET DEFAULT nextval('analytics.location_os_analytics_id_seq'::regclass);


--
-- TOC entry 3385 (class 2604 OID 74271)
-- Name: monument_history id; Type: DEFAULT; Schema: analytics; Owner: superset
--

ALTER TABLE ONLY analytics.monument_history ALTER COLUMN id SET DEFAULT nextval('analytics."monument_history_id             _seq"'::regclass);


--
-- TOC entry 3386 (class 2604 OID 74272)
-- Name: os_counts id; Type: DEFAULT; Schema: analytics; Owner: superset
--

ALTER TABLE ONLY analytics.os_counts ALTER COLUMN id SET DEFAULT nextval('analytics.os_counts_id_seq'::regclass);


--
-- TOC entry 3387 (class 2604 OID 74273)
-- Name: 最新ログイン情報 id; Type: DEFAULT; Schema: analytics; Owner: superset
--

ALTER TABLE ONLY analytics."最新ログイン情報" ALTER COLUMN id SET DEFAULT nextval('analytics."最新ログイン情報_id_seq"'::regclass);


--
-- TOC entry 3388 (class 2604 OID 74274)
-- Name: 登録ユーザ情報 id; Type: DEFAULT; Schema: analytics; Owner: superset
--

ALTER TABLE ONLY analytics."登録ユーザ情報" ALTER COLUMN id SET DEFAULT nextval('analytics."登録ユーザ情報_id_seq"'::regclass);


--
-- TOC entry 3594 (class 0 OID 115443)
-- Dependencies: 248
-- Data for Name: browser_analytics; Type: TABLE DATA; Schema: analytics; Owner: superset
--

INSERT INTO analytics.browser_analytics VALUES (82, '2026-09-18', 'Chrome', 9, 7, 344, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (83, '2026-09-21', 'Chrome', 4, 15, 1916, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (84, '2026-09-25', 'Safari', 4, 0, 51, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (85, '2026-09-18', 'Edge', 3, 1, 33, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (86, '2026-09-17', 'Chrome', 2, 1, 26, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (87, '2026-09-23', 'Edge', 2, 3, 36, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (88, '2026-09-16', 'Edge', 1, 0, 2, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (89, '2026-09-17', 'Edge', 1, 2, 73, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (90, '2026-09-20', 'Chrome', 1, 2, 51, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (91, '2026-09-21', 'Edge', 1, 1, 14, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (92, '2026-09-22', 'Edge', 1, 0, 48, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (93, '2026-09-22', 'Safari', 1, 0, 1, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (94, '2026-09-22', 'Safari (in-app)', 1, 0, 4, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (95, '2026-09-23', 'Chrome', 1, 10, 318, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (96, '2026-09-24', 'Chrome', 1, 4, 39, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (97, '2026-09-26', 'Safari (in-app)', 1, 0, 2, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (98, '2026-09-28', 'Edge', 1, 0, 2, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (99, '2026-09-28', 'Safari', 1, 0, 2, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (100, '2026-09-18', '(not set)', 0, 0, 2, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (101, '2026-09-18', 'Safari', 0, 1, 25, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (102, '2026-09-19', 'Chrome', 0, 3, 86, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (103, '2026-09-21', 'Safari', 0, 1, 29, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (104, '2026-09-22', 'Chrome', 0, 3, 4, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (105, '2026-09-23', 'Safari', 0, 3, 248, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (106, '2026-09-25', 'Chrome', 0, 1, 4, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (107, '2026-09-26', 'Chrome', 0, 3, 10, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (108, '2026-09-28', 'Chrome', 0, 3, 22, '2026/09');
INSERT INTO analytics.browser_analytics VALUES (109, '2026-10-06', '(not set)', 2, 2, 2, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (110, '2026-10-06', 'Chrome', 4, 4, 38, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (111, '2026-10-06', 'Edge', 1, 0, 2, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (112, '2026-10-07', '(not set)', 0, 1, 0, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (113, '2026-10-07', 'Chrome', 1, 6, 42, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (114, '2026-10-07', 'Safari', 1, 0, 12, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (115, '2026-10-08', '(not set)', 0, 1, 0, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (116, '2026-10-08', 'Chrome', 4, 7, 95, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (117, '2026-10-08', 'Edge', 1, 0, 4, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (118, '2026-10-08', 'Safari', 0, 1, 2, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (119, '2026-10-09', '(not set)', 1, 2, 4, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (120, '2026-10-09', 'Chrome', 4, 2, 48, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (121, '2026-10-09', 'Edge', 2, 0, 8, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (122, '2026-10-09', 'Firefox', 1, 0, 2, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (123, '2026-10-09', 'Safari (in-app)', 2, 0, 8, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (124, '2026-10-10', '(not set)', 0, 1, 0, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (125, '2026-10-10', 'Chrome', 1, 2, 8, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (126, '2026-10-10', 'Edge', 1, 0, 12, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (127, '2026-10-10', 'Safari', 1, 1, 16, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (128, '2026-10-11', '(not set)', 0, 1, 4, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (129, '2026-10-11', 'Chrome', 1, 2, 10, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (130, '2026-10-12', '(not set)', 1, 1, 0, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (131, '2026-10-12', 'Safari', 0, 2, 1, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (132, '2026-10-13', '(not set)', 0, 1, 2, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (133, '2026-10-13', 'Chrome', 2, 2, 40, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (134, '2026-10-13', 'Edge', 1, 0, 23, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (135, '2026-10-14', '(not set)', 0, 3, 2, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (136, '2026-10-14', 'Chrome', 0, 1, 22, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (137, '2026-10-14', 'Safari', 0, 1, 4, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (138, '2026-10-15', '(not set)', 2, 3, 4, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (139, '2026-10-15', 'Chrome', 2, 2, 23, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (140, '2026-10-15', 'Safari', 0, 1, 2, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (141, '2026-10-16', '(not set)', 0, 1, 2, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (142, '2026-10-16', 'Chrome', 0, 1, 4, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (143, '2026-10-16', 'Edge', 0, 1, 2, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (144, '2026-10-17', '(not set)', 0, 2, 2, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (145, '2026-10-17', 'Chrome', 0, 2, 1, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (146, '2026-10-17', 'Edge', 2, 0, 18, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (147, '2026-10-17', 'Samsung Internet', 1, 0, 2, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (148, '2026-10-18', 'Edge', 0, 1, 13, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (149, '2026-10-18', 'Safari', 0, 2, 4, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (150, '2026-10-19', '(not set)', 0, 1, 2, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (151, '2026-10-19', 'Chrome', 2, 4, 58, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (152, '2026-10-20', 'Chrome', 0, 2, 15, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (153, '2026-10-20', 'Edge', 1, 0, 18, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (154, '2026-10-21', '(not set)', 0, 3, 6, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (155, '2026-10-21', 'Chrome', 1, 1, 19, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (156, '2026-10-21', 'Edge', 2, 0, 6, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (157, '2026-10-21', 'Safari', 1, 0, 2, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (158, '2026-10-22', '(not set)', 1, 3, 4, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (159, '2026-10-22', 'Chrome', 1, 4, 17, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (160, '2026-10-22', 'Firefox', 2, 0, 4, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (161, '2026-10-22', 'Safari', 2, 0, 6, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (162, '2026-10-23', 'Chrome', 0, 5, 35, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (163, '2026-10-23', 'Edge', 1, 0, 2, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (164, '2026-10-23', 'Safari', 2, 1, 17, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (165, '2026-10-24', '(not set)', 1, 1, 5, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (166, '2026-10-24', 'Chrome', 1, 0, 16, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (167, '2026-10-24', 'Safari', 1, 0, 31, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (168, '2026-10-26', '(not set)', 0, 1, 0, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (169, '2026-10-26', 'Chrome', 0, 2, 10, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (170, '2026-10-26', 'Edge', 1, 0, 6, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (171, '2026-10-27', '(not set)', 0, 1, 2, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (172, '2026-10-27', 'Chrome', 0, 2, 20, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (173, '2026-10-27', 'Edge', 1, 1, 15, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (174, '2026-10-27', 'Safari', 1, 0, 6, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (175, '2026-10-28', '(not set)', 0, 2, 2, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (176, '2026-10-28', 'Chrome', 0, 1, 19, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (177, '2026-10-28', 'Safari', 0, 4, 11, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (178, '2026-10-28', 'Safari (in-app)', 2, 1, 43, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (179, '2026-10-29', '(not set)', 0, 2, 2, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (180, '2026-10-29', 'Chrome', 1, 3, 26, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (181, '2026-10-29', 'Edge', 1, 0, 25, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (182, '2026-10-30', '(not set)', 1, 7, 7, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (183, '2026-10-30', 'Chrome', 0, 5, 27, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (184, '2026-10-30', 'Edge', 0, 2, 2, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (185, '2026-10-30', 'Safari', 1, 0, 2, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (186, '2026-10-31', '(not set)', 0, 4, 6, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (187, '2026-10-31', 'Safari (in-app)', 1, 0, 10, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (193, '2026-10-01', '(not set)', 0, 2, 2, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (194, '2026-10-01', 'Chrome', 2, 0, 8, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (195, '2026-10-01', 'Edge', 2, 0, 31, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (196, '2026-10-02', '(not set)', 1, 1, 0, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (197, '2026-10-02', 'Chrome', 3, 3, 41, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (198, '2026-10-02', 'Edge', 1, 0, 16, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (199, '2026-10-02', 'Safari', 0, 2, 2, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (200, '2026-10-03', '(not set)', 1, 3, 22, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (201, '2026-10-03', 'Chrome', 3, 0, 10, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (202, '2026-10-03', 'Edge', 1, 0, 12, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (203, '2026-10-03', 'Safari', 1, 1, 9, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (204, '2026-10-03', 'Safari (in-app)', 2, 0, 33, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (205, '2026-10-04', '(not set)', 1, 1, 5, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (206, '2026-10-04', 'Chrome', 1, 0, 4, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (207, '2026-10-04', 'Safari (in-app)', 1, 0, 33, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (208, '2026-10-05', '(not set)', 0, 1, 0, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (209, '2026-10-05', 'Android Webview', 1, 0, 2, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (210, '2026-10-05', 'Chrome', 1, 3, 23, '2026/10');
INSERT INTO analytics.browser_analytics VALUES (211, '2026-10-05', 'Safari', 0, 2, 1, '2026/10');


--
-- TOC entry 3592 (class 0 OID 115423)
-- Dependencies: 246
-- Data for Name: device_user_analytics; Type: TABLE DATA; Schema: analytics; Owner: superset
--

INSERT INTO analytics.device_user_analytics VALUES (1, '2026-09-18', 'desktop', 11, 5, 324, '2026/09');
INSERT INTO analytics.device_user_analytics VALUES (2, '2026-09-21', 'desktop', 5, 15, 872, '2026/09');
INSERT INTO analytics.device_user_analytics VALUES (3, '2026-09-25', 'mobile', 4, 0, 51, '2026/09');
INSERT INTO analytics.device_user_analytics VALUES (4, '2026-09-17', 'desktop', 3, 3, 99, '2026/09');
INSERT INTO analytics.device_user_analytics VALUES (5, '2026-09-23', 'desktop', 3, 10, 204, '2026/09');
INSERT INTO analytics.device_user_analytics VALUES (6, '2026-09-22', 'mobile', 2, 2, 7, '2026/09');
INSERT INTO analytics.device_user_analytics VALUES (7, '2026-09-16', 'desktop', 1, 0, 2, '2026/09');
INSERT INTO analytics.device_user_analytics VALUES (8, '2026-09-18', 'mobile', 1, 5, 67, '2026/09');
INSERT INTO analytics.device_user_analytics VALUES (9, '2026-09-20', 'mobile', 1, 2, 51, '2026/09');
INSERT INTO analytics.device_user_analytics VALUES (10, '2026-09-22', 'desktop', 1, 1, 50, '2026/09');
INSERT INTO analytics.device_user_analytics VALUES (11, '2026-09-24', 'desktop', 1, 2, 34, '2026/09');
INSERT INTO analytics.device_user_analytics VALUES (12, '2026-09-26', 'mobile', 1, 2, 3, '2026/09');
INSERT INTO analytics.device_user_analytics VALUES (13, '2026-09-28', 'desktop', 1, 1, 17, '2026/09');
INSERT INTO analytics.device_user_analytics VALUES (14, '2026-09-28', 'mobile', 1, 2, 9, '2026/09');
INSERT INTO analytics.device_user_analytics VALUES (15, '2026-09-18', 'tablet', 0, 1, 13, '2026/09');
INSERT INTO analytics.device_user_analytics VALUES (16, '2026-09-19', 'desktop', 0, 1, 21, '2026/09');
INSERT INTO analytics.device_user_analytics VALUES (17, '2026-09-19', 'mobile', 0, 2, 65, '2026/09');
INSERT INTO analytics.device_user_analytics VALUES (18, '2026-09-21', 'mobile', 0, 7, 1087, '2026/09');
INSERT INTO analytics.device_user_analytics VALUES (19, '2026-09-23', 'mobile', 0, 8, 398, '2026/09');
INSERT INTO analytics.device_user_analytics VALUES (20, '2026-09-24', 'mobile', 0, 2, 5, '2026/09');
INSERT INTO analytics.device_user_analytics VALUES (21, '2026-09-25', 'desktop', 0, 1, 4, '2026/09');
INSERT INTO analytics.device_user_analytics VALUES (22, '2026-09-26', 'desktop', 0, 1, 9, '2026/09');
INSERT INTO analytics.device_user_analytics VALUES (45, '2026-10-01', 'desktop', 4, 0, 39, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (46, '2026-10-01', 'mobile', 0, 2, 2, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (47, '2026-10-02', 'desktop', 2, 2, 34, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (48, '2026-10-02', 'mobile', 3, 4, 25, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (49, '2026-10-03', 'desktop', 2, 0, 14, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (50, '2026-10-03', 'mobile', 5, 4, 45, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (51, '2026-10-03', 'tablet', 1, 0, 27, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (52, '2026-10-04', 'desktop', 1, 0, 4, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (53, '2026-10-04', 'mobile', 2, 1, 38, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (54, '2026-10-05', 'desktop', 0, 2, 19, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (55, '2026-10-05', 'mobile', 2, 4, 7, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (56, '2026-10-06', 'desktop', 2, 2, 8, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (57, '2026-10-06', 'mobile', 5, 4, 34, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (58, '2026-10-07', 'desktop', 0, 5, 8, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (59, '2026-10-07', 'mobile', 2, 3, 46, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (60, '2026-10-08', 'desktop', 1, 6, 39, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (61, '2026-10-08', 'mobile', 4, 4, 62, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (62, '2026-10-09', 'desktop', 7, 1, 32, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (63, '2026-10-09', 'mobile', 3, 3, 38, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (64, '2026-10-10', 'desktop', 2, 0, 14, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (65, '2026-10-10', 'mobile', 1, 4, 22, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (66, '2026-10-11', 'mobile', 1, 3, 14, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (67, '2026-10-12', 'mobile', 1, 3, 1, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (68, '2026-10-13', 'desktop', 3, 2, 63, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (69, '2026-10-13', 'mobile', 0, 1, 2, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (70, '2026-10-14', 'desktop', 0, 1, 22, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (71, '2026-10-14', 'mobile', 0, 4, 6, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (72, '2026-10-15', 'desktop', 0, 2, 2, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (73, '2026-10-15', 'mobile', 4, 4, 27, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (74, '2026-10-16', 'desktop', 0, 2, 6, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (75, '2026-10-16', 'mobile', 0, 1, 2, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (76, '2026-10-17', 'desktop', 2, 0, 18, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (77, '2026-10-17', 'mobile', 1, 4, 5, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (78, '2026-10-18', 'desktop', 0, 1, 13, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (79, '2026-10-18', 'mobile', 0, 2, 4, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (80, '2026-10-19', 'desktop', 1, 1, 4, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (81, '2026-10-19', 'mobile', 1, 4, 56, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (82, '2026-10-20', 'desktop', 1, 1, 20, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (83, '2026-10-20', 'mobile', 0, 1, 13, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (84, '2026-10-21', 'desktop', 3, 1, 25, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (85, '2026-10-21', 'mobile', 1, 3, 8, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (86, '2026-10-22', 'desktop', 2, 4, 12, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (87, '2026-10-22', 'mobile', 4, 3, 19, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (88, '2026-10-23', 'desktop', 1, 3, 32, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (89, '2026-10-23', 'mobile', 2, 3, 22, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (90, '2026-10-24', 'mobile', 3, 1, 52, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (91, '2026-10-26', 'desktop', 1, 0, 6, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (92, '2026-10-26', 'mobile', 0, 3, 10, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (93, '2026-10-27', 'desktop', 2, 2, 23, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (94, '2026-10-27', 'mobile', 0, 2, 20, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (95, '2026-10-28', 'desktop', 0, 1, 19, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (96, '2026-10-28', 'mobile', 2, 7, 56, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (97, '2026-10-29', 'desktop', 2, 2, 41, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (98, '2026-10-29', 'mobile', 0, 3, 12, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (99, '2026-10-30', 'desktop', 0, 5, 8, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (100, '2026-10-30', 'mobile', 2, 9, 30, '2026/10');
INSERT INTO analytics.device_user_analytics VALUES (101, '2026-10-31', 'mobile', 1, 4, 16, '2026/10');


--
-- TOC entry 3596 (class 0 OID 115457)
-- Dependencies: 250
-- Data for Name: location_os_analytics; Type: TABLE DATA; Schema: analytics; Owner: superset
--

INSERT INTO analytics.location_os_analytics VALUES (204, '2026-09-23', 'カルール', 'インド', 'タミル・ナードゥ', 'iOS', 0, 0, 46, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (205, '2026-09-23', 'カンマム', 'インド', 'テランガーナ', 'iOS', 0, 0, 37, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (206, '2026-09-23', 'シリグリ', 'インド', '西ベンガル', 'Macintosh', 0, 0, 2, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (207, '2026-09-23', 'シリグリ', 'インド', '西ベンガル', 'iOS', 0, 0, 10, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (193, '2026-09-22', 'アーメダバード', 'インド', 'グジャラート', 'iOS', 1, 0, 1, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (181, '2026-09-21', 'アンバーラー・カント', 'インド', 'ハリヤーナー', 'iOS', 0, 1, 3, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (199, '2026-09-23', 'アドゥール', 'インド', 'ケララ', 'iOS', 0, 0, 33, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (186, '2026-09-21', 'グントゥール', 'インド', 'アーンドラ・プラデーシュ', 'iOS', 0, 1, 0, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (227, '2026-10-01', 'Bengaluru', 'India', 'Karnataka', 'Windows', 2, 0, 8, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (228, '2026-10-01', 'Chiyoda City', 'Japan', 'Tokyo', 'Windows', 1, 0, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (229, '2026-10-01', 'Gose', 'Japan', 'Nara', 'Android', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (230, '2026-10-01', 'Nagoya', 'Japan', 'Aichi', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (231, '2026-10-01', 'Osaka', 'Japan', 'Osaka', 'Windows', 1, 0, 29, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (232, '2026-10-02', '(not set)', 'Japan', 'Tokyo', 'Android', 1, 0, 4, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (233, '2026-10-02', '(not set)', 'Japan', 'Tokyo', 'Windows', 1, 0, 16, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (234, '2026-10-02', '(not set)', 'Japan', 'Tokyo', 'iOS', 0, 2, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (235, '2026-10-02', 'Gose', 'Japan', 'Nara', 'Windows', 1, 0, 16, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (226, '2026-09-29', '奈良', '日本', '奈良', 'Windows', 1, 0, 4, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (192, '2026-09-21', '新宿区', '日本', '東京', 'iOS', 0, 1, 2, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (202, '2026-09-23', 'ベンガルール', 'インド', 'カルナータカ', 'Windows', 2, 9, 152, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (195, '2026-09-22', 'ベンガルール', 'インド', 'カルナータカ', 'Windows', 0, 1, 3, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (225, '2026-09-29', '神戸', '日本', '兵庫', 'Windows', 0, 1, 2, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (222, '2026-09-28', '大阪', '日本', '大阪', 'iOS', 0, 2, 3, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (221, '2026-09-28', '大阪', '日本', '大阪', 'Windows', 0, 1, 15, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (220, '2026-09-28', '大阪', '日本', '大阪', 'Android', 0, 2, 7, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (216, '2026-09-26', '大阪', '日本', '大阪', 'Windows', 0, 1, 9, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (211, '2026-09-24', '大阪', '日本', '大阪', 'iOS', 0, 2, 5, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (191, '2026-09-21', '大阪', '日本', '大阪', 'iOS', 0, 1, 59, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (190, '2026-09-21', '大阪', '日本', '大阪', 'Windows', 0, 2, 56, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (189, '2026-09-21', '大阪', '日本', '大阪', 'Android', 0, 0, 24, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (177, '2026-09-19', '大阪', '日本', '大阪', 'iOS', 0, 2, 62, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (176, '2026-09-19', '大阪', '日本', '大阪', 'Windows', 0, 1, 21, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (174, '2026-09-18', '大阪', '日本', '大阪', 'iOS', 1, 2, 34, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (173, '2026-09-18', '大阪', '日本', '大阪', 'Windows', 1, 1, 17, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (223, '2026-09-29', NULL, '日本', '東京', 'iOS', 3, 0, 10, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (217, '2026-09-28', '(not set)', '日本', '東京', 'iOS', 2, 0, 0, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (180, '2026-09-20', '新宿区', '日本', '東京', 'iOS', 0, 1, 2, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (198, '2026-09-23', '(not set)', '日本', '東京', 'iOS', 0, 2, 4, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (224, '2026-09-29', '北九州', '日本', '福岡', 'Android', 1, 0, 17, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (219, '2026-09-28', '御所', '日本', '奈良', 'Windows', 2, 0, 6, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (214, '2026-09-26', '柏市', '日本', '千葉', 'iOS', 1, 0, 2, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (215, '2026-09-26', '名古屋', '日本', '愛知', 'iOS', 0, 2, 1, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (196, '2026-09-22', '京都', '日本', '京都', 'Windows', 1, 0, 47, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (178, '2026-09-20', '橿原', '日本', '奈良', 'Android', 1, 0, 19, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (179, '2026-09-20', '名古屋', '日本', '愛知', 'iOS', 0, 2, 30, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (175, '2026-09-19', '名古屋', '日本', '愛知', 'iOS', 0, 1, 3, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (172, '2026-09-18', '名古屋', '日本', '愛知', 'Windows', 1, 0, 25, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (208, '2026-09-23', '和歌山', '日本', '和歌山', 'Windows', 1, 0, 6, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (213, '2026-09-25', '新宿区', '日本', '東京', 'iOS', 2, 0, 47, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (188, '2026-09-21', '森町', '日本', '静岡', 'iOS', 0, 0, 19, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (187, '2026-09-21', '生駒', '日本', '奈良', 'Windows', 1, 0, 4, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (197, '2026-09-22', '堺', '日本', '大阪', 'iOS', 1, 0, 4, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (171, '2026-09-18', 'ベンガルール', 'インド', 'カルナータカ', 'iOS', 0, 1, 23, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (170, '2026-09-18', 'ベンガルール', 'インド', 'カルナータカ', 'Windows', 8, 4, 282, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (169, '2026-09-18', 'ベンガルール', 'インド', 'カルナータカ', 'Macintosh', 1, 0, 4, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (194, '2026-09-22', 'ベンガルール', 'インド', 'カルナータカ', 'Android', 0, 2, 2, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (168, '2026-09-18', 'ベンガルール', 'インド', 'カルナータカ', 'Android', 0, 2, 17, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (167, '2026-09-18', 'ベンガルール', 'インド', 'カルナータカ', 'Windows', 0, 0, 2, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (166, '2026-09-17', 'ベンガルール', 'インド', 'カルナータカ', 'Windows', 3, 3, 99, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (165, '2026-09-16', 'ベンガルール', 'インド', 'カルナータカ', 'Windows', 1, 0, 2, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (210, '2026-09-24', 'チェンナイ', 'インド', 'タミル・ナードゥ', 'Macintosh', 1, 0, 6, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (218, '2026-09-28', 'ベンガルール', 'インド', 'カルナータカ', 'Windows', 0, 2, 6, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (212, '2026-09-25', 'ベンガルール', 'インド', 'カルナータカ', 'Windows', 0, 1, 4, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (209, '2026-09-24', 'ベンガルール', 'インド', 'カルナータカ', 'Windows', 0, 2, 28, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (184, '2026-09-21', 'ベンガルール', 'インド', 'カルナータカ', 'Windows', 2, 8, 414, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (203, '2026-09-23', 'ベンガルール', 'インド', 'カルナータカ', 'iOS', 0, 2, 134, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (201, '2026-09-23', 'ベンガルール', 'インド', 'カルナータカ', 'Linux', 0, 1, 44, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (200, '2026-09-23', 'ベンガルール', 'インド', 'カルナータカ', 'Android', 0, 4, 134, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (185, '2026-09-21', 'ベンガルール', 'インド', 'カルナータカ', 'iOS', 0, 1, 59, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (183, '2026-09-21', 'ベンガルール', 'インド', 'カルナータカ', 'Linux', 2, 6, 396, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (182, '2026-09-21', 'ベンガルール', 'インド', 'カルナータカ', 'Android', 0, 5, 916, '2026/09', '2026-09-29 14:06:28.168316');
INSERT INTO analytics.location_os_analytics VALUES (236, '2026-10-02', 'Katsuragi', 'Japan', 'Nara', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (237, '2026-10-02', 'Kyoto', 'Japan', 'Kyoto', 'iOS', 1, 0, 0, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (238, '2026-10-02', 'Nagoya', 'Japan', 'Aichi', 'Windows', 0, 2, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (239, '2026-10-02', 'Nagoya', 'Japan', 'Aichi', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (240, '2026-10-02', 'Sakai', 'Japan', 'Osaka', 'Android', 1, 1, 19, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (241, '2026-10-03', '(not set)', 'Japan', '(not set)', 'iOS', 1, 0, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (242, '2026-10-03', '(not set)', 'Japan', 'Tokyo', 'iOS', 0, 1, 7, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (243, '2026-10-03', 'Beirut', 'Lebanon', 'Beirut Governorate', 'Android', 1, 0, 14, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (244, '2026-10-03', 'Chiyoda City', 'Japan', 'Tokyo', 'Windows', 1, 0, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (245, '2026-10-03', 'Himeji', 'Japan', 'Hyogo', 'Android', 1, 0, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (246, '2026-10-03', 'Ikoma', 'Japan', 'Nara', 'Windows', 1, 0, 12, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (247, '2026-10-03', 'Kyoto', 'Japan', 'Kyoto', 'iOS', 1, 0, 6, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (248, '2026-10-03', 'Sakai', 'Japan', 'Osaka', 'iOS', 1, 0, 27, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (249, '2026-10-03', 'Takatori', 'Japan', 'Nara', 'Android', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (250, '2026-10-03', 'Tokai', 'Japan', 'Aichi', 'Android', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (251, '2026-10-03', 'Tondabayashi', 'Japan', 'Osaka', 'Android', 0, 1, 4, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (252, '2026-10-03', 'Toyonaka', 'Japan', 'Osaka', 'Android', 1, 0, 6, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (253, '2026-10-04', 'Kashiba', 'Japan', 'Nara', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (254, '2026-10-04', 'Nara', 'Japan', 'Nara', 'Android', 1, 0, 1, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (255, '2026-10-04', 'Osaka', 'Japan', 'Osaka', 'Android', 0, 0, 4, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (256, '2026-10-04', 'Osaka', 'Japan', 'Osaka', 'iOS', 1, 0, 33, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (257, '2026-10-04', 'Tokorozawa', 'Japan', 'Saitama', 'Macintosh', 1, 0, 4, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (258, '2026-10-05', 'Bengaluru', 'India', 'Karnataka', 'iOS', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (259, '2026-10-05', 'Iwaki', 'Japan', 'Fukushima', 'iOS', 0, 2, 1, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (260, '2026-10-05', 'Kobe', 'Japan', 'Hyogo', 'Android', 2, 0, 4, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (261, '2026-10-05', 'Nagoya', 'Japan', 'Aichi', 'Windows', 0, 2, 19, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (262, '2026-10-05', 'Osaka', 'Japan', 'Osaka', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (263, '2026-10-06', '(not set)', 'Japan', 'Tokyo', 'Android', 1, 0, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (264, '2026-10-06', 'Amagasaki', 'Japan', 'Hyogo', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (265, '2026-10-06', 'Bengaluru', 'India', 'Karnataka', 'Windows', 0, 2, 4, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (266, '2026-10-06', 'Gose', 'Japan', 'Nara', 'Windows', 1, 0, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (267, '2026-10-06', 'Kobe', 'Japan', 'Hyogo', 'iOS', 1, 0, 0, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (268, '2026-10-06', 'Nara', 'Japan', 'Nara', 'Android', 1, 0, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (269, '2026-10-06', 'Nara', 'Japan', 'Nara', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (270, '2026-10-06', 'Osaka', 'Japan', 'Osaka', 'Android', 1, 0, 10, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (271, '2026-10-06', 'Osaka', 'Japan', 'Osaka', 'Windows', 1, 0, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (272, '2026-10-06', 'Shinjuku City', 'Japan', 'Tokyo', 'iOS', 0, 2, 14, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (273, '2026-10-06', 'Takatori', 'Japan', 'Nara', 'iOS', 1, 0, 6, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (274, '2026-10-07', '(not set)', 'Japan', '(not set)', 'iOS', 1, 0, 12, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (275, '2026-10-07', 'Bengaluru', 'India', 'Karnataka', 'Macintosh', 0, 2, 1, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (276, '2026-10-07', 'Bengaluru', 'India', 'Karnataka', 'Windows', 0, 1, 4, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (277, '2026-10-07', 'Gose', 'Japan', 'Nara', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (278, '2026-10-07', 'Nagoya', 'Japan', 'Aichi', 'Windows', 0, 2, 3, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (279, '2026-10-07', 'Nagoya', 'Japan', 'Aichi', 'iOS', 0, 2, 16, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (280, '2026-10-07', 'Osaka', 'Japan', 'Osaka', 'Android', 1, 0, 16, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (281, '2026-10-07', 'Osaka', 'Japan', 'Osaka', 'iOS', 0, 2, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (282, '2026-10-08', 'Bengaluru', 'India', 'Karnataka', 'Macintosh', 0, 2, 6, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (283, '2026-10-08', 'Bengaluru', 'India', 'Karnataka', 'Windows', 0, 2, 20, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (284, '2026-10-08', 'Chiyoda City', 'Japan', 'Tokyo', 'Android', 1, 0, 6, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (285, '2026-10-08', 'Higashiosaka', 'Japan', 'Osaka', 'Android', 1, 0, 8, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (286, '2026-10-08', 'Kashiba', 'Japan', 'Nara', 'Windows', 1, 0, 4, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (287, '2026-10-08', 'Katsuragi', 'Japan', 'Nara', 'Android', 1, 0, 11, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (288, '2026-10-08', 'Nagoya', 'Japan', 'Aichi', 'Android', 1, 0, 25, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (289, '2026-10-08', 'Osaka', 'Japan', 'Osaka', 'Windows', 0, 2, 9, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (290, '2026-10-08', 'Osaka', 'Japan', 'Osaka', 'iOS', 0, 4, 12, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (291, '2026-10-09', '(not set)', '(not set)', '(not set)', 'Linux', 1, 0, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (292, '2026-10-09', '(not set)', 'Japan', 'Tokyo', 'iOS', 1, 0, 1, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (293, '2026-10-09', 'Ashiya', 'Japan', 'Hyogo', 'Android', 0, 1, 26, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (294, '2026-10-09', 'Birmingham', 'United States', 'Alabama', 'Windows', 1, 0, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (295, '2026-10-09', 'Boardman', 'United States', 'Oregon', 'Windows', 1, 0, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (296, '2026-10-09', 'Council Bluffs', 'United States', 'Iowa', 'Linux', 1, 0, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (297, '2026-10-09', 'Glenview', 'United States', 'Illinois', 'Windows', 1, 0, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (298, '2026-10-09', 'Hirakata', 'Japan', 'Osaka', 'Windows', 1, 0, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (299, '2026-10-09', 'Nara', 'Japan', 'Nara', 'iOS', 1, 0, 7, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (300, '2026-10-09', 'Osaka', 'Japan', 'Osaka', 'Windows', 0, 1, 14, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (301, '2026-10-09', 'Sakai', 'Japan', 'Osaka', 'Windows', 1, 0, 6, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (302, '2026-10-09', 'Sakai', 'Japan', 'Osaka', 'iOS', 1, 1, 0, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (303, '2026-10-09', 'Yokohama', 'Japan', 'Kanagawa', 'Android', 0, 1, 4, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (304, '2026-10-10', 'Kawasaki', 'Japan', 'Kanagawa', 'Windows', 1, 0, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (305, '2026-10-10', 'Nagoya', 'Japan', 'Aichi', 'Windows', 1, 0, 12, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (306, '2026-10-10', 'Osaka', 'Japan', 'Osaka', 'iOS', 1, 2, 18, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (307, '2026-10-10', 'Saitama', 'Japan', 'Saitama', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (308, '2026-10-10', 'Setagaya City', 'Japan', 'Tokyo', 'iOS', 0, 1, 4, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (309, '2026-10-11', '(not set)', 'Japan', 'Tokyo', 'Android', 0, 1, 4, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (310, '2026-10-11', 'Chigasaki', 'Japan', 'Kanagawa', 'Android', 1, 0, 9, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (311, '2026-10-11', 'Yokkaichi', 'Japan', 'Mie', 'iOS', 0, 2, 1, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (312, '2026-10-12', 'Osaka', 'Japan', 'Osaka', 'iOS', 1, 1, 0, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (313, '2026-10-12', 'Oyama', 'Japan', 'Tochigi', 'iOS', 0, 2, 1, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (314, '2026-10-13', 'Jacksonville', 'United States', 'Florida', 'Windows', 1, 0, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (315, '2026-10-13', 'Minato City', 'Japan', 'Tokyo', 'Windows', 1, 0, 23, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (316, '2026-10-13', 'Nara', 'Japan', 'Nara', 'Android', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (317, '2026-10-13', 'Osaka', 'Japan', 'Osaka', 'Windows', 1, 2, 38, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (318, '2026-10-14', '(not set)', 'Japan', 'Tokyo', 'iOS', 0, 2, 4, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (319, '2026-10-14', 'Bengaluru', 'India', 'Karnataka', 'Windows', 0, 1, 22, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (320, '2026-10-14', 'Gose', 'Japan', 'Nara', 'Android', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (321, '2026-10-14', 'Kawachinagano', 'Japan', 'Osaka', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (322, '2026-10-15', '(not set)', 'Japan', 'Tokyo', 'Android', 1, 0, 6, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (323, '2026-10-15', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (324, '2026-10-15', 'Bengaluru', 'India', 'Karnataka', 'Windows', 0, 2, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (325, '2026-10-15', 'Bengaluru', 'India', 'Karnataka', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (326, '2026-10-15', 'Katsuragi', 'Japan', 'Nara', 'iOS', 1, 1, 0, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (327, '2026-10-15', 'Nara', 'Japan', 'Nara', 'Android', 1, 0, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (328, '2026-10-15', 'Osaka', 'Japan', 'Osaka', 'iOS', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (329, '2026-10-15', 'Wakayama', 'Japan', 'Wakayama', 'Android', 1, 0, 15, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (330, '2026-10-16', 'Bengaluru', 'India', 'Karnataka', 'Windows', 0, 1, 4, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (331, '2026-10-16', 'Gose', 'Japan', 'Nara', 'Windows', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (332, '2026-10-16', 'Nara', 'Japan', 'Nara', 'Android', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (333, '2026-10-17', 'Chiyoda City', 'Japan', 'Tokyo', 'Windows', 1, 0, 7, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (334, '2026-10-17', 'Fukuoka', 'Japan', 'Fukuoka', 'Android', 1, 1, 4, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (335, '2026-10-17', 'Kawanishi', 'Japan', 'Hyogo', 'Windows', 1, 0, 11, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (336, '2026-10-17', 'Kyoto', 'Japan', 'Kyoto', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (337, '2026-10-17', 'Osaka', 'Japan', 'Osaka', 'iOS', 0, 2, 1, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (338, '2026-10-18', 'Abiko', 'Japan', 'Chiba', 'iOS', 0, 2, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (339, '2026-10-18', 'Katsuura', 'Japan', 'Chiba', 'iOS', 0, 2, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (340, '2026-10-18', 'Kawanishi', 'Japan', 'Hyogo', 'Windows', 0, 1, 13, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (341, '2026-10-19', 'Kobe', 'Japan', 'Hyogo', 'Android', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (342, '2026-10-19', 'Osaka', 'Japan', 'Osaka', 'Android', 0, 1, 42, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (343, '2026-10-19', 'Osaka', 'Japan', 'Osaka', 'Windows', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (344, '2026-10-19', 'Shijonawate', 'Japan', 'Osaka', 'Android', 1, 0, 7, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (345, '2026-10-19', 'Shinjuku City', 'Japan', 'Tokyo', 'iOS', 0, 2, 5, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (346, '2026-10-19', 'Singapore', 'Singapore', '(not set)', 'Windows', 1, 0, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (347, '2026-10-20', 'Osaka', 'Japan', 'Osaka', 'Android', 0, 1, 13, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (348, '2026-10-20', 'Osaka', 'Japan', 'Osaka', 'Windows', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (349, '2026-10-20', 'Sagamihara', 'Japan', 'Kanagawa', 'Windows', 1, 0, 18, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (350, '2026-10-21', '(not set)', 'Japan', '(not set)', 'iOS', 1, 0, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (351, '2026-10-21', 'Hanno', 'Japan', 'Saitama', 'Windows', 1, 0, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (352, '2026-10-21', 'Minato City', 'Japan', 'Tokyo', 'Windows', 1, 0, 17, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (353, '2026-10-21', 'Nara', 'Japan', 'Nara', 'Android', 0, 2, 4, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (354, '2026-10-21', 'Osaka', 'Japan', 'Osaka', 'Windows', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (355, '2026-10-21', 'Tsu', 'Japan', 'Mie', 'Windows', 1, 0, 4, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (356, '2026-10-21', 'Yamatotakada', 'Japan', 'Nara', 'Android', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (357, '2026-10-22', '(not set)', 'Japan', '(not set)', 'iOS', 1, 0, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (358, '2026-10-22', '(not set)', 'Japan', 'Saitama', 'iOS', 1, 0, 4, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (359, '2026-10-22', '(not set)', 'Japan', 'Tokyo', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (360, '2026-10-22', 'Amagasaki', 'Japan', 'Hyogo', 'Windows', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (361, '2026-10-22', 'Bengaluru', 'India', 'Karnataka', 'Android', 2, 1, 13, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (362, '2026-10-22', 'Bengaluru', 'India', 'Karnataka', 'Macintosh', 0, 2, 4, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (363, '2026-10-22', 'Kashiba', 'Japan', 'Nara', 'Windows', 2, 0, 4, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (364, '2026-10-22', 'Nara', 'Japan', 'Nara', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (365, '2026-10-22', 'Osaka', 'Japan', 'Osaka', 'Windows', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (366, '2026-10-23', '(not set)', 'Japan', 'Tokyo', 'iOS', 0, 2, 5, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (367, '2026-10-23', 'Bengaluru', 'India', 'Karnataka', 'Macintosh', 0, 1, 18, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (368, '2026-10-23', 'Bengaluru', 'India', 'Karnataka', 'Windows', 0, 1, 10, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (369, '2026-10-23', 'Gose', 'Japan', 'Nara', 'Windows', 1, 0, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (370, '2026-10-23', 'Koto City', 'Japan', 'Tokyo', 'iOS', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (371, '2026-10-23', 'Nagoya', 'Japan', 'Aichi', 'iOS', 1, 0, 7, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (372, '2026-10-23', 'Osaka', 'Japan', 'Osaka', 'Windows', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (373, '2026-10-23', 'Osaka', 'Japan', 'Osaka', 'iOS', 1, 0, 8, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (374, '2026-10-24', 'Hiroshima', 'Japan', 'Hiroshima', 'Android', 1, 0, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (375, '2026-10-24', 'Komatsu', 'Japan', 'Ishikawa', 'Android', 0, 1, 3, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (376, '2026-10-24', 'Sakai', 'Japan', 'Osaka', 'Android', 1, 0, 16, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (377, '2026-10-24', 'Shibuya', 'Japan', 'Tokyo', 'iOS', 1, 0, 16, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (378, '2026-10-24', 'Shinjuku City', 'Japan', 'Tokyo', 'iOS', 0, 0, 15, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (379, '2026-10-26', '(not set)', 'Japan', 'Tokyo', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (380, '2026-10-26', 'Osaka', 'Japan', 'Osaka', 'iOS', 0, 2, 10, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (381, '2026-10-26', 'Wakayama', 'Japan', 'Wakayama', 'Windows', 1, 0, 6, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (382, '2026-10-27', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 2, 20, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (383, '2026-10-27', 'Gose', 'Japan', 'Nara', 'Windows', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (384, '2026-10-27', 'Hamamatsu', 'Japan', 'Shizuoka', 'Windows', 1, 0, 13, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (385, '2026-10-27', 'Osaka', 'Japan', 'Osaka', 'Macintosh', 1, 0, 6, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (386, '2026-10-27', 'Osaka', 'Japan', 'Osaka', 'Windows', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (387, '2026-10-28', '(not set)', 'Japan', 'Tokyo', 'iOS', 1, 0, 12, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (388, '2026-10-28', 'Bengaluru', 'India', 'Karnataka', 'Windows', 0, 1, 19, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (389, '2026-10-28', 'Inuyama', 'Japan', 'Aichi', 'iOS', 1, 1, 31, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (390, '2026-10-28', 'Koto City', 'Japan', 'Tokyo', 'iOS', 0, 2, 9, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (391, '2026-10-28', 'Nara', 'Japan', 'Nara', 'Android', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (392, '2026-10-28', 'Shinjuku City', 'Japan', 'Tokyo', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (393, '2026-10-28', 'Tsuyama', 'Japan', 'Okayama', 'iOS', 0, 2, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (394, '2026-10-29', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (395, '2026-10-29', 'Bengaluru', 'India', 'Karnataka', 'Macintosh', 0, 1, 6, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (396, '2026-10-29', 'Bengaluru', 'India', 'Karnataka', 'Windows', 0, 1, 8, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (397, '2026-10-29', 'Kitakyushu', 'Japan', 'Fukuoka', 'Windows', 1, 0, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (398, '2026-10-29', 'Kobe', 'Japan', 'Hyogo', 'Android', 0, 1, 10, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (399, '2026-10-29', 'Minato City', 'Japan', 'Tokyo', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (400, '2026-10-29', 'Nagasaki', 'Japan', 'Nagasaki', 'Windows', 1, 0, 25, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (401, '2026-10-30', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 2, 9, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (402, '2026-10-30', 'Bengaluru', 'India', 'Karnataka', 'Macintosh', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (403, '2026-10-30', 'Bengaluru', 'India', 'Karnataka', 'Windows', 0, 3, 4, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (404, '2026-10-30', 'Daringibadi', 'India', 'Odisha', 'iOS', 1, 0, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (405, '2026-10-30', 'Fukuoka', 'Japan', 'Fukuoka', 'Android', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (406, '2026-10-30', 'Nagoya', 'Japan', 'Aichi', 'Windows', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (407, '2026-10-30', 'Nagoya', 'Japan', 'Aichi', 'iOS', 0, 1, 13, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (408, '2026-10-30', 'Nara', 'Japan', 'Nara', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (409, '2026-10-30', 'Osaka', 'Japan', 'Osaka', 'iOS', 1, 2, 0, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (410, '2026-10-30', 'Saitama', 'Japan', 'Saitama', 'Android', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (411, '2026-10-30', 'Takatori', 'Japan', 'Nara', 'Android', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (412, '2026-10-31', 'Gose', 'Japan', 'Nara', 'Android', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (413, '2026-10-31', 'Kashiba', 'Japan', 'Nara', 'Android', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (414, '2026-10-31', 'Nara', 'Japan', 'Nara', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (415, '2026-10-31', 'Osaka', 'Japan', 'Osaka', 'Android', 0, 1, 2, '2026/10', '2026-11-04 10:34:33.395961');
INSERT INTO analytics.location_os_analytics VALUES (416, '2026-10-31', 'Osaka', 'Japan', 'Osaka', 'iOS', 1, 0, 10, '2026/10', '2026-11-04 10:34:33.395961');


--
-- TOC entry 3590 (class 0 OID 115395)
-- Dependencies: 244
-- Data for Name: monument_check_in; Type: TABLE DATA; Schema: analytics; Owner: superset
--

INSERT INTO analytics.monument_check_in VALUES (1, '市尾宮塚古墳', '2026-09-01', 3, '2026/09');
INSERT INTO analytics.monument_check_in VALUES (2, '光明寺', '2026-09-01', 8, '2026/09');
INSERT INTO analytics.monument_check_in VALUES (3, '安楽寺塔婆', '2026-09-01', 1, '2026/09');
INSERT INTO analytics.monument_check_in VALUES (4, '葛城高原自然つつじ園', '2026-09-01', 1, '2026/09');
INSERT INTO analytics.monument_check_in VALUES (5, '極楽寺', '2026-09-01', 4, '2026/09');
INSERT INTO analytics.monument_check_in VALUES (6, '御所まち', '2026-09-01', 2, '2026/09');
INSERT INTO analytics.monument_check_in VALUES (7, '駒形大重神社', '2026-09-01', 1, '2026/09');
INSERT INTO analytics.monument_check_in VALUES (8, '三光丸クスリ資料館', '2026-09-01', 1, '2026/09');
INSERT INTO analytics.monument_check_in VALUES (9, '六地蔵石仏', '2026-09-01', 2, '2026/09');
INSERT INTO analytics.monument_check_in VALUES (10, '金剛山', '2026-09-01', 1, '2026/09');
INSERT INTO analytics.monument_check_in VALUES (11, '御霊神社', '2026-09-01', 1, '2026/09');


--
-- TOC entry 3582 (class 0 OID 74198)
-- Dependencies: 220
-- Data for Name: monument_history; Type: TABLE DATA; Schema: analytics; Owner: superset
--

INSERT INTO analytics.monument_history VALUES (1, '條ウル神古墳', '2022-01-01', 13, '2022/01');
INSERT INTO analytics.monument_history VALUES (2, '條ウル神古墳', '2023-04-01', 3, '2023/04');
INSERT INTO analytics.monument_history VALUES (3, '條ウル神古墳', '2023-06-02', 2, '2023/06');
INSERT INTO analytics.monument_history VALUES (4, '條ウル神古墳', '2025-03-01', 3, '2025/03');
INSERT INTO analytics.monument_history VALUES (5, '御所市観光案内所', '2022-01-01', 6, '2022/01');
INSERT INTO analytics.monument_history VALUES (6, '御所市観光案内所', '2024-06-01', 1, '2024/06');
INSERT INTO analytics.monument_history VALUES (7, '日本武尊白鳥陵（御所市）', '2022-01-01', 3, '2022/01');
INSERT INTO analytics.monument_history VALUES (8, '日本武尊白鳥陵（御所市）', '2023-01-01', 1, '2023/01');
INSERT INTO analytics.monument_history VALUES (9, '日本武尊白鳥陵（御所市）', '2025-03-01', 3, '2025/03');
INSERT INTO analytics.monument_history VALUES (10, '御所まち', '2021-12-01', 2, '2021/12');
INSERT INTO analytics.monument_history VALUES (11, '御所まち', '2022-02-01', 1, '2022/02');
INSERT INTO analytics.monument_history VALUES (12, '御所まち', '2022-05-01', 2, '2022/05');
INSERT INTO analytics.monument_history VALUES (13, '水泥南古墳 (水泥蓮華文石棺古墳)', '2022-01-01', 1, '2022/01');
INSERT INTO analytics.monument_history VALUES (14, '吉祥草寺', '2022-01-01', 1, '2022/01');
INSERT INTO analytics.monument_history VALUES (15, '郵便名柄館', '2022-02-01', 1, '2022/02');
INSERT INTO analytics.monument_history VALUES (16, '郵便名柄館', '2022-11-01', 2, '2022/11');
INSERT INTO analytics.monument_history VALUES (17, '郵便名柄館', '2024-09-01', 5, '2024/09');
INSERT INTO analytics.monument_history VALUES (18, '郵便名柄館', '2025-06-01', 1, '2025/06');
INSERT INTO analytics.monument_history VALUES (19, '国民宿舎　葛城高原ロッジ', '2022-02-01', 1, '2022/02');
INSERT INTO analytics.monument_history VALUES (20, '六地蔵石仏', '2022-09-01', 6, '2022/09');
INSERT INTO analytics.monument_history VALUES (21, '六地蔵石仏', '2023-02-01', 5, '2023/02');
INSERT INTO analytics.monument_history VALUES (22, '六地蔵石仏', '2024-09-01', 19, '2024/09');
INSERT INTO analytics.monument_history VALUES (23, '葛城一言主神社', '2022-09-01', 3, '2022/09');
INSERT INTO analytics.monument_history VALUES (24, '葛城一言主神社', '2023-08-01', 1, '2023/08');
INSERT INTO analytics.monument_history VALUES (25, '葛城一言主神社', '2024-03-01', 1, '2024/03');
INSERT INTO analytics.monument_history VALUES (26, '葛城一言主神社', '2024-09-01', 6, '2024/09');
INSERT INTO analytics.monument_history VALUES (27, '葛城一言主神社', '2025-07-01', 1, '2025/07');
INSERT INTO analytics.monument_history VALUES (28, '九品寺（御所市）', '2022-09-01', 3, '2022/09');
INSERT INTO analytics.monument_history VALUES (29, '九品寺（御所市）', '2023-04-01', 1, '2023/04');
INSERT INTO analytics.monument_history VALUES (30, '九品寺（御所市）', '2024-03-01', 1, '2024/03');
INSERT INTO analytics.monument_history VALUES (31, '九品寺（御所市）', '2024-09-01', 8, '2024/09');
INSERT INTO analytics.monument_history VALUES (32, '中村家住宅（重要文化財）', '2022-11-01', 1, '2022/11');
INSERT INTO analytics.monument_history VALUES (33, '中村家住宅（重要文化財）', '2024-09-01', 5, '2024/09');
INSERT INTO analytics.monument_history VALUES (34, '長柄神社', '2022-11-01', 1, '2022/11');
INSERT INTO analytics.monument_history VALUES (35, '長柄神社', '2024-09-01', 5, '2024/09');
INSERT INTO analytics.monument_history VALUES (36, '鴨都波神社', '2022-12-01', 12, '2022/12');
INSERT INTO analytics.monument_history VALUES (37, '鴨都波神社', '2024-09-01', 1, '2024/09');
INSERT INTO analytics.monument_history VALUES (38, '鴨都波神社', '2025-03-01', 3, '2025/03');
INSERT INTO analytics.monument_history VALUES (39, '野口神社', '2022-12-01', 2, '2022/12');
INSERT INTO analytics.monument_history VALUES (40, '野口神社', '2025-03-01', 3, '2025/03');
INSERT INTO analytics.monument_history VALUES (41, 'さんろくのおうち', '2023-01-01', 2, '2023/01');
INSERT INTO analytics.monument_history VALUES (42, 'さんろくのおうち', '2023-12-01', 1, '2023/12');
INSERT INTO analytics.monument_history VALUES (43, '室宮山古墳', '2023-06-01', 5, '2023/06');
INSERT INTO analytics.monument_history VALUES (44, '室宮山古墳', '2025-03-01', 5, '2025/03');
INSERT INTO analytics.monument_history VALUES (45, '八幡神社（御所市室）/ 孝安天皇室秋津洲宮跡', '2023-06-01', 4, '2023/06');
INSERT INTO analytics.monument_history VALUES (46, '八幡神社（御所市室）/ 孝安天皇室秋津洲宮跡', '2025-03-01', 4, '2025/03');
INSERT INTO analytics.monument_history VALUES (47, '国見神社', '2023-06-01', 1, '2023/06');
INSERT INTO analytics.monument_history VALUES (48, '新宮山古墳', '2023-08-01', 15, '2023/08');
INSERT INTO analytics.monument_history VALUES (49, '安楽寺塔婆', '2023-08-01', 13, '2023/08');
INSERT INTO analytics.monument_history VALUES (50, '安楽寺', '2023-08-01', 11, '2023/08');
INSERT INTO analytics.monument_history VALUES (51, '御霊神社', '2023-08-01', 5, '2023/08');
INSERT INTO analytics.monument_history VALUES (52, '船宿寺', '2023-08-01', 1, '2023/08');
INSERT INTO analytics.monument_history VALUES (53, '天然温泉　かもきみの湯', '2023-08-01', 1, '2023/08');
INSERT INTO analytics.monument_history VALUES (54, '綏靖天皇葛城高丘宮跡', '2024-03-01', 1, '2024/03');
INSERT INTO analytics.monument_history VALUES (55, '綏靖天皇葛城高丘宮跡', '2024-09-01', 9, '2024/09');
INSERT INTO analytics.monument_history VALUES (56, '駒形大重神社', '2024-09-01', 11, '2024/09');
INSERT INTO analytics.monument_history VALUES (57, '住吉神社 (御所市南郷)', '2024-09-01', 7, '2024/09');
INSERT INTO analytics.monument_history VALUES (58, '高木神社', '2024-09-01', 5, '2024/09');
INSERT INTO analytics.monument_history VALUES (59, '極楽寺', '2024-09-01', 2, '2024/09');
INSERT INTO analytics.monument_history VALUES (60, '葛城の道歴史文化館', '2024-09-01', 1, '2024/09');
INSERT INTO analytics.monument_history VALUES (61, '孝安天皇陵', '2025-03-01', 4, '2025/03');
INSERT INTO analytics.monument_history VALUES (62, '寳國寺', '2025-03-01', 4, '2025/03');
INSERT INTO analytics.monument_history VALUES (63, '圓照寺（円照寺）', '2025-03-01', 3, '2025/03');
INSERT INTO analytics.monument_history VALUES (64, '恵比須神社 (御所市)', '2025-05-01', 1, '2025/05');
INSERT INTO analytics.monument_history VALUES (65, '高天彦神社', '2025-07-01', 1, '2025/07');
INSERT INTO analytics.monument_history VALUES (66, '高鴨神社', '2025-07-01', 1, '2025/07');
INSERT INTO analytics.monument_history VALUES (69, '巨勢寺塔跡', '2023-08-13', 1, '2023/08');
INSERT INTO analytics.monument_history VALUES (70, '八幡神社（御所市室）/ 孝安天皇室秋津洲宮跡', '2025-11-01', 14, '2025/11');
INSERT INTO analytics.monument_history VALUES (71, '鴨都波神社', '2025-11-01', 12, '2025/11');
INSERT INTO analytics.monument_history VALUES (72, '吉祥草寺', '2025-11-01', 10, '2025/11');
INSERT INTO analytics.monument_history VALUES (73, '室宮山古墳', '2025-11-01', 9, '2025/11');
INSERT INTO analytics.monument_history VALUES (74, '野口神社', '2025-11-01', 9, '2025/11');
INSERT INTO analytics.monument_history VALUES (75, '日本武尊白鳥陵（御所市）', '2025-11-01', 7, '2025/11');
INSERT INTO analytics.monument_history VALUES (76, '孝安天皇陵', '2025-11-01', 7, '2025/11');
INSERT INTO analytics.monument_history VALUES (78, '寳國寺', '2025-11-01', 5, '2025/11');
INSERT INTO analytics.monument_history VALUES (79, '條ウル神古墳', '2025-11-01', 5, '2025/11');
INSERT INTO analytics.monument_history VALUES (80, '圓照寺（円照寺）', '2025-11-01', 4, '2025/11');
INSERT INTO analytics.monument_history VALUES (88, '吉祥草寺', '2026-06-01', 6, '2026/06');
INSERT INTO analytics.monument_history VALUES (89, '船宿寺', '2026-06-01', 5, '2026/06');
INSERT INTO analytics.monument_history VALUES (90, '三光丸クスリ資料館', '2026-06-01', 5, '2026/06');
INSERT INTO analytics.monument_history VALUES (91, '川合八幡神社（御所市古瀬）', '2026-06-01', 4, '2026/06');
INSERT INTO analytics.monument_history VALUES (92, '葛城の道歴史文化館', '2026-06-01', 4, '2026/06');
INSERT INTO analytics.monument_history VALUES (93, '高鴨神社', '2026-06-01', 4, '2026/06');
INSERT INTO analytics.monument_history VALUES (94, '神武天皇社', '2026-06-01', 3, '2026/06');
INSERT INTO analytics.monument_history VALUES (95, '水平社博物館', '2026-06-01', 3, '2026/06');
INSERT INTO analytics.monument_history VALUES (96, '嗛間神社', '2026-06-01', 2, '2026/06');
INSERT INTO analytics.monument_history VALUES (97, '水泥北古墳 (水泥塚穴古墳)', '2026-06-01', 2, '2026/06');
INSERT INTO analytics.monument_history VALUES (98, '水泥南古墳 (水泥蓮華文石棺古墳)', '2026-06-01', 2, '2026/06');
INSERT INTO analytics.monument_history VALUES (99, '巨勢寺塔跡', '2026-06-01', 2, '2026/06');
INSERT INTO analytics.monument_history VALUES (100, '正覚寺', '2026-06-01', 2, '2026/06');
INSERT INTO analytics.monument_history VALUES (101, '三光丸クスリ資料館', '2026-07-01', 1, '2026/07');
INSERT INTO analytics.monument_history VALUES (102, '葛城の道歴史文化館', '2026-07-01', 1, '2026/07');
INSERT INTO analytics.monument_history VALUES (103, '葛城一言主神社', '2026-07-01', 1, '2026/07');
INSERT INTO analytics.monument_history VALUES (104, '土蜘蛛塚', '2026-07-01', 1, '2026/07');
INSERT INTO analytics.monument_history VALUES (105, '高天彦神社', '2026-07-01', 1, '2026/07');


--
-- TOC entry 3584 (class 0 OID 74204)
-- Dependencies: 222
-- Data for Name: os_counts; Type: TABLE DATA; Schema: analytics; Owner: superset
--

INSERT INTO analytics.os_counts VALUES (489, '2021-12-01', '21/12', 'Android', 56, '2021/12');
INSERT INTO analytics.os_counts VALUES (490, '2022-01-01', '22/01', 'Android', 54, '2022/01');
INSERT INTO analytics.os_counts VALUES (491, '2022-02-01', '22/02', 'Android', 21, '2022/02');
INSERT INTO analytics.os_counts VALUES (492, '2022-03-01', '22/03', 'Android', 5, '2022/03');
INSERT INTO analytics.os_counts VALUES (493, '2022-04-01', '22/04', 'Android', 5, '2022/04');
INSERT INTO analytics.os_counts VALUES (494, '2022-05-01', '22/05', 'Android', 12, '2022/05');
INSERT INTO analytics.os_counts VALUES (495, '2022-06-01', '22/06', 'Android', 2, '2022/06');
INSERT INTO analytics.os_counts VALUES (496, '2022-07-01', '22/07', 'Android', 9, '2022/07');
INSERT INTO analytics.os_counts VALUES (497, '2022-08-01', '22/08', 'Android', 2, '2022/08');
INSERT INTO analytics.os_counts VALUES (498, '2022-09-01', '22/09', 'Android', 6, '2022/09');
INSERT INTO analytics.os_counts VALUES (499, '2022-10-01', '22/10', 'Android', 0, '2022/10');
INSERT INTO analytics.os_counts VALUES (500, '2022-11-01', '22/11', 'Android', 1, '2022/11');
INSERT INTO analytics.os_counts VALUES (501, '2022-12-01', '22/12', 'Android', 4, '2022/12');
INSERT INTO analytics.os_counts VALUES (502, '2023-01-01', '23/01', 'Android', 0, '2023/01');
INSERT INTO analytics.os_counts VALUES (503, '2023-02-01', '23/02', 'Android', 9, '2023/02');
INSERT INTO analytics.os_counts VALUES (504, '2023-03-01', '23/03', 'Android', 2, '2023/03');
INSERT INTO analytics.os_counts VALUES (505, '2023-04-01', '23/04', 'Android', 18, '2023/04');
INSERT INTO analytics.os_counts VALUES (506, '2023-05-01', '23/05', 'Android', 20, '2023/05');
INSERT INTO analytics.os_counts VALUES (507, '2023-06-01', '23/06', 'Android', 0, '2023/06');
INSERT INTO analytics.os_counts VALUES (557, '2023-12-01', '23/12', 'iPhone', 15, '2023/12');
INSERT INTO analytics.os_counts VALUES (558, '2024-01-01', '24/01', 'iPhone', 1, '2024/01');
INSERT INTO analytics.os_counts VALUES (559, '2024-02-01', '24/02', 'iPhone', 15, '2024/02');
INSERT INTO analytics.os_counts VALUES (560, '2024-03-01', '24/03', 'iPhone', 29, '2024/03');
INSERT INTO analytics.os_counts VALUES (561, '2024-04-01', '24/04', 'iPhone', 19, '2024/04');
INSERT INTO analytics.os_counts VALUES (562, '2024-05-01', '24/05', 'iPhone', 14, '2024/05');
INSERT INTO analytics.os_counts VALUES (563, '2024-06-01', '24/06', 'iPhone', 14, '2024/06');
INSERT INTO analytics.os_counts VALUES (564, '2024-07-01', '24/07', 'iPhone', 22, '2024/07');
INSERT INTO analytics.os_counts VALUES (565, '2024-08-01', '24/08', 'iPhone', 17, '2024/08');
INSERT INTO analytics.os_counts VALUES (566, '2024-09-01', '24/09', 'iPhone', 11, '2024/09');
INSERT INTO analytics.os_counts VALUES (567, '2024-10-01', '24/10', 'iPhone', 16, '2024/10');
INSERT INTO analytics.os_counts VALUES (568, '2024-11-01', '24/11', 'iPhone', 13, '2024/11');
INSERT INTO analytics.os_counts VALUES (569, '2024-12-01', '24/12', 'iPhone', 8, '2024/12');
INSERT INTO analytics.os_counts VALUES (570, '2025-01-01', '25/01', 'iPhone', 9, '2025/01');
INSERT INTO analytics.os_counts VALUES (571, '2025-02-01', '25/02', 'iPhone', 14, '2025/02');
INSERT INTO analytics.os_counts VALUES (572, '2025-03-01', '25/03', 'iPhone', 12, '2025/03');
INSERT INTO analytics.os_counts VALUES (573, '2025-04-01', '25/04', 'iPhone', 6, '2025/04');
INSERT INTO analytics.os_counts VALUES (574, '2025-05-01', '25/05', 'iPhone', 17, '2025/05');
INSERT INTO analytics.os_counts VALUES (575, '2025-06-01', '25/06', 'iPhone', 17, '2025/06');
INSERT INTO analytics.os_counts VALUES (576, '2025-07-01', '25/07', 'iPhone', 8, '2025/07');
INSERT INTO analytics.os_counts VALUES (577, '2025-08-01', '25/08', 'iPhone', 16, '2025/08');
INSERT INTO analytics.os_counts VALUES (578, '2025-08-01', '25/08', 'Android', 0, '2025/08');
INSERT INTO analytics.os_counts VALUES (508, '2023-07-01', '23/07', 'Android', 15, '2023/07');
INSERT INTO analytics.os_counts VALUES (509, '2023-08-01', '23/08', 'Android', 0, '2023/08');
INSERT INTO analytics.os_counts VALUES (510, '2023-09-01', '23/09', 'Android', 7, '2023/09');
INSERT INTO analytics.os_counts VALUES (511, '2023-10-01', '23/10', 'Android', 10, '2023/10');
INSERT INTO analytics.os_counts VALUES (512, '2023-11-01', '23/11', 'Android', 13, '2023/11');
INSERT INTO analytics.os_counts VALUES (513, '2023-12-01', '23/12', 'Android', 3, '2023/12');
INSERT INTO analytics.os_counts VALUES (514, '2024-01-01', '24/01', 'Android', 8, '2024/01');
INSERT INTO analytics.os_counts VALUES (515, '2024-02-01', '24/02', 'Android', 0, '2024/02');
INSERT INTO analytics.os_counts VALUES (516, '2024-03-01', '24/03', 'Android', 2, '2024/03');
INSERT INTO analytics.os_counts VALUES (517, '2024-04-01', '24/04', 'Android', 5, '2024/04');
INSERT INTO analytics.os_counts VALUES (518, '2024-05-01', '24/05', 'Android', 2, '2024/05');
INSERT INTO analytics.os_counts VALUES (519, '2024-06-01', '24/06', 'Android', 0, '2024/06');
INSERT INTO analytics.os_counts VALUES (520, '2024-07-01', '24/07', 'Android', 12, '2024/07');
INSERT INTO analytics.os_counts VALUES (521, '2024-08-01', '24/08', 'Android', 7, '2024/08');
INSERT INTO analytics.os_counts VALUES (522, '2024-09-01', '24/09', 'Android', 13, '2024/09');
INSERT INTO analytics.os_counts VALUES (523, '2024-10-01', '24/10', 'Android', 2, '2024/10');
INSERT INTO analytics.os_counts VALUES (524, '2024-11-01', '24/11', 'Android', 3, '2024/11');
INSERT INTO analytics.os_counts VALUES (525, '2024-12-01', '24/12', 'Android', 1, '2024/12');
INSERT INTO analytics.os_counts VALUES (526, '2025-01-01', '25/01', 'Android', 11, '2025/01');
INSERT INTO analytics.os_counts VALUES (527, '2025-02-01', '25/02', 'Android', 2, '2025/02');
INSERT INTO analytics.os_counts VALUES (528, '2025-03-01', '25/03', 'Android', 3, '2025/03');
INSERT INTO analytics.os_counts VALUES (529, '2025-04-01', '25/04', 'Android', 2, '2025/04');
INSERT INTO analytics.os_counts VALUES (530, '2025-05-01', '25/05', 'Android', 11, '2025/05');
INSERT INTO analytics.os_counts VALUES (531, '2025-06-01', '25/06', 'Android', 0, '2025/06');
INSERT INTO analytics.os_counts VALUES (532, '2025-07-01', '25/07', 'Android', 6, '2025/07');
INSERT INTO analytics.os_counts VALUES (533, '2021-12-01', '21/12', 'iPhone', 61, '2021/12');
INSERT INTO analytics.os_counts VALUES (534, '2022-01-01', '22/01', 'iPhone', 122, '2022/01');
INSERT INTO analytics.os_counts VALUES (535, '2022-02-01', '22/02', 'iPhone', 35, '2022/02');
INSERT INTO analytics.os_counts VALUES (536, '2022-03-01', '22/03', 'iPhone', 15, '2022/03');
INSERT INTO analytics.os_counts VALUES (537, '2022-04-01', '22/04', 'iPhone', 19, '2022/04');
INSERT INTO analytics.os_counts VALUES (538, '2022-05-01', '22/05', 'iPhone', 20, '2022/05');
INSERT INTO analytics.os_counts VALUES (539, '2022-06-01', '22/06', 'iPhone', 20, '2022/06');
INSERT INTO analytics.os_counts VALUES (540, '2022-07-01', '22/07', 'iPhone', 7, '2022/07');
INSERT INTO analytics.os_counts VALUES (541, '2022-08-01', '22/08', 'iPhone', 9, '2022/08');
INSERT INTO analytics.os_counts VALUES (542, '2022-09-01', '22/09', 'iPhone', 22, '2022/09');
INSERT INTO analytics.os_counts VALUES (543, '2022-10-01', '22/10', 'iPhone', 22, '2022/10');
INSERT INTO analytics.os_counts VALUES (544, '2022-11-01', '22/11', 'iPhone', 14, '2022/11');
INSERT INTO analytics.os_counts VALUES (545, '2022-12-01', '22/12', 'iPhone', 13, '2022/12');
INSERT INTO analytics.os_counts VALUES (546, '2023-01-01', '23/01', 'iPhone', 20, '2023/01');
INSERT INTO analytics.os_counts VALUES (547, '2023-02-01', '23/02', 'iPhone', 21, '2023/02');
INSERT INTO analytics.os_counts VALUES (548, '2023-03-01', '23/03', 'iPhone', 25, '2023/03');
INSERT INTO analytics.os_counts VALUES (549, '2023-04-01', '23/04', 'iPhone', 20, '2023/04');
INSERT INTO analytics.os_counts VALUES (550, '2023-05-01', '23/05', 'iPhone', 8, '2023/05');
INSERT INTO analytics.os_counts VALUES (551, '2023-06-01', '23/06', 'iPhone', 17, '2023/06');
INSERT INTO analytics.os_counts VALUES (552, '2023-07-01', '23/07', 'iPhone', 8, '2023/07');
INSERT INTO analytics.os_counts VALUES (553, '2023-08-01', '23/08', 'iPhone', 14, '2023/08');
INSERT INTO analytics.os_counts VALUES (554, '2023-09-01', '23/09', 'iPhone', 10, '2023/09');
INSERT INTO analytics.os_counts VALUES (555, '2023-10-01', '23/10', 'iPhone', 20, '2023/10');
INSERT INTO analytics.os_counts VALUES (556, '2023-11-01', '23/11', 'iPhone', 20, '2023/11');
INSERT INTO analytics.os_counts VALUES (590, '2025-12-01', '25/12', 'iPhone', 12, '2025/12');
INSERT INTO analytics.os_counts VALUES (591, '2025-12-01', '25/12', 'Android', 1, '2025/12');
INSERT INTO analytics.os_counts VALUES (580, '2025-09-01', '25/09', 'Android', 0, '2025/09');
INSERT INTO analytics.os_counts VALUES (595, '2026-02-01', '26/02', 'iPhone', 8, '2026/02');
INSERT INTO analytics.os_counts VALUES (585, '2025-09-01', '25/09', 'iPhone', 10, '2025/09');
INSERT INTO analytics.os_counts VALUES (586, '2025-10-01', '25/10', 'iPhone', 6, '2025/10');
INSERT INTO analytics.os_counts VALUES (587, '2025-10-01', '25/10', 'Android', 4, '2025/10');
INSERT INTO analytics.os_counts VALUES (588, '2025-11-01', '25/11', 'Android', 2, '2025/11');
INSERT INTO analytics.os_counts VALUES (589, '2025-11-01', '25/11', 'iPhone', 10, '2025/11');
INSERT INTO analytics.os_counts VALUES (596, '2026-03-01', '26/03', 'Android', 7, '2026/03');
INSERT INTO analytics.os_counts VALUES (592, '2026-01-01', '26/01', 'iPhone', 10, '2026/01');
INSERT INTO analytics.os_counts VALUES (593, '2026-01-01', '26/01', 'Android', 9, '2026/01');
INSERT INTO analytics.os_counts VALUES (594, '2026-02-01', '26/02', 'Android', 3, '2026/02');
INSERT INTO analytics.os_counts VALUES (597, '2026-03-01', '01/03', 'iPhone', 9, '2026/03');
INSERT INTO analytics.os_counts VALUES (598, '2026-04-01', '26/04', 'Android', 8, '2026/04');
INSERT INTO analytics.os_counts VALUES (599, '2026-04-01', '26/04', 'iPhone', 4, '2026/04');
INSERT INTO analytics.os_counts VALUES (600, '2026-05-01', '26/05', 'Android', 2, '2026/05');
INSERT INTO analytics.os_counts VALUES (601, '2026-05-01', '26/05', 'iPhone', 15, '2026/05');
INSERT INTO analytics.os_counts VALUES (602, '2026-06-01', '26/06', 'iPhone', 6, '2026/06');
INSERT INTO analytics.os_counts VALUES (603, '2026-06-01', '26/06', 'Android', 2, '2026/06');
INSERT INTO analytics.os_counts VALUES (604, '2026-07-01', '26/07', 'iPhone', 1, '2026/07');
INSERT INTO analytics.os_counts VALUES (605, '2026-07-01', '26/07', 'Android', 2, '2026/07');


--
-- TOC entry 3586 (class 0 OID 74211)
-- Dependencies: 224
-- Data for Name: 最新ログイン情報; Type: TABLE DATA; Schema: analytics; Owner: superset
--

INSERT INTO analytics."最新ログイン情報" VALUES (1, 'ゴーゼユーザー', '気にしないで', 'IN', '0-10', 'zbmtn48yfs@privaterelay.appleid.com', 'iOS', '2021-12-09 16:33:00', '2021/12');
INSERT INTO analytics."最新ログイン情報" VALUES (2, 'ゴーゼユーザー', '気にしないで', 'US', '0-10', 'h9prn2mwjx@privaterelay.appleid.com', 'iOS', '2021-12-09 23:41:00', '2021/12');
INSERT INTO analytics."最新ログイン情報" VALUES (3, 'Kiyoshi Shiraishi', '男性', 'JP', '60-70', 'kshiraishi777@gmail.com', 'android', '2021-12-13 11:53:00', '2021/12');
INSERT INTO analytics."最新ログイン情報" VALUES (4, 'test2 iseki', '気にしないで', 'JP', '60-70', 'naraisekitest02@gmail.com', 'android', '2021-12-13 11:56:00', '2021/12');
INSERT INTO analytics."最新ログイン情報" VALUES (5, '染好', '気にしないで', 'JP', '40-50', 'kobakoba164@gmail.com', 'android', '2021-12-14 12:08:00', '2021/12');
INSERT INTO analytics."最新ログイン情報" VALUES (6, '西村俊伸', '男性', 'JP', '50-60', 't.n.ryouke@gmail.com', 'android', '2021-12-15 13:41:00', '2021/12');
INSERT INTO analytics."最新ログイン情報" VALUES (7, '三井秀樹', '男性', 'JP', '50-60', 'hideki3410912@gmail.com', 'android', '2021-12-16 05:21:00', '2021/12');
INSERT INTO analytics."最新ログイン情報" VALUES (8, 'tdplay global5', '気にしないで', 'US', '10-20', 'tdplayglobal5@gmail.com', 'android', '2021-12-19 13:09:00', '2021/12');
INSERT INTO analytics."最新ログイン情報" VALUES (9, 'test1 iseki', '気にしないで', 'JP', '50-60', 'naraisekitest01@gmail.com', 'android', '2021-12-21 04:57:00', '2021/12');
INSERT INTO analytics."最新ログイン情報" VALUES (10, 'Narendra', '気にしないで', 'IN', '40-50', 'nrnkmr@yahoo.com', 'iOS', '2021-12-22 09:40:00', '2021/12');
INSERT INTO analytics."最新ログイン情報" VALUES (11, '前原大輝', '気にしないで', 'JP', '20-30', 'gose.kanko.maehara@gmail.com', 'iOS', '2022-01-06 09:53:00', '2022/01');
INSERT INTO analytics."最新ログイン情報" VALUES (12, 'あい', '気にしないで', 'JP', '10-20', 'ttttt.a0527@gmail.com', 'android', '2022-01-06 09:54:00', '2022/01');
INSERT INTO analytics."最新ログイン情報" VALUES (13, '米田直文', '男性', 'JP', '70-80', 'okomeyasan.komeda3552@gmail.com', 'android', '2022-01-12 20:46:00', '2022/01');
INSERT INTO analytics."最新ログイン情報" VALUES (14, '永原隆嗣', '男性', 'JP', '70-80', 'nagahara@ndr.co.jp', 'android', '2022-01-15 10:20:00', '2022/01');
INSERT INTO analytics."最新ログイン情報" VALUES (15, '雄太井上', '気にしないで', 'JP', '20-30', 'bf7hqmpwkr@privaterelay.appleid.com', 'iOS', '2022-01-28 16:06:00', '2022/01');
INSERT INTO analytics."最新ログイン情報" VALUES (16, '西吉亮', '男性', 'JP', '30-40', 'nishi.yoshiaki@gmail.com', 'android', '2022-02-03 05:57:00', '2022/02');
INSERT INTO analytics."最新ログイン情報" VALUES (17, '八彦鍜治田', '気にしないで', 'JP', '20-30', 'hbdvgb2vkj@privaterelay.appleid.com', 'iOS', '2022-02-10 10:32:00', '2022/02');
INSERT INTO analytics."最新ログイン情報" VALUES (18, 'mat', '気にしないで', 'JP', '50-60', 'genkotsu999@gmail.com', 'android', '2022-02-11 22:06:00', '2022/02');
INSERT INTO analytics."最新ログイン情報" VALUES (19, 'Sumire 08', '気にしないで', 'JP', '40-50', 'fuji.sumi.re.0328.hachi@gmail.com', 'android', '2022-02-23 20:11:00', '2022/02');
INSERT INTO analytics."最新ログイン情報" VALUES (20, '飯田雅継', '男性', 'JP', '40-50', 'mi.250426.hanshin.bs@gmail.com', 'android', '2022-04-01 16:38:00', '2022/04');
INSERT INTO analytics."最新ログイン情報" VALUES (21, '唯志上内', '気にしないで', 'JP', '20-30', 'kaze1217@me.com', 'iOS', '2022-04-02 04:29:00', '2022/04');
INSERT INTO analytics."最新ログイン情報" VALUES (22, 'hiro', '気にしないで', 'JP', '20-30', 'rui.25.hiro@gmail.com', 'android', '2022-04-20 11:56:00', '2022/04');
INSERT INTO analytics."最新ログイン情報" VALUES (23, 'Naren Varrun', '気にしないで', 'JP', '10-20', 'balajinaren2@gmail.com', 'android', '2022-05-04 18:23:00', '2022/05');
INSERT INTO analytics."最新ログイン情報" VALUES (24, '沢田裕治', '男性', 'JP', '60-70', 'yuji88237136@gmail.com', 'android', '2022-05-04 18:23:00', '2022/05');
INSERT INTO analytics."最新ログイン情報" VALUES (25, 'test', '気にしないで', 'JP', '10-20', 'gosepro@mailinator.com', 'android', '2022-06-22 18:20:00', '2022/06');
INSERT INTO analytics."最新ログイン情報" VALUES (26, 'Rem 42', '気にしないで', 'JP', '10-20', 'testrem42@gmail.com', 'android', '2022-06-22 18:22:00', '2022/06');
INSERT INTO analytics."最新ログイン情報" VALUES (27, 'test', '気にしないで', 'JP', '10-20', 'test@mailinator.com', 'android', '2022-06-22 18:36:00', '2022/06');
INSERT INTO analytics."最新ログイン情報" VALUES (28, 'kavya', '気にしないで', 'JP', '10-20', 'test1@mailinator.com', 'android', '2022-06-22 18:41:00', '2022/06');
INSERT INTO analytics."最新ログイン情報" VALUES (29, 'AppleJohn', '気にしないで', 'JP', '20-30', '4qbzddkd2t@privaterelay.appleid.com', 'iOS', '2022-06-23 17:34:00', '2022/06');
INSERT INTO analytics."最新ログイン情報" VALUES (30, 'AppleJohn', '気にしないで', 'JP', '20-30', '4qbzddkd2t@privaterelay.appleid.com', 'iOS', '2022-06-24 13:09:00', '2022/06');
INSERT INTO analytics."最新ログイン情報" VALUES (31, 'AppleJohn', '気にしないで', 'JP', '20-30', '4qbzddkd2t@privaterelay.appleid.com', 'iOS', '2022-06-25 12:15:00', '2022/06');
INSERT INTO analytics."最新ログイン情報" VALUES (32, 'sowdammal D', '気にしないで', 'JP', '10-20', 'sowdammal@gmail.com', 'android', '2022-07-14 21:09:00', '2022/07');
INSERT INTO analytics."最新ログイン情報" VALUES (33, '将広安部', '気にしないで', 'JP', '20-30', '4yjq8kzg72@privaterelay.appleid.com', 'iOS', '2022-07-28 12:31:00', '2022/07');
INSERT INTO analytics."最新ログイン情報" VALUES (34, '恵里子山中', '気にしないで', 'JP', '20-30', 't65ntk5psh@privaterelay.appleid.com', 'iOS', '2022-09-07 21:45:00', '2022/09');
INSERT INTO analytics."最新ログイン情報" VALUES (35, '小椋恵美子', '女性', 'JP', '60-70', 'emiko.ogura0825371962@gmail.com', 'android', '2022-09-24 12:56:00', '2022/09');
INSERT INTO analytics."最新ログイン情報" VALUES (36, 'Marcos Rios', '男性', 'No Input', '30-40', 'marcosrios.10760@gmail.com', 'android', '2022-09-29 18:29:00', '2022/09');
INSERT INTO analytics."最新ログイン情報" VALUES (37, '吉村新', '気にしないで', 'No Input', 'No Input', 'gpshinyoshi@gmail.com', 'android', '2022-10-09 06:15:00', '2022/10');
INSERT INTO analytics."最新ログイン情報" VALUES (38, 'Israel Pereira da silva', '気にしないで', 'No Input', 'No Input', 'israelpereiradasilva12@gmail.com', 'android', '2022-11-13 01:42:00', '2022/11');
INSERT INTO analytics."最新ログイン情報" VALUES (39, 'ゴーゼユーザー', '気にしないで', 'No Input', 'No Input', 'naoko.okuoka@gmail.com', 'iOS', '2022-11-27 06:40:00', '2022/11');
INSERT INTO analytics."最新ログイン情報" VALUES (40, '井元末光', '気にしないで', 'JP', '60-70', 'moguangjingyuan@gmail.com', 'android', '2022-11-28 09:58:00', '2022/11');
INSERT INTO analytics."最新ログイン情報" VALUES (41, 'ゴーゼユーザー', '気にしないで', 'No Input', 'No Input', '9sj8vt8rgv@privaterelay.appleid.com', 'iOS', '2022-12-27 15:29:00', '2022/12');
INSERT INTO analytics."最新ログイン情報" VALUES (42, 'Nuage Laboratoire', '気にしないで', 'AL', 'No Input', 'h3srdgk2bbhefpx4ko6c5badk4-00@cloudtestlabaccounts.com', 'android', '2023-02-18 21:25:00', '2023/02');
INSERT INTO analytics."最新ログイン情報" VALUES (43, 'Nuage Laboratoire', '気にしないで', 'AL', 'No Input', 'h3srdgk2bbhefpx4ko6c5badk4-00@cloudtestlabaccounts.com', 'android', '2023-02-18 21:27:00', '2023/02');
INSERT INTO analytics."最新ログイン情報" VALUES (44, 'Y H', '男性', 'JP', '30-40', 'yama.hironari.0723@gmail.com', 'android', '2023-02-21 04:22:00', '2023/02');
INSERT INTO analytics."最新ログイン情報" VALUES (45, 'text', '女性', 'No Input', '70-80', 'carmenlawrence.93523@gmail.com', 'android', '2023-04-17 19:19:00', '2023/04');
INSERT INTO analytics."最新ログイン情報" VALUES (46, '小嶋秀敏', '気にしないで', 'No Input', 'No Input', 'khide.8186@gmail.com', 'android', '2023-05-05 07:43:00', '2023/05');
INSERT INTO analytics."最新ログイン情報" VALUES (47, '勝井康晴', '気にしないで', 'No Input', 'No Input', 'doukanjyou@gmail.com', 'android', '2023-05-06 05:33:00', '2023/05');
INSERT INTO analytics."最新ログイン情報" VALUES (48, '山田魚山', '気にしないで', 'No Input', 'No Input', 'mahoroba@aol.com', 'android', '2023-05-08 13:06:00', '2023/05');
INSERT INTO analytics."最新ログイン情報" VALUES (49, '熊野磯一', '気にしないで', 'No Input', 'No Input', 'ikb48k2088@yahoo.co.jp', 'android', '2023-05-09 16:14:00', '2023/05');
INSERT INTO analytics."最新ログイン情報" VALUES (50, '駒井淳良', '気にしないで', 'No Input', 'No Input', 'pig.mon.atsu@gmail.com', 'android', '2023-05-17 11:54:00', '2023/05');
INSERT INTO analytics."最新ログイン情報" VALUES (51, 'nxsuechan suefuji', '男性', 'No Input', '70-80', 'nxsuechan@gmail.com', 'android', '2023-05-19 11:13:00', '2023/05');
INSERT INTO analytics."最新ログイン情報" VALUES (52, '辰也熊谷', '気にしないで', 'No Input', 'No Input', '557mqppcn4@privaterelay.appleid.com', 'iOS', '2023-06-25 17:08:00', '2023/06');
INSERT INTO analytics."最新ログイン情報" VALUES (53, 'ほか', '気にしないで', 'No Input', 'No Input', '4rrwntcqc9@privaterelay.appleid.com', 'iOS', '2023-06-26 05:12:00', '2023/06');
INSERT INTO analytics."最新ログイン情報" VALUES (54, '聖也押部', '気にしないで', 'No Input', 'No Input', 'k867jf2fk5@privaterelay.appleid.com', 'iOS', '2023-08-11 04:24:00', '2023/08');
INSERT INTO analytics."最新ログイン情報" VALUES (55, 'おしべなおや', '気にしないで', 'No Input', 'No Input', 'naoyaoshibe@gmail.com', 'android', '2023-08-13 07:58:00', '2023/08');
INSERT INTO analytics."最新ログイン情報" VALUES (56, '千鶴子北村', '気にしないで', 'No Input', 'No Input', 'pfd9b72twr@privaterelay.appleid.com', 'iOS', '2023-09-08 21:07:00', '2023/09');
INSERT INTO analytics."最新ログイン情報" VALUES (57, 'FrederickCapulong', '気にしないで', 'No Input', 'No Input', 'swj6j5rzkd@privaterelay.appleid.com', 'iOS', '2023-09-13 11:57:00', '2023/09');
INSERT INTO analytics."最新ログイン情報" VALUES (58, 'text', '気にしないで', 'No Input', '60-70', 'dustinwilkerson.56947@gmail.com', 'android', '2023-09-22 15:41:00', '2023/09');
INSERT INTO analytics."最新ログイン情報" VALUES (59, '雅人宮﨑', '気にしないで', 'No Input', 'No Input', 'sgr1216masa@icloud.com', 'iOS', '2023-10-03 12:55:00', '2023/10');
INSERT INTO analytics."最新ログイン情報" VALUES (60, '拓宏濱口', '気にしないで', 'No Input', 'No Input', 'jxm5v6dbzf@privaterelay.appleid.com', 'iOS', '2023-12-17 14:34:00', '2023/12');
INSERT INTO analytics."最新ログイン情報" VALUES (61, 'GeorgeGreen', '気にしないで', 'No Input', 'No Input', '9wmhstch8x@privaterelay.appleid.com', 'iOS', '2023-12-31 04:07:00', '2023/12');
INSERT INTO analytics."最新ログイン情報" VALUES (62, 'AngieRaxter', '気にしないで', 'No Input', 'No Input', '5v96nh9bbp@privaterelay.appleid.com', 'iOS', '2024-01-13 09:54:00', '2024/01');
INSERT INTO analytics."最新ログイン情報" VALUES (63, 'Ryohei Uchida', '気にしないで', 'No Input', 'No Input', 'fusataki@gmail.com', 'android', '2024-02-05 11:51:00', '2024/02');
INSERT INTO analytics."最新ログイン情報" VALUES (64, 'ゆかり', '気にしないで', 'No Input', 'No Input', 'kayoko.0306.55@gmail.com', 'android', '2024-03-03 08:22:00', '2024/03');
INSERT INTO analytics."最新ログイン情報" VALUES (65, 'fumio nishiyama', '気にしないで', 'No Input', 'No Input', 'amadeusu234@gmail.com', 'android', '2024-04-01 11:48:00', '2024/04');
INSERT INTO analytics."最新ログイン情報" VALUES (66, 'パンダ大好きポッさん（パンダ大好きポッさん）', '男性', 'No Input', '60-70', 'massan1029@gmail.com', 'android', '2024-04-12 09:02:00', '2024/04');
INSERT INTO analytics."最新ログイン情報" VALUES (67, 'うてみほ', '気にしないで', 'No Input', '60-70', 'biyoshim@gmail.com', 'android', '2024-04-21 06:07:00', '2024/04');
INSERT INTO analytics."最新ログイン情報" VALUES (68, 'Nuage Laboratoire', '気にしないで', 'AL', 'No Input', 'h3srdgk2bbhefpx4ko6c5badk4-00@cloudtestlabaccounts.com', 'android', '2024-05-18 04:22:00', '2024/05');
INSERT INTO analytics."最新ログイン情報" VALUES (69, '京太郎湯川', '気にしないで', 'No Input', 'No Input', 'kyotaro.yukawa@ezweb.ne.jp', 'iOS', '2024-07-02 17:18:00', '2024/07');
INSERT INTO analytics."最新ログイン情報" VALUES (70, 'Kiyoshi Shiraishi', '気にしないで', 'US', '60-70', 'kshiraishi777@gmail.com', 'android', '2024-08-02 06:14:00', '2024/08');
INSERT INTO analytics."最新ログイン情報" VALUES (71, 'ゆかり', '気にしないで', 'No Input', 'No Input', 'kayoko.0306.55@gmail.com', 'android', '2024-08-03 07:30:00', '2024/08');
INSERT INTO analytics."最新ログイン情報" VALUES (72, '野村栄二', '気にしないで', 'No Input', 'No Input', 'nomuhyonta@gmail.com', 'android', '2024-09-23 04:07:00', '2024/09');
INSERT INTO analytics."最新ログイン情報" VALUES (73, '良子細川', '気にしないで', 'No Input', 'No Input', 'g5mpv5jt2r@privaterelay.appleid.com', 'iOS', '2024-09-23 04:21:00', '2024/09');
INSERT INTO analytics."最新ログイン情報" VALUES (74, 'S T', '気にしないで', 'No Input', 'No Input', 'saki.02150403@gmail.com', 'android', '2024-09-23 04:22:00', '2024/09');
INSERT INTO analytics."最新ログイン情報" VALUES (75, '三井秀樹', '男性', 'JP', '50-60', 'hideki3410912@gmail.com', 'android', '2024-09-23 04:31:00', '2024/09');
INSERT INTO analytics."最新ログイン情報" VALUES (76, '木村実治', '気にしないで', 'No Input', '60-70', 'carasu501501@gmail.com', 'android', '2024-10-05 19:00:00', '2024/10');
INSERT INTO analytics."最新ログイン情報" VALUES (77, '野条勝彦', '気にしないで', 'No Input', 'No Input', 'noji.dora.p@gmail.com', 'android', '2024-12-15 04:08:00', '2024/12');
INSERT INTO analytics."最新ログイン情報" VALUES (78, '橋崎秀明', '男性', 'JP', '60-70', 'hideaki.hashizaki@gmail.com', 'android', '2025-01-20 19:35:00', '2025/01');
INSERT INTO analytics."最新ログイン情報" VALUES (79, 'NaHashi', '気にしないで', 'No Input', 'No Input', 'qwfrfxyvdz@privaterelay.appleid.com', 'iOS', '2025-03-27 20:29:00', '2025/03');
INSERT INTO analytics."最新ログイン情報" VALUES (80, 'よしおか', '男性', 'JP', '10-20', 'shiny8917@gmail.com', 'android', '2025-04-28 20:51:00', '2025/04');
INSERT INTO analytics."最新ログイン情報" VALUES (81, 'mami I', '女性', 'JP', '60-70', 'zinzya0917@gmail.com', 'android', '2025-05-03 05:44:00', '2025/05');
INSERT INTO analytics."最新ログイン情報" VALUES (82, '永原隆嗣', '男性', 'JP', '70-80', 'nagahara@ndr.co.jp', 'android', '2025-05-10 08:12:00', '2025/05');
INSERT INTO analytics."最新ログイン情報" VALUES (83, 'ijqztp', '気にしないで', 'AQ', 'No Input', 'h3srdgk2bbhefpx4ko6c5badk4-00@cloudtestlabaccounts.com', 'android', '2025-05-19 10:28:00', '2025/05');
INSERT INTO analytics."最新ログイン情報" VALUES (86, '木村実治', '気にしないで', 'JP', '60-70', 'carasu501501@gmail.com', 'android', '2025-10-30 15:57:00', '2025/10');
INSERT INTO analytics."最新ログイン情報" VALUES (87, '孝利中嶋', '気にしないで', 'No Input', 'No Input', 'w6bhgqj75p@privaterelay.appleid.com', 'iOS', '2025-11-15 05:43:00', '2025/11');
INSERT INTO analytics."最新ログイン情報" VALUES (88, '昌子井上', '気にしないで', 'No Input', 'No Input', 'w6bhgqj75p@privaterelay.appleid.com', 'iOS', '2025-11-15 05:33:00', '2025/11');
INSERT INTO analytics."最新ログイン情報" VALUES (89, 'Toshiki Fuji', '気にしないで', 'No Input', 'No Input', 'nararekishi@gmail.com', 'android', '2025-11-15 05:30:00', '2025/11');
INSERT INTO analytics."最新ログイン情報" VALUES (90, 'sora aoi', '気にしないで', 'No Input', 'No Input', 'nomuramizuki@gmail.com', 'android', '2025-11-15 05:19:00', '2025/11');
INSERT INTO analytics."最新ログイン情報" VALUES (91, '多坂恵', '気にしないで', 'No Input', 'No Input', 'meg1969iiko@gmail.com', 'android', '2025-12-28 11:29:00', '2025/12');
INSERT INTO analytics."最新ログイン情報" VALUES (92, '現井上', '気にしないで', 'No Input', 'No Input', 'p9mh2h2pqr@privaterelay.appleid.com', 'iOS', '2026-04-10 06:27:00', '2026/04');
INSERT INTO analytics."最新ログイン情報" VALUES (94, 'yousuke izumi', '気にしないで', NULL, 'No Input', 'iyoushuke26@e-net.nara.jp', 'android', '2026-04-26 07:48:00', '2026/04');
INSERT INTO analytics."最新ログイン情報" VALUES (95, '小田実', '男性', 'JP', '60-70', 'kk788610@gmail.com', 'iOS', '2026-09-25 13:28:00', '2026/09');
INSERT INTO analytics."最新ログイン情報" VALUES (96, '白石清', '男性', 'JP', '60-70', 'shiraishi@ndr.co.jp', 'iOS', '2026-10-08 04:59:00', '2026/10');


--
-- TOC entry 3588 (class 0 OID 74217)
-- Dependencies: 226
-- Data for Name: 登録ユーザ情報; Type: TABLE DATA; Schema: analytics; Owner: superset
--

INSERT INTO analytics."登録ユーザ情報" VALUES (1, 'ゴーゼユーザー', '気にしないで', 'IN', '0-10', 'zbmtn48yfs@privaterelay.appleid.com', 'iOS', '2021-12-09 16:33:00', '2021/12');
INSERT INTO analytics."登録ユーザ情報" VALUES (2, 'ゴーゼユーザー', '気にしないで', 'US', '0-10', 'h9prn2mwjx@privaterelay.appleid.com', 'iOS', '2021-12-09 23:41:00', '2021/12');
INSERT INTO analytics."登録ユーザ情報" VALUES (3, 'Kiyoshi Shiraishi', '男性', 'JP', '60-70', 'kshiraishi777@gmail.com', 'android', '2021-12-13 11:53:00', '2021/12');
INSERT INTO analytics."登録ユーザ情報" VALUES (4, 'test2 iseki', '気にしないで', 'JP', '60-70', 'naraisekitest02@gmail.com', 'android', '2021-12-13 11:56:00', '2021/12');
INSERT INTO analytics."登録ユーザ情報" VALUES (5, '染好', '気にしないで', 'JP', '40-50', 'kobakoba164@gmail.com', 'android', '2021-12-14 12:08:00', '2021/12');
INSERT INTO analytics."登録ユーザ情報" VALUES (6, '西村俊伸', '男性', 'JP', '50-60', 't.n.ryouke@gmail.com', 'android', '2021-12-15 13:41:00', '2021/12');
INSERT INTO analytics."登録ユーザ情報" VALUES (7, '三井秀樹', '男性', 'JP', '50-60', 'hideki3410912@gmail.com', 'android', '2021-12-16 05:21:00', '2021/12');
INSERT INTO analytics."登録ユーザ情報" VALUES (8, 'tdplay global5', '気にしないで', 'US', '10-20', 'tdplayglobal5@gmail.com', 'android', '2021-12-19 13:09:00', '2021/12');
INSERT INTO analytics."登録ユーザ情報" VALUES (9, 'test1 iseki', '気にしないで', 'JP', '50-60', 'naraisekitest01@gmail.com', 'android', '2021-12-21 04:57:00', '2021/12');
INSERT INTO analytics."登録ユーザ情報" VALUES (10, 'Narendra', '気にしないで', 'IN', '40-50', 'nrnkmr@yahoo.com', 'iOS', '2021-12-22 09:40:00', '2021/12');
INSERT INTO analytics."登録ユーザ情報" VALUES (11, '前原大輝', '気にしないで', 'JP', '20-30', 'gose.kanko.maehara@gmail.com', 'iOS', '2022-01-06 09:53:00', '2022/01');
INSERT INTO analytics."登録ユーザ情報" VALUES (14, '永原隆嗣', '男性', 'JP', '70-80', 'nagahara@ndr.co.jp', 'android', '2022-01-15 10:20:00', '2022/01');
INSERT INTO analytics."登録ユーザ情報" VALUES (12, 'あい', '気にしないで', 'JP', '10-20', 'ttttt.a0527@gmail.com', 'android', '2022-01-06 09:54:00', '2022/01');
INSERT INTO analytics."登録ユーザ情報" VALUES (13, '米田直文', '男性', 'JP', '70-80', 'okomeyasan.komeda3552@gmail.com', 'android', '2022-01-12 20:46:00', '2022/01');
INSERT INTO analytics."登録ユーザ情報" VALUES (15, '雄太井上', '気にしないで', 'JP', '20-30', 'bf7hqmpwkr@privaterelay.appleid.com', 'iOS', '2022-01-28 16:06:00', '2022/01');
INSERT INTO analytics."登録ユーザ情報" VALUES (16, '西吉亮', '男性', 'JP', '30-40', 'nishi.yoshiaki@gmail.com', 'android', '2022-02-03 05:57:00', '2022/02');
INSERT INTO analytics."登録ユーザ情報" VALUES (17, 'mat', '気にしないで', 'JP', '50-60', 'genkotsu999@gmail.com', 'android', '2022-02-11 22:06:00', '2022/02');
INSERT INTO analytics."登録ユーザ情報" VALUES (18, 'Sumire 08', '気にしないで', 'JP', '40-50', 'fuji.sumi.re.0328.hachi@gmail.com', 'android', '2022-02-23 20:11:00', '2022/02');
INSERT INTO analytics."登録ユーザ情報" VALUES (19, '飯田雅継', '男性', 'JP', '40-50', 'mi.250426.hanshin.bs@gmail.com', 'android', '2022-04-01 16:38:00', '2022/04');
INSERT INTO analytics."登録ユーザ情報" VALUES (20, 'hiro', '気にしないで', 'JP', '20-30', 'rui.25.hiro@gmail.com', 'android', '2022-04-20 11:56:00', '2022/04');
INSERT INTO analytics."登録ユーザ情報" VALUES (21, 'Naren Varrun', '気にしないで', 'JP', '10-20', 'balajinaren2@gmail.com', 'android', '2022-05-04 18:23:00', '2022/05');
INSERT INTO analytics."登録ユーザ情報" VALUES (22, '沢田裕治', '男性', 'JP', '60-70', 'yuji88237136@gmail.com', 'android', '2022-05-18 18:39:00', '2022/05');
INSERT INTO analytics."登録ユーザ情報" VALUES (23, 'test', '気にしないで', 'JP', '10-20', 'gosepro@mailinator.com', 'android', '2022-06-22 18:20:00', '2022/06');
INSERT INTO analytics."登録ユーザ情報" VALUES (24, 'Rem 42', '気にしないで', 'JP', '10-20', 'testrem42@gmail.com', 'android', '2022-06-22 18:22:00', '2022/06');
INSERT INTO analytics."登録ユーザ情報" VALUES (25, 'test', '気にしないで', 'JP', '10-20', 'test@mailinator.com', 'android', '2022-06-22 18:36:00', '2022/06');
INSERT INTO analytics."登録ユーザ情報" VALUES (26, 'kavya', '気にしないで', 'JP', '10-20', 'test1@mailinator.com', 'android', '2022-06-22 18:41:00', '2022/06');
INSERT INTO analytics."登録ユーザ情報" VALUES (27, 'sowdammal D', '気にしないで', 'JP', '10-20', 'sowdammal@gmail.com', 'android', '2022-07-14 21:09:00', '2022/07');
INSERT INTO analytics."登録ユーザ情報" VALUES (28, '小椋恵美子', '女性', 'JP', '60-70', 'emiko.ogura0825371962@gmail.com', 'android', '2022-09-24 12:56:00', '2022/09');
INSERT INTO analytics."登録ユーザ情報" VALUES (29, 'Marcos Rios', '男性', 'No Input', '30-40', 'marcosrios.10760@gmail.com', 'android', '2022-09-29 18:29:00', '2022/09');
INSERT INTO analytics."登録ユーザ情報" VALUES (30, '吉村新', '気にしないで', 'No Input', 'No Input', 'gpshinyoshi@gmail.com', 'android', '2022-10-09 06:15:00', '2022/10');
INSERT INTO analytics."登録ユーザ情報" VALUES (31, 'Israel Pereira da silva', '気にしないで', 'No Input', 'No Input', 'israelpereiradasilva12@gmail.com', 'android', '2022-11-13 01:42:00', '2022/11');
INSERT INTO analytics."登録ユーザ情報" VALUES (32, '井元末光', '気にしないで', 'JP', '60-70', 'moguangjingyuan@gmail.com', 'android', '2022-11-27 01:42:00', '2022/11');
INSERT INTO analytics."登録ユーザ情報" VALUES (33, 'Nuage Laboratoire', '気にしないで', 'AL', 'No Input', 'h3srdgk2bbhefpx4ko6c5badk4-00@cloudtestlabaccounts.com', 'android', '2023-02-18 21:25:00', '2023/02');
INSERT INTO analytics."登録ユーザ情報" VALUES (34, 'Y H', '男性', 'JP', '30-40', 'yama.hironari.0723@gmail.com', 'android', '2023-02-21 04:22:00', '2023/02');
INSERT INTO analytics."登録ユーザ情報" VALUES (35, 'text', '女性', 'No Input', '70-80', 'carmenlawrence.93523@gmail.com', 'android', '2023-04-17 19:19:00', '2023/04');
INSERT INTO analytics."登録ユーザ情報" VALUES (36, '小嶋秀敏', '気にしないで', 'No Input', 'No Input', 'khide.8186@gmail.com', 'android', '2023-05-05 07:43:00', '2023/05');
INSERT INTO analytics."登録ユーザ情報" VALUES (37, '勝井康晴', '気にしないで', 'No Input', 'No Input', 'doukanjyou@gmail.com', 'android', '2023-05-06 05:33:00', '2023/05');
INSERT INTO analytics."登録ユーザ情報" VALUES (38, '山田魚山', '気にしないで', 'No Input', 'No Input', 'mahoroba@aol.com', 'android', '2023-05-08 13:06:00', '2023/05');
INSERT INTO analytics."登録ユーザ情報" VALUES (39, '熊野磯一', '気にしないで', 'No Input', 'No Input', 'ikb48k2088@yahoo.co.jp', 'android', '2023-05-09 16:14:00', '2023/05');
INSERT INTO analytics."登録ユーザ情報" VALUES (40, '駒井淳良', '気にしないで', 'No Input', 'No Input', 'pig.mon.atsu@gmail.com', 'android', '2023-05-17 11:54:00', '2023/05');
INSERT INTO analytics."登録ユーザ情報" VALUES (41, 'nxsuechan suefuji', '男性', 'No Input', '70-80', 'nxsuechan@gmail.com', 'android', '2023-05-19 11:13:00', '2023/05');
INSERT INTO analytics."登録ユーザ情報" VALUES (42, 'おしべなおや', '気にしないで', 'No Input', 'No Input', 'naoyaoshibe@gmail.com', 'android', '2023-08-13 07:58:00', '2023/08');
INSERT INTO analytics."登録ユーザ情報" VALUES (43, 'text', '気にしないで', 'No Input', '60-70', 'dustinwilkerson.56947@gmail.com', 'android', '2023-09-22 15:41:00', '2023/09');
INSERT INTO analytics."登録ユーザ情報" VALUES (44, 'Ryohei Uchida', '気にしないで', 'No Input', 'No Input', 'fusataki@gmail.com', 'android', '2024-02-05 11:51:00', '2024/02');
INSERT INTO analytics."登録ユーザ情報" VALUES (45, 'ゆかり', '気にしないで', 'No Input', 'No Input', 'kayoko.0306.55@gmail.com', 'android', '2024-03-03 08:22:00', '2024/03');
INSERT INTO analytics."登録ユーザ情報" VALUES (46, 'fumio nishiyama', '気にしないで', 'No Input', 'No Input', 'amadeusu234@gmail.com', 'android', '2024-04-01 11:48:00', '2024/04');
INSERT INTO analytics."登録ユーザ情報" VALUES (47, 'パンダ大好きポッさん（パンダ大好きポッさん）', '男性', 'No Input', '60-70', 'massan1029@gmail.com', 'android', '2024-04-12 09:02:00', '2024/04');
INSERT INTO analytics."登録ユーザ情報" VALUES (48, 'うてみほ', '気にしないで', 'No Input', '60-70', 'biyoshim@gmail.com', 'android', '2024-04-21 06:07:00', '2024/04');
INSERT INTO analytics."登録ユーザ情報" VALUES (49, '野村栄二', '気にしないで', 'No Input', 'No Input', 'nomuhyonta@gmail.com', 'android', '2024-09-23 04:07:00', '2024/09');
INSERT INTO analytics."登録ユーザ情報" VALUES (50, 'S T', '気にしないで', 'No Input', 'No Input', 'saki.02150403@gmail.com', 'android', '2024-09-23 04:22:00', '2024/09');
INSERT INTO analytics."登録ユーザ情報" VALUES (51, '木村実治', '気にしないで', 'No Input', '60-70', 'carasu501501@gmail.com', 'android', '2024-10-05 19:00:00', '2024/10');
INSERT INTO analytics."登録ユーザ情報" VALUES (52, '野条勝彦', '気にしないで', 'No Input', 'No Input', 'noji.dora.p@gmail.com', 'android', '2024-12-15 04:08:00', '2024/12');
INSERT INTO analytics."登録ユーザ情報" VALUES (53, '橋崎秀明', '男性', 'JP', '60-70', 'hideaki.hashizaki@gmail.com', 'android', '2025-01-20 19:35:00', '2025/01');
INSERT INTO analytics."登録ユーザ情報" VALUES (54, 'よしおか', '男性', 'JP', '10-20', 'shiny8917@gmail.com', 'android', '2025-04-28 20:51:00', '2025/04');
INSERT INTO analytics."登録ユーザ情報" VALUES (55, 'mami I', '女性', 'JP', '60-70', 'zinzya0917@gmail.com', 'android', '2025-05-03 05:44:00', '2025/05');
INSERT INTO analytics."登録ユーザ情報" VALUES (56, 'sora aoi', '気にしないで', 'No Input', 'No Input', 'nomuramizuki@gmail.com', 'android', '2025-11-15 05:19:00', '2025/11');
INSERT INTO analytics."登録ユーザ情報" VALUES (57, 'Toshiki Fuji', '気にしないで', 'No Input', 'No Input', 'nararekishi@gmail.com', 'android', '2025-11-15 05:30:00', '2025/11');
INSERT INTO analytics."登録ユーザ情報" VALUES (58, '多坂恵', '気にしないで', 'No Input', 'No Input', 'meg1969iiko@gmail.com', 'android', '2025-12-28 11:29:00', '2025/12');
INSERT INTO analytics."登録ユーザ情報" VALUES (60, 'yousuke izumi', '気にしないで', 'No Input', 'No Input', 'iyoushuke26@e-net.nara.jp', 'android', '2026-04-26 07:48:00', '2026/04');
INSERT INTO analytics."登録ユーザ情報" VALUES (62, '小田実', '男性', 'JP', '60-70', 'kk788610@gmail.com', 'iOS', '2026-09-25 13:28:00', '2026/09');


--
-- TOC entry 3609 (class 0 OID 0)
-- Dependencies: 247
-- Name: browser_analytics_id_seq; Type: SEQUENCE SET; Schema: analytics; Owner: superset
--

SELECT pg_catalog.setval('analytics.browser_analytics_id_seq', 211, true);


--
-- TOC entry 3610 (class 0 OID 0)
-- Dependencies: 245
-- Name: device_user_analytics_id_seq; Type: SEQUENCE SET; Schema: analytics; Owner: superset
--

SELECT pg_catalog.setval('analytics.device_user_analytics_id_seq', 101, true);


--
-- TOC entry 3611 (class 0 OID 0)
-- Dependencies: 249
-- Name: location_os_analytics_id_seq; Type: SEQUENCE SET; Schema: analytics; Owner: superset
--

SELECT pg_catalog.setval('analytics.location_os_analytics_id_seq', 416, true);


--
-- TOC entry 3612 (class 0 OID 0)
-- Dependencies: 221
-- Name: monument_history_id             _seq; Type: SEQUENCE SET; Schema: analytics; Owner: superset
--

SELECT pg_catalog.setval('analytics."monument_history_id             _seq"', 105, true);


--
-- TOC entry 3613 (class 0 OID 0)
-- Dependencies: 223
-- Name: os_counts_id_seq; Type: SEQUENCE SET; Schema: analytics; Owner: superset
--

SELECT pg_catalog.setval('analytics.os_counts_id_seq', 605, true);


--
-- TOC entry 3614 (class 0 OID 0)
-- Dependencies: 225
-- Name: 最新ログイン情報_id_seq; Type: SEQUENCE SET; Schema: analytics; Owner: superset
--

SELECT pg_catalog.setval('analytics."最新ログイン情報_id_seq"', 96, true);


--
-- TOC entry 3615 (class 0 OID 0)
-- Dependencies: 227
-- Name: 登録ユーザ情報_id_seq; Type: SEQUENCE SET; Schema: analytics; Owner: superset
--

SELECT pg_catalog.setval('analytics."登録ユーザ情報_id_seq"', 62, true);


--
-- TOC entry 3433 (class 2606 OID 115451)
-- Name: browser_analytics browser_analytics_pkey; Type: CONSTRAINT; Schema: analytics; Owner: superset
--

ALTER TABLE ONLY analytics.browser_analytics
    ADD CONSTRAINT browser_analytics_pkey PRIMARY KEY (id);


--
-- TOC entry 3431 (class 2606 OID 115431)
-- Name: device_user_analytics device_user_analytics_pkey; Type: CONSTRAINT; Schema: analytics; Owner: superset
--

ALTER TABLE ONLY analytics.device_user_analytics
    ADD CONSTRAINT device_user_analytics_pkey PRIMARY KEY (id);


--
-- TOC entry 3438 (class 2606 OID 115467)
-- Name: location_os_analytics location_os_analytics_pkey; Type: CONSTRAINT; Schema: analytics; Owner: superset
--

ALTER TABLE ONLY analytics.location_os_analytics
    ADD CONSTRAINT location_os_analytics_pkey PRIMARY KEY (id);


--
-- TOC entry 3429 (class 2606 OID 115401)
-- Name: monument_check_in monument_check_in_pkey; Type: CONSTRAINT; Schema: analytics; Owner: superset
--

ALTER TABLE ONLY analytics.monument_check_in
    ADD CONSTRAINT monument_check_in_pkey PRIMARY KEY (id);


--
-- TOC entry 3405 (class 2606 OID 74284)
-- Name: monument_history monument_history_pkey; Type: CONSTRAINT; Schema: analytics; Owner: superset
--

ALTER TABLE ONLY analytics.monument_history
    ADD CONSTRAINT monument_history_pkey PRIMARY KEY (id);


--
-- TOC entry 3411 (class 2606 OID 74286)
-- Name: os_counts os_counts_pkey; Type: CONSTRAINT; Schema: analytics; Owner: superset
--

ALTER TABLE ONLY analytics.os_counts
    ADD CONSTRAINT os_counts_pkey PRIMARY KEY (id);


--
-- TOC entry 3418 (class 2606 OID 74288)
-- Name: 最新ログイン情報 最新ログイン情報_pkey; Type: CONSTRAINT; Schema: analytics; Owner: superset
--

ALTER TABLE ONLY analytics."最新ログイン情報"
    ADD CONSTRAINT "最新ログイン情報_pkey" PRIMARY KEY (id);


--
-- TOC entry 3425 (class 2606 OID 74290)
-- Name: 登録ユーザ情報 登録ユーザ情報_pkey; Type: CONSTRAINT; Schema: analytics; Owner: superset
--

ALTER TABLE ONLY analytics."登録ユーザ情報"
    ADD CONSTRAINT "登録ユーザ情報_pkey" PRIMARY KEY (id);


--
-- TOC entry 3406 (class 1259 OID 74307)
-- Name: idx_filter_date; Type: INDEX; Schema: analytics; Owner: superset
--

CREATE INDEX idx_filter_date ON analytics.os_counts USING btree (filter_date);


--
-- TOC entry 3426 (class 1259 OID 115402)
-- Name: idx_filter_date_monument_check_in; Type: INDEX; Schema: analytics; Owner: superset
--

CREATE INDEX idx_filter_date_monument_check_in ON analytics.monument_check_in USING btree (filter_date) WITH (fillfactor='100', deduplicate_items='true');


--
-- TOC entry 3402 (class 1259 OID 74308)
-- Name: idx_filter_date_monument_history; Type: INDEX; Schema: analytics; Owner: superset
--

CREATE INDEX idx_filter_date_monument_history ON analytics.monument_history USING btree (filter_date);


--
-- TOC entry 3412 (class 1259 OID 74309)
-- Name: idx_filter_date_最新ログイン情報; Type: INDEX; Schema: analytics; Owner: superset
--

CREATE INDEX "idx_filter_date_最新ログイン情報" ON analytics."最新ログイン情報" USING btree (filter_date);


--
-- TOC entry 3419 (class 1259 OID 74310)
-- Name: idx_filter_date_登録ユーザ情報; Type: INDEX; Schema: analytics; Owner: superset
--

CREATE INDEX "idx_filter_date_登録ユーザ情報" ON analytics."登録ユーザ情報" USING btree (filter_date);


--
-- TOC entry 3434 (class 1259 OID 115470)
-- Name: idx_location_os_analytics_country; Type: INDEX; Schema: analytics; Owner: superset
--

CREATE INDEX idx_location_os_analytics_country ON analytics.location_os_analytics USING btree (country);


--
-- TOC entry 3435 (class 1259 OID 115468)
-- Name: idx_location_os_analytics_date; Type: INDEX; Schema: analytics; Owner: superset
--

CREATE INDEX idx_location_os_analytics_date ON analytics.location_os_analytics USING btree (analytics_date);


--
-- TOC entry 3436 (class 1259 OID 115469)
-- Name: idx_location_os_analytics_filter_date; Type: INDEX; Schema: analytics; Owner: superset
--

CREATE INDEX idx_location_os_analytics_filter_date ON analytics.location_os_analytics USING btree (filter_date);


--
-- TOC entry 3427 (class 1259 OID 115403)
-- Name: idx_monument_check_in_date_monument; Type: INDEX; Schema: analytics; Owner: superset
--

CREATE INDEX idx_monument_check_in_date_monument ON analytics.monument_check_in USING btree (date, monument) WITH (fillfactor='100', deduplicate_items='true');


--
-- TOC entry 3403 (class 1259 OID 74311)
-- Name: idx_monument_history_date_monument; Type: INDEX; Schema: analytics; Owner: superset
--

CREATE INDEX idx_monument_history_date_monument ON analytics.monument_history USING btree (date, monument);


--
-- TOC entry 3407 (class 1259 OID 74312)
-- Name: idx_os_counts_date_os; Type: INDEX; Schema: analytics; Owner: superset
--

CREATE INDEX idx_os_counts_date_os ON analytics.os_counts USING btree (date, os);


--
-- TOC entry 3408 (class 1259 OID 74313)
-- Name: idx_os_counts_month_os; Type: INDEX; Schema: analytics; Owner: superset
--

CREATE INDEX idx_os_counts_month_os ON analytics.os_counts USING btree (date_en, os);


--
-- TOC entry 3409 (class 1259 OID 74314)
-- Name: idx_os_counts_os; Type: INDEX; Schema: analytics; Owner: superset
--

CREATE INDEX idx_os_counts_os ON analytics.os_counts USING btree (os);


--
-- TOC entry 3413 (class 1259 OID 74315)
-- Name: idx_最新ログイン情報_os; Type: INDEX; Schema: analytics; Owner: superset
--

CREATE INDEX "idx_最新ログイン情報_os" ON analytics."最新ログイン情報" USING btree (os);


--
-- TOC entry 3414 (class 1259 OID 74316)
-- Name: idx_最新ログイン情報_ログイン日; Type: INDEX; Schema: analytics; Owner: superset
--

CREATE INDEX "idx_最新ログイン情報_ログイン日" ON analytics."最新ログイン情報" USING btree ("ログイン日" DESC);


--
-- TOC entry 3415 (class 1259 OID 74317)
-- Name: idx_最新ログイン情報_年齢層; Type: INDEX; Schema: analytics; Owner: superset
--

CREATE INDEX "idx_最新ログイン情報_年齢層" ON analytics."最新ログイン情報" USING btree ("年齢層");


--
-- TOC entry 3416 (class 1259 OID 74318)
-- Name: idx_最新ログイン情報_性別; Type: INDEX; Schema: analytics; Owner: superset
--

CREATE INDEX "idx_最新ログイン情報_性別" ON analytics."最新ログイン情報" USING btree ("性別");


--
-- TOC entry 3420 (class 1259 OID 74319)
-- Name: idx_登録ユーザ情報_os; Type: INDEX; Schema: analytics; Owner: superset
--

CREATE INDEX "idx_登録ユーザ情報_os" ON analytics."登録ユーザ情報" USING btree (os);


--
-- TOC entry 3421 (class 1259 OID 74320)
-- Name: idx_登録ユーザ情報_年齢層; Type: INDEX; Schema: analytics; Owner: superset
--

CREATE INDEX "idx_登録ユーザ情報_年齢層" ON analytics."登録ユーザ情報" USING btree ("年齢層");


--
-- TOC entry 3422 (class 1259 OID 74321)
-- Name: idx_登録ユーザ情報_性別; Type: INDEX; Schema: analytics; Owner: superset
--

CREATE INDEX "idx_登録ユーザ情報_性別" ON analytics."登録ユーザ情報" USING btree ("性別");


--
-- TOC entry 3423 (class 1259 OID 74322)
-- Name: idx_登録ユーザ情報_登録日; Type: INDEX; Schema: analytics; Owner: superset
--

CREATE INDEX "idx_登録ユーザ情報_登録日" ON analytics."登録ユーザ情報" USING btree ("登録日" DESC);


-- Completed on 2026-11-05 05:50:17 UTC

--
-- PostgreSQL database dump complete
--

\unrestrict wIWuTfT0UApTSgxHC2C6KSKQawCU7NhjrKf8jcUeVXzFq8lOsLdZZow9hKjWsbt

