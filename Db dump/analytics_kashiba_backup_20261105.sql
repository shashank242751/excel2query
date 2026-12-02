--
-- PostgreSQL database dump
--

\restrict CosrpnoUVOgFkgg4zwSL41NtJYqZuKRuwG2rnLaq15TtPd5mwSkBuWLhjstcB3f

-- Dumped from database version 16.10 (Debian 16.10-1.pgdg13+1)
-- Dumped by pg_dump version 16.10

-- Started on 2026-11-05 05:57:40 UTC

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
-- TOC entry 10 (class 2615 OID 115662)
-- Name: analytics_kashiba; Type: SCHEMA; Schema: -; Owner: superset
--

CREATE SCHEMA analytics_kashiba;


ALTER SCHEMA analytics_kashiba OWNER TO superset;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 268 (class 1259 OID 115663)
-- Name: browser_analytics; Type: TABLE; Schema: analytics_kashiba; Owner: superset
--

CREATE TABLE analytics_kashiba.browser_analytics (
    id bigint NOT NULL,
    date date NOT NULL,
    browser character varying(100),
    new_users integer DEFAULT 0,
    returning_users integer DEFAULT 0,
    views integer DEFAULT 0,
    filter_date character varying(7)
);


ALTER TABLE analytics_kashiba.browser_analytics OWNER TO superset;

--
-- TOC entry 269 (class 1259 OID 115669)
-- Name: browser_analytics_id_seq; Type: SEQUENCE; Schema: analytics_kashiba; Owner: superset
--

CREATE SEQUENCE analytics_kashiba.browser_analytics_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE analytics_kashiba.browser_analytics_id_seq OWNER TO superset;

--
-- TOC entry 3555 (class 0 OID 0)
-- Dependencies: 269
-- Name: browser_analytics_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics_kashiba; Owner: superset
--

ALTER SEQUENCE analytics_kashiba.browser_analytics_id_seq OWNED BY analytics_kashiba.browser_analytics.id;


--
-- TOC entry 270 (class 1259 OID 115670)
-- Name: device_user_analytics; Type: TABLE; Schema: analytics_kashiba; Owner: superset
--

CREATE TABLE analytics_kashiba.device_user_analytics (
    id integer NOT NULL,
    date date NOT NULL,
    device_category character varying(20) NOT NULL,
    new_users integer DEFAULT 0 NOT NULL,
    returning_users integer DEFAULT 0 NOT NULL,
    views integer DEFAULT 0 NOT NULL,
    filter_date character varying(7) NOT NULL
);


ALTER TABLE analytics_kashiba.device_user_analytics OWNER TO superset;

--
-- TOC entry 271 (class 1259 OID 115676)
-- Name: device_user_analytics_id_seq; Type: SEQUENCE; Schema: analytics_kashiba; Owner: superset
--

CREATE SEQUENCE analytics_kashiba.device_user_analytics_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE analytics_kashiba.device_user_analytics_id_seq OWNER TO superset;

--
-- TOC entry 3556 (class 0 OID 0)
-- Dependencies: 271
-- Name: device_user_analytics_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics_kashiba; Owner: superset
--

ALTER SEQUENCE analytics_kashiba.device_user_analytics_id_seq OWNED BY analytics_kashiba.device_user_analytics.id;


--
-- TOC entry 272 (class 1259 OID 115677)
-- Name: location_os_analytics; Type: TABLE; Schema: analytics_kashiba; Owner: superset
--

CREATE TABLE analytics_kashiba.location_os_analytics (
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


ALTER TABLE analytics_kashiba.location_os_analytics OWNER TO superset;

--
-- TOC entry 273 (class 1259 OID 115685)
-- Name: location_os_analytics_id_seq; Type: SEQUENCE; Schema: analytics_kashiba; Owner: superset
--

CREATE SEQUENCE analytics_kashiba.location_os_analytics_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE analytics_kashiba.location_os_analytics_id_seq OWNER TO superset;

--
-- TOC entry 3557 (class 0 OID 0)
-- Dependencies: 273
-- Name: location_os_analytics_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics_kashiba; Owner: superset
--

ALTER SEQUENCE analytics_kashiba.location_os_analytics_id_seq OWNED BY analytics_kashiba.location_os_analytics.id;


--
-- TOC entry 3380 (class 2604 OID 115686)
-- Name: browser_analytics id; Type: DEFAULT; Schema: analytics_kashiba; Owner: superset
--

ALTER TABLE ONLY analytics_kashiba.browser_analytics ALTER COLUMN id SET DEFAULT nextval('analytics_kashiba.browser_analytics_id_seq'::regclass);


--
-- TOC entry 3384 (class 2604 OID 115687)
-- Name: device_user_analytics id; Type: DEFAULT; Schema: analytics_kashiba; Owner: superset
--

ALTER TABLE ONLY analytics_kashiba.device_user_analytics ALTER COLUMN id SET DEFAULT nextval('analytics_kashiba.device_user_analytics_id_seq'::regclass);


--
-- TOC entry 3388 (class 2604 OID 115688)
-- Name: location_os_analytics id; Type: DEFAULT; Schema: analytics_kashiba; Owner: superset
--

ALTER TABLE ONLY analytics_kashiba.location_os_analytics ALTER COLUMN id SET DEFAULT nextval('analytics_kashiba.location_os_analytics_id_seq'::regclass);


--
-- TOC entry 3544 (class 0 OID 115663)
-- Dependencies: 268
-- Data for Name: browser_analytics; Type: TABLE DATA; Schema: analytics_kashiba; Owner: superset
--

INSERT INTO analytics_kashiba.browser_analytics VALUES (1, '2026-10-01', '(not set)', 0, 3, 0, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (2, '2026-10-02', '(not set)', 0, 2, 1, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (3, '2026-10-03', '(not set)', 0, 2, 2, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (4, '2026-10-04', '(not set)', 16, 26, 64, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (5, '2026-10-05', '(not set)', 1, 7, 7, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (6, '2026-10-06', '(not set)', 0, 2, 5, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (7, '2026-10-07', '(not set)', 0, 3, 5, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (8, '2026-10-08', '(not set)', 0, 1, 2, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (9, '2026-10-09', '(not set)', 0, 3, 7, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (10, '2026-10-10', '(not set)', 0, 1, 0, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (11, '2026-10-11', '(not set)', 0, 1, 1, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (12, '2026-10-12', '(not set)', 1, 2, 11, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (13, '2026-10-13', '(not set)', 1, 4, 5, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (14, '2026-10-14', '(not set)', 0, 3, 14, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (15, '2026-10-15', '(not set)', 1, 3, 7, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (16, '2026-10-16', '(not set)', 1, 2, 9, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (17, '2026-10-17', '(not set)', 0, 2, 4, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (18, '2026-10-18', '(not set)', 0, 2, 6, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (19, '2026-10-19', '(not set)', 0, 2, 2, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (20, '2026-10-20', '(not set)', 0, 5, 8, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (21, '2026-10-21', '(not set)', 0, 5, 9, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (22, '2026-10-22', '(not set)', 3, 4, 13, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (23, '2026-10-23', '(not set)', 0, 2, 5, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (24, '2026-10-24', '(not set)', 1, 0, 0, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (25, '2026-10-25', '(not set)', 0, 2, 2, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (26, '2026-10-26', '(not set)', 0, 3, 1, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (27, '2026-10-27', '(not set)', 2, 5, 20, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (28, '2026-10-28', '(not set)', 1, 5, 9, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (29, '2026-10-29', '(not set)', 0, 3, 6, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (30, '2026-10-30', '(not set)', 1, 6, 19, '2026/10');
INSERT INTO analytics_kashiba.browser_analytics VALUES (31, '2026-10-31', '(not set)', 2, 2, 6, '2026/10');


--
-- TOC entry 3546 (class 0 OID 115670)
-- Dependencies: 270
-- Data for Name: device_user_analytics; Type: TABLE DATA; Schema: analytics_kashiba; Owner: superset
--

INSERT INTO analytics_kashiba.device_user_analytics VALUES (1, '2026-10-01', 'mobile', 0, 3, 0, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (2, '2026-10-02', 'mobile', 0, 2, 1, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (3, '2026-10-03', 'mobile', 0, 2, 2, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (4, '2026-10-04', 'mobile', 16, 26, 64, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (5, '2026-10-05', 'mobile', 1, 7, 7, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (6, '2026-10-06', 'mobile', 0, 2, 5, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (7, '2026-10-07', 'mobile', 0, 3, 5, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (8, '2026-10-08', 'mobile', 0, 1, 2, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (9, '2026-10-09', 'mobile', 0, 3, 7, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (10, '2026-10-10', 'mobile', 0, 1, 0, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (11, '2026-10-11', 'mobile', 0, 1, 1, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (12, '2026-10-12', 'mobile', 1, 2, 11, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (13, '2026-10-13', 'mobile', 1, 4, 5, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (14, '2026-10-14', 'mobile', 0, 3, 14, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (15, '2026-10-15', 'mobile', 1, 3, 7, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (16, '2026-10-16', 'mobile', 1, 2, 9, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (17, '2026-10-17', 'mobile', 0, 2, 4, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (18, '2026-10-18', 'mobile', 0, 2, 6, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (19, '2026-10-19', 'mobile', 0, 2, 2, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (20, '2026-10-20', 'mobile', 0, 5, 8, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (21, '2026-10-21', 'mobile', 0, 4, 9, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (22, '2026-10-21', 'tablet', 0, 1, 0, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (23, '2026-10-22', 'mobile', 3, 4, 13, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (24, '2026-10-23', 'mobile', 0, 2, 5, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (25, '2026-10-24', 'mobile', 1, 0, 0, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (26, '2026-10-25', 'mobile', 0, 2, 2, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (27, '2026-10-26', 'mobile', 0, 3, 1, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (28, '2026-10-27', 'mobile', 2, 5, 20, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (29, '2026-10-28', 'mobile', 1, 5, 9, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (30, '2026-10-29', 'mobile', 0, 3, 6, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (31, '2026-10-30', 'mobile', 1, 6, 19, '2026/10');
INSERT INTO analytics_kashiba.device_user_analytics VALUES (32, '2026-10-31', 'mobile', 2, 2, 6, '2026/10');


--
-- TOC entry 3548 (class 0 OID 115677)
-- Dependencies: 272
-- Data for Name: location_os_analytics; Type: TABLE DATA; Schema: analytics_kashiba; Owner: superset
--

INSERT INTO analytics_kashiba.location_os_analytics VALUES (1, '2026-10-01', '(not set)', 'Japan', 'Tokyo', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (2, '2026-10-01', 'Kyoto', 'Japan', 'Kyoto', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (3, '2026-10-01', 'Nara', 'Japan', 'Nara', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (4, '2026-10-02', 'Kashiba', 'Japan', 'Nara', 'Android', 0, 1, 1, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (5, '2026-10-02', 'Suginami City', 'Japan', 'Tokyo', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (6, '2026-10-03', 'Nara', 'Japan', 'Nara', 'Android', 0, 1, 2, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (7, '2026-10-03', 'Tawaramoto', 'Japan', 'Nara', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (8, '2026-10-04', '(not set)', 'Japan', 'Tokyo', 'Android', 1, 2, 10, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (9, '2026-10-04', '(not set)', 'Japan', 'Tokyo', 'iOS', 2, 3, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (10, '2026-10-04', 'Chiyoda City', 'Japan', 'Tokyo', 'iOS', 1, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (11, '2026-10-04', 'Hiroshima', 'Japan', 'Hiroshima', 'iOS', 1, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (12, '2026-10-04', 'Ichihara', 'Japan', 'Chiba', 'Android', 1, 1, 6, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (13, '2026-10-04', 'Kashiba', 'Japan', 'Nara', 'iOS', 0, 2, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (14, '2026-10-04', 'Kawasaki', 'Japan', 'Kanagawa', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (15, '2026-10-04', 'Kishiwada', 'Japan', 'Osaka', 'Android', 0, 1, 3, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (16, '2026-10-04', 'Kobe', 'Japan', 'Hyogo', 'Android', 2, 1, 5, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (17, '2026-10-04', 'Kobe', 'Japan', 'Hyogo', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (18, '2026-10-04', 'Kyoto', 'Japan', 'Kyoto', 'Android', 1, 0, 4, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (19, '2026-10-04', 'Kyoto', 'Japan', 'Kyoto', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (20, '2026-10-04', 'Nagoya', 'Japan', 'Aichi', 'Android', 1, 1, 6, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (21, '2026-10-04', 'Nagoya', 'Japan', 'Aichi', 'iOS', 2, 2, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (22, '2026-10-04', 'Nara', 'Japan', 'Nara', 'Android', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (23, '2026-10-04', 'Nara', 'Japan', 'Nara', 'iOS', 1, 3, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (24, '2026-10-04', 'Osaka', 'Japan', 'Osaka', 'Android', 1, 2, 28, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (25, '2026-10-04', 'Osaka', 'Japan', 'Osaka', 'iOS', 2, 4, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (26, '2026-10-04', 'Sakai', 'Japan', 'Osaka', 'Android', 0, 0, 2, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (27, '2026-10-04', 'Suginami City', 'Japan', 'Tokyo', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (28, '2026-10-04', 'Yao', 'Japan', 'Osaka', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (29, '2026-10-05', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 1, 5, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (30, '2026-10-05', 'Kashiba', 'Japan', 'Nara', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (31, '2026-10-05', 'Kashihara', 'Japan', 'Nara', 'iOS', 1, 0, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (32, '2026-10-05', 'Kobe', 'Japan', 'Hyogo', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (33, '2026-10-05', 'Nagoya', 'Japan', 'Aichi', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (34, '2026-10-05', 'Nara', 'Japan', 'Nara', 'Android', 0, 1, 2, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (35, '2026-10-05', 'Nara', 'Japan', 'Nara', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (36, '2026-10-05', 'Osaka', 'Japan', 'Osaka', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (37, '2026-10-06', '(not set)', 'Japan', 'Tokyo', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (38, '2026-10-06', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 1, 5, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (39, '2026-10-07', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 2, 5, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (40, '2026-10-07', 'Nagoya', 'Japan', 'Aichi', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (41, '2026-10-08', 'Osaka', 'Japan', 'Osaka', 'Android', 0, 1, 2, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (42, '2026-10-09', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 1, 5, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (43, '2026-10-09', 'Osaka', 'Japan', 'Osaka', 'Android', 0, 1, 2, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (44, '2026-10-09', 'Osaka', 'Japan', 'Osaka', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (45, '2026-10-10', 'Saitama', 'Japan', 'Saitama', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (46, '2026-10-11', '(not set)', 'Japan', 'Tokyo', 'Android', 0, 0, 1, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (47, '2026-10-11', '(not set)', 'Japan', 'Tokyo', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (48, '2026-10-12', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 1, 5, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (49, '2026-10-12', 'Iruma', 'Japan', 'Saitama', 'Android', 1, 0, 6, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (50, '2026-10-12', 'Osaka', 'Japan', 'Osaka', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (51, '2026-10-13', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 1, 5, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (52, '2026-10-13', 'Bengaluru', 'India', 'Karnataka', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (53, '2026-10-13', 'Kashiba', 'Japan', 'Nara', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (54, '2026-10-13', 'Kyoto', 'Japan', 'Kyoto', 'iOS', 1, 0, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (55, '2026-10-13', 'Shinjuku City', 'Japan', 'Tokyo', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (56, '2026-10-14', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 2, 12, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (57, '2026-10-14', 'Nara', 'Japan', 'Nara', 'Android', 0, 1, 2, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (58, '2026-10-15', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 1, 7, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (59, '2026-10-15', 'Bengaluru', 'India', 'Karnataka', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (60, '2026-10-15', 'Nara', 'Japan', 'Nara', 'iOS', 1, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (61, '2026-10-16', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 1, 5, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (62, '2026-10-16', 'Kashiba', 'Japan', 'Nara', 'Android', 1, 0, 2, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (63, '2026-10-16', 'Kitakyushu', 'Japan', 'Fukuoka', 'Android', 0, 1, 2, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (64, '2026-10-17', 'Kashiba', 'Japan', 'Nara', 'Android', 0, 1, 4, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (65, '2026-10-17', 'Nara', 'Japan', 'Nara', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (66, '2026-10-18', '(not set)', 'Japan', 'Tokyo', 'Android', 0, 1, 2, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (67, '2026-10-18', 'Kashihara', 'Japan', 'Nara', 'Android', 0, 1, 4, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (68, '2026-10-19', 'Kashiba', 'Japan', 'Nara', 'Android', 0, 1, 2, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (69, '2026-10-19', 'Shinjuku City', 'Japan', 'Tokyo', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (70, '2026-10-20', 'Echizen', 'Japan', 'Fukui', 'Android', 0, 1, 2, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (71, '2026-10-20', 'Kashiba', 'Japan', 'Nara', 'Android', 0, 2, 4, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (72, '2026-10-20', 'Kitanagoya', 'Japan', 'Aichi', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (73, '2026-10-20', 'Osaka', 'Japan', 'Osaka', 'Android', 0, 1, 2, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (74, '2026-10-21', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 1, 5, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (75, '2026-10-21', 'Kobe', 'Japan', 'Hyogo', 'Android', 0, 1, 2, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (76, '2026-10-21', 'Nara', 'Japan', 'Nara', 'iOS', 0, 2, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (77, '2026-10-21', 'Sabae', 'Japan', 'Fukui', 'Android', 0, 1, 2, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (78, '2026-10-22', 'Amagasaki', 'Japan', 'Hyogo', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (79, '2026-10-22', 'Bengaluru', 'India', 'Karnataka', 'Android', 2, 3, 13, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (80, '2026-10-22', 'Bengaluru', 'India', 'Karnataka', 'iOS', 1, 0, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (81, '2026-10-23', '(not set)', 'Japan', 'Tokyo', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (82, '2026-10-23', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 1, 5, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (83, '2026-10-24', 'Kanazawa', 'Japan', 'Ishikawa', 'iOS', 1, 0, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (84, '2026-10-25', '(not set)', 'Japan', 'Tokyo', 'Android', 0, 1, 2, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (85, '2026-10-25', 'Nara', 'Japan', 'Nara', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (86, '2026-10-26', 'Nara', 'Japan', 'Nara', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (87, '2026-10-26', 'Osaka', 'Japan', 'Osaka', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (88, '2026-10-26', 'Setagaya City', 'Japan', 'Tokyo', 'Android', 0, 1, 1, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (89, '2026-10-27', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 3, 14, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (90, '2026-10-27', 'Guayaquil', 'Ecuador', 'Guayas', 'Android', 1, 0, 6, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (91, '2026-10-27', 'Nara', 'Japan', 'Nara', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (92, '2026-10-27', 'Osaka', 'Japan', 'Osaka', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (93, '2026-10-27', 'Toyama', 'Japan', 'Toyama', 'iOS', 1, 0, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (94, '2026-10-28', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 3, 9, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (95, '2026-10-28', 'Nagoya', 'Japan', 'Aichi', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (96, '2026-10-28', 'Nara', 'Japan', 'Nara', 'iOS', 1, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (97, '2026-10-29', 'Bengaluru', 'India', 'Karnataka', 'Android', 0, 2, 6, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (98, '2026-10-29', 'Shizuoka', 'Japan', 'Shizuoka', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (99, '2026-10-30', 'Bengaluru', 'India', 'Karnataka', 'Android', 1, 3, 19, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (100, '2026-10-30', 'Bengaluru', 'India', 'Karnataka', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (101, '2026-10-30', 'Nagoya', 'Japan', 'Aichi', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (102, '2026-10-30', 'Takamatsu', 'Japan', 'Kagawa', 'iOS', 0, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (103, '2026-10-31', 'Bengaluru', 'India', 'Karnataka', 'iOS', 1, 1, 0, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (104, '2026-10-31', 'Kashiba', 'Japan', 'Nara', 'Android', 0, 1, 2, '2026/10', '2026-11-04 17:11:52.148677');
INSERT INTO analytics_kashiba.location_os_analytics VALUES (105, '2026-10-31', 'Nara', 'Japan', 'Nara', 'Android', 1, 0, 4, '2026/10', '2026-11-04 17:11:52.148677');


--
-- TOC entry 3558 (class 0 OID 0)
-- Dependencies: 269
-- Name: browser_analytics_id_seq; Type: SEQUENCE SET; Schema: analytics_kashiba; Owner: superset
--

SELECT pg_catalog.setval('analytics_kashiba.browser_analytics_id_seq', 31, true);


--
-- TOC entry 3559 (class 0 OID 0)
-- Dependencies: 271
-- Name: device_user_analytics_id_seq; Type: SEQUENCE SET; Schema: analytics_kashiba; Owner: superset
--

SELECT pg_catalog.setval('analytics_kashiba.device_user_analytics_id_seq', 32, true);


--
-- TOC entry 3560 (class 0 OID 0)
-- Dependencies: 273
-- Name: location_os_analytics_id_seq; Type: SEQUENCE SET; Schema: analytics_kashiba; Owner: superset
--

SELECT pg_catalog.setval('analytics_kashiba.location_os_analytics_id_seq', 105, true);


--
-- TOC entry 3393 (class 2606 OID 115690)
-- Name: browser_analytics browser_analytics_pkey; Type: CONSTRAINT; Schema: analytics_kashiba; Owner: superset
--

ALTER TABLE ONLY analytics_kashiba.browser_analytics
    ADD CONSTRAINT browser_analytics_pkey PRIMARY KEY (id);


--
-- TOC entry 3395 (class 2606 OID 115692)
-- Name: device_user_analytics device_user_analytics_pkey; Type: CONSTRAINT; Schema: analytics_kashiba; Owner: superset
--

ALTER TABLE ONLY analytics_kashiba.device_user_analytics
    ADD CONSTRAINT device_user_analytics_pkey PRIMARY KEY (id);


--
-- TOC entry 3400 (class 2606 OID 115694)
-- Name: location_os_analytics location_os_analytics_pkey; Type: CONSTRAINT; Schema: analytics_kashiba; Owner: superset
--

ALTER TABLE ONLY analytics_kashiba.location_os_analytics
    ADD CONSTRAINT location_os_analytics_pkey PRIMARY KEY (id);


--
-- TOC entry 3396 (class 1259 OID 115695)
-- Name: idx_location_os_analytics_country; Type: INDEX; Schema: analytics_kashiba; Owner: superset
--

CREATE INDEX idx_location_os_analytics_country ON analytics_kashiba.location_os_analytics USING btree (country);


--
-- TOC entry 3397 (class 1259 OID 115696)
-- Name: idx_location_os_analytics_date; Type: INDEX; Schema: analytics_kashiba; Owner: superset
--

CREATE INDEX idx_location_os_analytics_date ON analytics_kashiba.location_os_analytics USING btree (analytics_date);


--
-- TOC entry 3398 (class 1259 OID 115697)
-- Name: idx_location_os_analytics_filter_date; Type: INDEX; Schema: analytics_kashiba; Owner: superset
--

CREATE INDEX idx_location_os_analytics_filter_date ON analytics_kashiba.location_os_analytics USING btree (filter_date);


-- Completed on 2026-11-05 05:57:40 UTC

--
-- PostgreSQL database dump complete
--

\unrestrict CosrpnoUVOgFkgg4zwSL41NtJYqZuKRuwG2rnLaq15TtPd5mwSkBuWLhjstcB3f

