--
-- PostgreSQL database dump
--

\restrict WhK8d9xZSduLZmtR1XPKSurrZGEJyJsygnUeJXUYcCWG8CQzge7UTiNWI9RstAe

-- Dumped from database version 17.7 (Ubuntu 17.7-3.pgdg24.04+1)
-- Dumped by pg_dump version 17.7 (Ubuntu 17.7-3.pgdg24.04+1)

-- Started on 2025-12-08 20:02:17 WIB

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
-- TOC entry 217 (class 1259 OID 16389)
-- Name: admins; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.admins (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    nip character varying(255) NOT NULL,
    password character varying(255) NOT NULL,
    remember_token character varying(100),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.admins OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 16394)
-- Name: admins_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.admins_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.admins_id_seq OWNER TO postgres;

--
-- TOC entry 3668 (class 0 OID 0)
-- Dependencies: 218
-- Name: admins_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.admins_id_seq OWNED BY public.admins.id;


--
-- TOC entry 219 (class 1259 OID 16395)
-- Name: barang; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.barang (
    id bigint NOT NULL,
    nama_barang character varying(255) NOT NULL,
    kode_barang character varying(255) NOT NULL,
    jumlah integer DEFAULT 0 NOT NULL,
    status character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.barang OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16401)
-- Name: barang_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.barang_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.barang_id_seq OWNER TO postgres;

--
-- TOC entry 3669 (class 0 OID 0)
-- Dependencies: 220
-- Name: barang_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.barang_id_seq OWNED BY public.barang.id;


--
-- TOC entry 221 (class 1259 OID 16402)
-- Name: cache; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cache (
    key character varying(255) NOT NULL,
    value text NOT NULL,
    expiration integer NOT NULL
);


ALTER TABLE public.cache OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 16407)
-- Name: cache_locks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cache_locks (
    key character varying(255) NOT NULL,
    owner character varying(255) NOT NULL,
    expiration integer NOT NULL
);


ALTER TABLE public.cache_locks OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16412)
-- Name: categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categories (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.categories OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 16415)
-- Name: categories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categories_id_seq OWNER TO postgres;

--
-- TOC entry 3670 (class 0 OID 0)
-- Dependencies: 224
-- Name: categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categories_id_seq OWNED BY public.categories.id;


--
-- TOC entry 225 (class 1259 OID 16416)
-- Name: divisions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.divisions (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.divisions OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 16419)
-- Name: divisions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.divisions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.divisions_id_seq OWNER TO postgres;

--
-- TOC entry 3671 (class 0 OID 0)
-- Dependencies: 226
-- Name: divisions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.divisions_id_seq OWNED BY public.divisions.id;


--
-- TOC entry 227 (class 1259 OID 16420)
-- Name: failed_jobs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.failed_jobs (
    id bigint NOT NULL,
    uuid character varying(255) NOT NULL,
    connection text NOT NULL,
    queue text NOT NULL,
    payload text NOT NULL,
    exception text NOT NULL,
    failed_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.failed_jobs OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 16426)
-- Name: failed_jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.failed_jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.failed_jobs_id_seq OWNER TO postgres;

--
-- TOC entry 3672 (class 0 OID 0)
-- Dependencies: 228
-- Name: failed_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.failed_jobs_id_seq OWNED BY public.failed_jobs.id;


--
-- TOC entry 229 (class 1259 OID 16427)
-- Name: feature_flags; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.feature_flags (
    id integer NOT NULL,
    key character varying(255) NOT NULL,
    variants text NOT NULL
);


ALTER TABLE public.feature_flags OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 16432)
-- Name: feature_flags_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.feature_flags_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.feature_flags_id_seq OWNER TO postgres;

--
-- TOC entry 3673 (class 0 OID 0)
-- Dependencies: 230
-- Name: feature_flags_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.feature_flags_id_seq OWNED BY public.feature_flags.id;


--
-- TOC entry 231 (class 1259 OID 16433)
-- Name: incomes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.incomes (
    id bigint NOT NULL,
    nama_barang character varying(255) NOT NULL,
    jumlah integer NOT NULL,
    harga_satuan numeric(10,2) NOT NULL,
    subtotal numeric(10,2) NOT NULL,
    bukti_pembayaran character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.incomes OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 16438)
-- Name: incomes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.incomes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.incomes_id_seq OWNER TO postgres;

--
-- TOC entry 3674 (class 0 OID 0)
-- Dependencies: 232
-- Name: incomes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.incomes_id_seq OWNED BY public.incomes.id;


--
-- TOC entry 233 (class 1259 OID 16439)
-- Name: job_batches; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.job_batches (
    id character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    total_jobs integer NOT NULL,
    pending_jobs integer NOT NULL,
    failed_jobs integer NOT NULL,
    failed_job_ids text NOT NULL,
    options text,
    cancelled_at integer,
    created_at integer NOT NULL,
    finished_at integer
);


ALTER TABLE public.job_batches OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 16444)
-- Name: jobs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.jobs (
    id bigint NOT NULL,
    queue character varying(255) NOT NULL,
    payload text NOT NULL,
    attempts smallint NOT NULL,
    reserved_at integer,
    available_at integer NOT NULL,
    created_at integer NOT NULL
);


ALTER TABLE public.jobs OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 16449)
-- Name: jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.jobs_id_seq OWNER TO postgres;

--
-- TOC entry 3675 (class 0 OID 0)
-- Dependencies: 235
-- Name: jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.jobs_id_seq OWNED BY public.jobs.id;


--
-- TOC entry 236 (class 1259 OID 16450)
-- Name: master_barang; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.master_barang (
    id bigint NOT NULL,
    nama_barang character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    kode_barang character varying(255),
    jumlah integer DEFAULT 0 NOT NULL,
    status character varying(255) DEFAULT 'progress'::character varying NOT NULL,
    CONSTRAINT master_barang_status_check CHECK (((status)::text = ANY (ARRAY[('progress'::character varying)::text, ('completed'::character varying)::text])))
);


ALTER TABLE public.master_barang OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 16458)
-- Name: master_barangs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.master_barangs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.master_barangs_id_seq OWNER TO postgres;

--
-- TOC entry 3676 (class 0 OID 0)
-- Dependencies: 237
-- Name: master_barangs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.master_barangs_id_seq OWNED BY public.master_barang.id;


--
-- TOC entry 238 (class 1259 OID 16459)
-- Name: migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    migration character varying(255) NOT NULL,
    batch integer NOT NULL
);


ALTER TABLE public.migrations OWNER TO postgres;

--
-- TOC entry 239 (class 1259 OID 16462)
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.migrations_id_seq OWNER TO postgres;

--
-- TOC entry 3677 (class 0 OID 0)
-- Dependencies: 239
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- TOC entry 240 (class 1259 OID 16463)
-- Name: password_reset_tokens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.password_reset_tokens (
    email character varying(255) NOT NULL,
    token character varying(255) NOT NULL,
    created_at timestamp(0) without time zone
);


ALTER TABLE public.password_reset_tokens OWNER TO postgres;

--
-- TOC entry 241 (class 1259 OID 16468)
-- Name: pegawais; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pegawais (
    id bigint NOT NULL,
    nama character varying(255) NOT NULL,
    nip character varying(255) NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    divisi_id bigint,
    user_id bigint
);


ALTER TABLE public.pegawais OWNER TO postgres;

--
-- TOC entry 242 (class 1259 OID 16473)
-- Name: pegawais_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.pegawais_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pegawais_id_seq OWNER TO postgres;

--
-- TOC entry 3678 (class 0 OID 0)
-- Dependencies: 242
-- Name: pegawais_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.pegawais_id_seq OWNED BY public.pegawais.id;


--
-- TOC entry 243 (class 1259 OID 16474)
-- Name: pengeluarans; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pengeluarans (
    id bigint NOT NULL,
    nama_toko character varying(255) NOT NULL,
    nomor_struk character varying(255) NOT NULL,
    tanggal date NOT NULL,
    daftar_barang json NOT NULL,
    total numeric(15,2),
    jumlah_item integer NOT NULL,
    bukti_pembayaran character varying(255),
    pegawai_id bigint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    nama_barang character varying(255),
    harga_satuan numeric(12,2),
    sub_total numeric(12,2),
    from_income boolean DEFAULT false NOT NULL,
    struk_id bigint,
    income_id bigint,
    tanggal_struk date,
    status character varying(255) DEFAULT 'progress'::character varying NOT NULL
);


ALTER TABLE public.pengeluarans OWNER TO postgres;

--
-- TOC entry 244 (class 1259 OID 16481)
-- Name: pengeluarans_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.pengeluarans_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pengeluarans_id_seq OWNER TO postgres;

--
-- TOC entry 3679 (class 0 OID 0)
-- Dependencies: 244
-- Name: pengeluarans_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.pengeluarans_id_seq OWNED BY public.pengeluarans.id;


--
-- TOC entry 245 (class 1259 OID 16482)
-- Name: sessions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sessions (
    id character varying(255) NOT NULL,
    user_id bigint,
    ip_address character varying(45),
    user_agent text,
    payload text NOT NULL,
    last_activity integer NOT NULL
);


ALTER TABLE public.sessions OWNER TO postgres;

--
-- TOC entry 246 (class 1259 OID 16487)
-- Name: struks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.struks (
    id bigint NOT NULL,
    nama_toko character varying(255) NOT NULL,
    nomor_struk character varying(255) NOT NULL,
    items json NOT NULL,
    total_harga numeric(15,2) NOT NULL,
    status character varying(255) DEFAULT 'progress'::character varying NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    tanggal_struk date,
    tanggal_keluar date,
    foto_struk character varying(255),
    CONSTRAINT struks_status_check CHECK (((status)::text = ANY (ARRAY[('progress'::character varying)::text, ('completed'::character varying)::text])))
);


ALTER TABLE public.struks OWNER TO postgres;

--
-- TOC entry 247 (class 1259 OID 16494)
-- Name: struks_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.struks_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.struks_id_seq OWNER TO postgres;

--
-- TOC entry 3680 (class 0 OID 0)
-- Dependencies: 247
-- Name: struks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.struks_id_seq OWNED BY public.struks.id;


--
-- TOC entry 248 (class 1259 OID 16495)
-- Name: sub_tasks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sub_tasks (
    id bigint NOT NULL,
    title character varying(255) NOT NULL,
    task_id bigint NOT NULL,
    completed boolean DEFAULT false NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.sub_tasks OWNER TO postgres;

--
-- TOC entry 249 (class 1259 OID 16499)
-- Name: sub_tasks_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.sub_tasks_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sub_tasks_id_seq OWNER TO postgres;

--
-- TOC entry 3681 (class 0 OID 0)
-- Dependencies: 249
-- Name: sub_tasks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.sub_tasks_id_seq OWNED BY public.sub_tasks.id;


--
-- TOC entry 250 (class 1259 OID 16500)
-- Name: tasks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tasks (
    id bigint NOT NULL,
    title character varying(255) NOT NULL,
    description text,
    category_id bigint NOT NULL,
    priority character varying(255) NOT NULL,
    start_date date NOT NULL,
    end_date date NOT NULL,
    completed boolean DEFAULT false NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT tasks_priority_check CHECK (((priority)::text = ANY (ARRAY[('urgent'::character varying)::text, ('high'::character varying)::text, ('medium'::character varying)::text, ('low'::character varying)::text])))
);


ALTER TABLE public.tasks OWNER TO postgres;

--
-- TOC entry 251 (class 1259 OID 16507)
-- Name: tasks_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tasks_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tasks_id_seq OWNER TO postgres;

--
-- TOC entry 3682 (class 0 OID 0)
-- Dependencies: 251
-- Name: tasks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tasks_id_seq OWNED BY public.tasks.id;


--
-- TOC entry 252 (class 1259 OID 16508)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    email character varying(255),
    email_verified_at timestamp(0) without time zone,
    password character varying(255) NOT NULL,
    remember_token character varying(100),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    role character varying(255) DEFAULT 'user'::character varying NOT NULL,
    nip character varying(8)
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 253 (class 1259 OID 16514)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- TOC entry 3683 (class 0 OID 0)
-- Dependencies: 253
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 3385 (class 2604 OID 16515)
-- Name: admins id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admins ALTER COLUMN id SET DEFAULT nextval('public.admins_id_seq'::regclass);


--
-- TOC entry 3386 (class 2604 OID 16516)
-- Name: barang id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.barang ALTER COLUMN id SET DEFAULT nextval('public.barang_id_seq'::regclass);


--
-- TOC entry 3388 (class 2604 OID 16517)
-- Name: categories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories ALTER COLUMN id SET DEFAULT nextval('public.categories_id_seq'::regclass);


--
-- TOC entry 3389 (class 2604 OID 16518)
-- Name: divisions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.divisions ALTER COLUMN id SET DEFAULT nextval('public.divisions_id_seq'::regclass);


--
-- TOC entry 3390 (class 2604 OID 16519)
-- Name: failed_jobs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs ALTER COLUMN id SET DEFAULT nextval('public.failed_jobs_id_seq'::regclass);


--
-- TOC entry 3392 (class 2604 OID 16520)
-- Name: feature_flags id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.feature_flags ALTER COLUMN id SET DEFAULT nextval('public.feature_flags_id_seq'::regclass);


--
-- TOC entry 3393 (class 2604 OID 16521)
-- Name: incomes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.incomes ALTER COLUMN id SET DEFAULT nextval('public.incomes_id_seq'::regclass);


--
-- TOC entry 3394 (class 2604 OID 16522)
-- Name: jobs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jobs ALTER COLUMN id SET DEFAULT nextval('public.jobs_id_seq'::regclass);


--
-- TOC entry 3395 (class 2604 OID 16523)
-- Name: master_barang id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.master_barang ALTER COLUMN id SET DEFAULT nextval('public.master_barangs_id_seq'::regclass);


--
-- TOC entry 3398 (class 2604 OID 16524)
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- TOC entry 3399 (class 2604 OID 16525)
-- Name: pegawais id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pegawais ALTER COLUMN id SET DEFAULT nextval('public.pegawais_id_seq'::regclass);


--
-- TOC entry 3400 (class 2604 OID 16526)
-- Name: pengeluarans id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pengeluarans ALTER COLUMN id SET DEFAULT nextval('public.pengeluarans_id_seq'::regclass);


--
-- TOC entry 3403 (class 2604 OID 16527)
-- Name: struks id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.struks ALTER COLUMN id SET DEFAULT nextval('public.struks_id_seq'::regclass);


--
-- TOC entry 3405 (class 2604 OID 16528)
-- Name: sub_tasks id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sub_tasks ALTER COLUMN id SET DEFAULT nextval('public.sub_tasks_id_seq'::regclass);


--
-- TOC entry 3407 (class 2604 OID 16529)
-- Name: tasks id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tasks ALTER COLUMN id SET DEFAULT nextval('public.tasks_id_seq'::regclass);


--
-- TOC entry 3409 (class 2604 OID 16530)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 3626 (class 0 OID 16389)
-- Dependencies: 217
-- Data for Name: admins; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.admins (id, name, nip, password, remember_token, created_at, updated_at) FROM stdin;
1	Super Admin	12345678	$2y$12$ZhSrQeJX8sEdxOxdAilyIeSd9ee1Jif1ytfWTeH0cOPtQRYv0CNHy	\N	2025-09-19 01:29:05	2025-09-19 01:29:05
\.


--
-- TOC entry 3628 (class 0 OID 16395)
-- Dependencies: 219
-- Data for Name: barang; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.barang (id, nama_barang, kode_barang, jumlah, status, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 3630 (class 0 OID 16402)
-- Dependencies: 221
-- Data for Name: cache; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cache (key, value, expiration) FROM stdin;
laravel_cache_feature_flags:all	a:0:{}	2073605357
\.


--
-- TOC entry 3631 (class 0 OID 16407)
-- Dependencies: 222
-- Data for Name: cache_locks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cache_locks (key, owner, expiration) FROM stdin;
\.


--
-- TOC entry 3632 (class 0 OID 16412)
-- Dependencies: 223
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.categories (id, name, created_at, updated_at) FROM stdin;
1	Membersihkan Rumah	2025-07-11 03:12:39	2025-07-11 03:12:39
2	Pekerjaan	2025-07-11 03:12:39	2025-07-11 03:12:39
3	Hobi	2025-07-11 03:12:39	2025-07-11 03:12:39
4	Belajar	2025-07-11 03:12:39	2025-07-11 03:12:39
5	Lain-lain	2025-07-11 03:12:39	2025-07-11 03:12:39
\.


--
-- TOC entry 3634 (class 0 OID 16416)
-- Dependencies: 225
-- Data for Name: divisions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.divisions (id, name, created_at, updated_at) FROM stdin;
1	mesin	2025-09-19 01:30:13	2025-09-19 01:30:13
4	TSI	2025-10-15 02:43:44	2025-10-15 02:43:44
\.


--
-- TOC entry 3636 (class 0 OID 16420)
-- Dependencies: 227
-- Data for Name: failed_jobs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.failed_jobs (id, uuid, connection, queue, payload, exception, failed_at) FROM stdin;
\.


--
-- TOC entry 3638 (class 0 OID 16427)
-- Dependencies: 229
-- Data for Name: feature_flags; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.feature_flags (id, key, variants) FROM stdin;
\.


--
-- TOC entry 3640 (class 0 OID 16433)
-- Dependencies: 231
-- Data for Name: incomes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.incomes (id, nama_barang, jumlah, harga_satuan, subtotal, bukti_pembayaran, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 3642 (class 0 OID 16439)
-- Dependencies: 233
-- Data for Name: job_batches; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.job_batches (id, name, total_jobs, pending_jobs, failed_jobs, failed_job_ids, options, cancelled_at, created_at, finished_at) FROM stdin;
\.


--
-- TOC entry 3643 (class 0 OID 16444)
-- Dependencies: 234
-- Data for Name: jobs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.jobs (id, queue, payload, attempts, reserved_at, available_at, created_at) FROM stdin;
\.


--
-- TOC entry 3645 (class 0 OID 16450)
-- Dependencies: 236
-- Data for Name: master_barang; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.master_barang (id, nama_barang, created_at, updated_at, kode_barang, jumlah, status) FROM stdin;
104	handphone	2025-08-01 13:39:15	2025-09-09 13:32:04	H-20250801-133915-F50	0	progress
103	Monitor 21 inch Monitor PC 2K 75 Hz IPS 178° LED	2025-08-01 02:41:37	2025-09-09 13:32:04	MIMP2HI1L-2508011407-FC	50	progress
101	meja_01	2025-07-29 03:15:13	2025-09-16 10:17:23	M-250730034454-5C1	980	progress
97	Buku gambar	2025-07-21 06:22:38	2025-09-16 12:48:09	BG-250721062238-75E	5	progress
99	laptop	2025-07-23 07:48:39	2025-09-16 12:49:18	L-250723074839-07D	122	progress
105	meja makan	2025-08-01 13:51:07	2025-09-16 12:51:28	MM-20250801-135107-3DD	129	progress
\.


--
-- TOC entry 3647 (class 0 OID 16459)
-- Dependencies: 238
-- Data for Name: migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.migrations (id, migration, batch) FROM stdin;
4	2016_01_24_154346_feature_flags	1
5	2025_06_24_143315_create_struks_table	1
6	2025_06_24_143403_create_users_table	1
7	2025_06_24_144230_add_nama_toko_to_struks_table	1
8	2025_06_25_124237_create_master_barangs_table	1
9	2025_06_26_055143_create_pegawais_table	1
10	2025_06_30_07037_create_pengeluarans_table	1
11	2025_06_30_074230_add_pegawai_id_to_pengeluarans_table	1
12	2025_07_01_160049_add_from_income_to_pengeluarans_table	2
13	2025_07_01_180039_create_incomes_table	3
14	2025_07_02_030227_add_is_used_to_struks_table	4
15	2025_07_02_060619_add_tanggal_keluar_to_struks_table	5
16	2025_07_03_065625_add_tanggal_masuk_to_pengeluarans_table	6
17	2025_07_03_101405_add_income_id_to_pengeluarans_table	7
18	2025_07_03_103404_update_tanggal_pengeluarans_table	8
19	2025_07_07_142852_add_kode_barang_to_master_barangs_table	9
20	2025_07_07_144845_drop_unique_nama_barang_from_master_barangs	10
21	2025_07_07_145601_add_unique_nama_barang_to_master_barangs	11
22	2025_07_08_022442_add_jumlah_to_master_barangs_table	12
25	2025_07_09_235517_remove_role_from_users_table	15
26	2025_07_11_030712_create_categories_table	16
27	2025_07_11_030743_create_tasks_table	16
28	2025_07_11_030818_create_sub_tasks_table	16
30	2025_07_24_044311_create_divisions_table	18
33	2025_07_25_032700_add_user_id_to_pegawais_table	21
34	2025_07_25_040620_add_user_id_to_pegawais_table	22
36	2025_07_28_142208_modify_total_nullable_in_pengeluarans_table	24
37	2025_08_13_140538_update_foreign_key_pegawai_on_pengeluarans	25
38	2025_08_19_142253_add_status_to_struks_table	26
39	2025_08_21_131813_add_status_and_struk_id_to_pengeluaran_and_struks	27
40	2025_08_21_132236_add_status_and_struk_id_to_struks_and_pengeluarans	27
41	2025_08_26_133634_add_status_to_pengeluarans_table	27
42	2025_09_09_135106_create_struks_table	28
43	2025_09_09_135329_add_tanggal_to_struks_table	29
44	2025_09_09_135432_add_foto_struk_to_struks_table	30
45	2025_09_09_135954_update_status_constraint_in_struks_table	31
46	2025_08_20_092859_rename_master_barangs_to_master_barang	32
47	0001_01_01_000000_create_users_table	33
48	0001_01_01_000001_create_cache_table	33
49	0001_01_01_000002_create_jobs_table	33
50	2025_07_09_152322_add_role_to_users_table	33
51	2025_07_09_161146_create_admins_table	33
52	2025_07_11_021925_create_barang_table	33
53	2025_07_24_061139_create_divisions_table	33
54	2025_07_24_061453_add_divisi_id_to_pegawais_table	33
55	2025_07_25_053725_modify_user_id_column_on_pegawais_table	33
56	2025_09_19_013527_add_nip_to_users_table	34
57	2025_09_19_013706_make_email_nullable_in_users_table	34
\.


--
-- TOC entry 3649 (class 0 OID 16463)
-- Dependencies: 240
-- Data for Name: password_reset_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.password_reset_tokens (email, token, created_at) FROM stdin;
\.


--
-- TOC entry 3650 (class 0 OID 16468)
-- Dependencies: 241
-- Data for Name: pegawais; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pegawais (id, nama, nip, created_at, updated_at, divisi_id, user_id) FROM stdin;
36	farhan abdilah ramadhan	45454545	2025-07-28 04:35:33	2025-09-19 01:32:07	1	\N
38	test1	12345678	2025-08-13 04:27:33	2025-09-19 05:24:33	1	\N
48	doni	11111111	2025-09-29 06:12:38	2025-09-29 06:12:38	1	5
49	abimanyu	11223344	2025-09-30 02:29:09	2025-09-30 02:29:09	1	6
53	dinda	66666666	2025-10-15 06:13:37	2025-10-15 06:13:37	4	10
55	hanz petarung	77777777	2025-10-16 03:06:02	2025-10-16 03:06:02	4	12
\.


--
-- TOC entry 3652 (class 0 OID 16474)
-- Dependencies: 243
-- Data for Name: pengeluarans; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pengeluarans (id, nama_toko, nomor_struk, tanggal, daftar_barang, total, jumlah_item, bukti_pembayaran, pegawai_id, created_at, updated_at, nama_barang, harga_satuan, sub_total, from_income, struk_id, income_id, tanggal_struk, status) FROM stdin;
204	SPK-TSI-45-001	SPK/01/08/25000001	2025-08-01	[{"nama":"K-250730030631-2DD","kode_barang":"K-250730030631-2DD","jumlah":"5"}]	\N	5	\N	36	2025-08-01 09:18:56	2025-09-09 13:30:03	\N	\N	\N	f	\N	\N	\N	completed
207	SPK-TSI-78-001	SPK/13/08/25000001	2025-08-13	[{"nama":"Buku gambar","kode_barang":"BG-250721062238-75E","jumlah":"10"}]	\N	10	\N	38	2025-08-13 12:27:27	2025-09-09 13:30:43	\N	\N	\N	f	\N	\N	\N	completed
210	SPK-TSI-78-003	SPK/09/09/25000002	2025-09-09	[{"nama":"laptop","kode_barang":"L-250723074839-07D","jumlah":"1"}]	\N	1	\N	38	2025-09-09 13:31:28	2025-09-09 13:31:44	\N	\N	\N	f	\N	\N	\N	completed
211	SPK-TSI-78-004	SPK/09/09/25000003	2025-09-09	[{"nama":"laptop","kode_barang":"L-250723074839-07D","jumlah":"51"}]	\N	51	\N	38	2025-09-09 14:19:14	2025-09-09 14:19:23	\N	\N	\N	f	\N	\N	\N	completed
212	SPK-TSI-45-002	SPK/16/09/25000001	2025-09-16	[{"nama":"M-250730034454-5C1","jumlah":"3"}]	\N	3	\N	36	2025-09-16 10:17:23	2025-09-16 10:17:23	\N	\N	\N	f	\N	\N	\N	progress
213	SPK-TSI-45-003	SPK/16/09/25000002	2025-09-16	[{"nama":"meja makan","kode_barang":"MM-20250801-135107-3DD","jumlah":"5"}]	\N	5	\N	36	2025-09-16 12:51:28	2025-09-16 12:51:51	\N	\N	\N	f	\N	\N	\N	completed
\.


--
-- TOC entry 3654 (class 0 OID 16482)
-- Dependencies: 245
-- Data for Name: sessions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sessions (id, user_id, ip_address, user_agent, payload, last_activity) FROM stdin;
F8kwadtlvvFWyulyveU0L1RHR2nEGW4dCCivYVdX	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36	YTo0OntzOjY6Il90b2tlbiI7czo0MDoiT1VUZ3ZlREFTN0ROaHVBYjF6NzAzblJ3QmlyY3V6bXNwNlowRVc1QSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyOToiaHR0cDovL2d1ZGFuZy1kYXRhLnBkYW0uZ28uaWQiO31zOjk6Il9wcmV2aW91cyI7YToxOntzOjM6InVybCI7czozNToiaHR0cDovL2d1ZGFuZy1kYXRhLnBkYW0uZ28uaWQvbG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19	1761201455
G3cQlfIyh8T1XxZWVFTptQyWv2PNWz2AbpWpU4Wz	1	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36	YTo1OntzOjY6Il90b2tlbiI7czo0MDoic280RFZ2YVJ3eTNzbWEzYWdseVR6cHhpeHhuY1U0NVBGa0M3c1F6eCI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czozNjoiaHR0cDovL21hc3Rlci1kYXRhLnBkYW0uZ28uaWQvYmFyYW5nIjt9czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly9tYXN0ZXItZGF0YS5wZGFtLmdvLmlkL3BlZ2F3YWkiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUyOiJsb2dpbl9hZG1pbl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7fQ==	1761202700
m4RHOk2ZkhKOtcVLVMza8cTuL4vM5N9lcNxW1pYf	1	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36	YTo1OntzOjY6Il90b2tlbiI7czo0MDoib3VvWTRzaVh3VDVIalBzRmVmV0F0cGgxZkh6VHh5R1F3YVVybGdTVSI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyOToiaHR0cDovL21hc3Rlci1kYXRhLnBkYW0uZ28uaWQiO31zOjk6Il9wcmV2aW91cyI7YToxOntzOjM6InVybCI7czozNzoiaHR0cDovL21hc3Rlci1kYXRhLnBkYW0uZ28uaWQvcGVnYXdhaSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTI6ImxvZ2luX2FkbWluXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTt9	1760587515
1s8Rb50l7MRoGX3boN9mBJZJGQKS9sBInRRMcVyM	1	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36	YTo1OntzOjY6Il90b2tlbiI7czo0MDoicmtSZnpEN0J3VmpQSjcwWnlLS1FlSUx6UHBqRmJ2bGNueFhVRmxQYyI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cDovLzEyNy4wLjAuMTo4MDAwIjt9czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wZWdhd2FpIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MjoibG9naW5fYWRtaW5fNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=	1760583963
i5hUGUn8lKn6pBzcP9iIHqsragtejJXChlZU9jd0	77777777	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36	YTo3OntzOjY6Il90b2tlbiI7czo0MDoiRm5pNUpITlVVV0lRWWh4dk9PaTY1TFVTdVhwelljWW1UMW5Sc1VPTSI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjc4OiJodHRwOi8vZ3VkYW5nLWRhdGEucGRhbS5nby5pZC9kYXNoYm9hcmQ/YnVsYW49MiZ0YWh1bj0yMDI1JnRpbWVfcGVyaW9kPW1vbnRobHkiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7czo4OiI3Nzc3Nzc3NyI7czoxMDoicGVnYXdhaV9pZCI7aTo1NTtzOjc6InVzZXJfaWQiO2k6MTI7fQ==	1760587541
\.


--
-- TOC entry 3655 (class 0 OID 16487)
-- Dependencies: 246
-- Data for Name: struks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.struks (id, nama_toko, nomor_struk, items, total_harga, status, created_at, updated_at, tanggal_struk, tanggal_keluar, foto_struk) FROM stdin;
3	Berkah jaya abadi	941097417JGKH5	[{"nama":"MM-20250801-135107-3DD","jumlah":"133","harga":"22"}]	2926.00	completed	2025-09-09 14:00:25	2025-09-09 14:00:25	2025-09-09	\N	\N
4	Sumber murah	555111999	[{"nama":"MM-20250801-135107-3DD","jumlah":"1","harga":"500"}]	500.00	progress	2025-09-16 10:16:32	2025-09-16 10:16:32	2025-09-16	\N	\N
5	PT JAYA SENTOSA	556677888	[{"nama":"BG-250721062238-75E","jumlah":"5","harga":"4000"}]	20000.00	progress	2025-09-16 12:48:09	2025-09-16 12:48:27	2025-09-16	\N	QMikgcmSzUsawWDdci2jXYjr2IvwGorr4Nc4uH4K.jpg
6	Berkah jaya abadi	192233555	[{"nama":"L-250723074839-07D","jumlah":"3","harga":"4000"}]	12000.00	completed	2025-09-16 12:49:18	2025-09-16 12:49:18	2025-09-16	\N	y6N505ye0Kk04OrOg68eLHg8OpkbdNoEVHG8fcAO.jpg
\.


--
-- TOC entry 3657 (class 0 OID 16495)
-- Dependencies: 248
-- Data for Name: sub_tasks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sub_tasks (id, title, task_id, completed, created_at, updated_at) FROM stdin;
1	mobilagen	3	f	2025-07-11 03:41:52	2025-07-11 03:41:52
2	pubg	3	f	2025-07-11 03:41:52	2025-07-11 03:41:52
3	nyuci lemari	4	f	2025-07-11 03:45:12	2025-07-11 03:45:12
4	nyuci gudang	4	f	2025-07-11 03:45:12	2025-07-11 03:45:12
5	masak nasi	5	f	2025-07-11 03:52:39	2025-07-11 03:52:39
6	masak pecel	5	f	2025-07-11 03:52:39	2025-07-11 03:52:39
\.


--
-- TOC entry 3659 (class 0 OID 16500)
-- Dependencies: 250
-- Data for Name: tasks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tasks (id, title, description, category_id, priority, start_date, end_date, completed, created_at, updated_at) FROM stdin;
1	Mabar	mlan	3	urgent	2025-07-11	2025-07-11	f	2025-07-11 03:36:11	2025-07-11 03:36:11
2	Mabar	mlan	3	urgent	2025-07-11	2025-07-11	f	2025-07-11 03:40:00	2025-07-11 03:40:00
3	Mabar	mlan	3	urgent	2025-07-11	2025-07-11	f	2025-07-11 03:41:52	2025-07-11 03:41:52
4	Mencuci	lumayan	3	medium	2025-07-09	2025-07-11	f	2025-07-11 03:45:12	2025-07-11 03:45:12
5	Masak	masukan deskripsi	4	low	2025-07-07	2025-07-11	f	2025-07-11 03:52:39	2025-07-11 03:52:39
\.


--
-- TOC entry 3661 (class 0 OID 16508)
-- Dependencies: 252
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, name, email, email_verified_at, password, remember_token, created_at, updated_at, role, nip) FROM stdin;
5	doni	\N	\N	$2y$12$nZhctm1MvSpLHH41sLD53OlM59G2V1pUNrg.BWhqWenKrKBEpWRj.	\N	2025-09-29 06:12:38	2025-09-29 06:12:38	user	11111111
6	abimanyu	\N	\N	$2y$12$8ka1vBWWXycFCJ6uKmh2JeRkG4FbKH/23jpmh7hTyxlieAi6jWZ3W	\N	2025-09-30 02:29:09	2025-09-30 02:29:09	user	11223344
10	dinda	\N	\N	$2y$12$FGYdZHpF0ndt2M3LXCjfsOpri6l6dilc2GfUwNIujvNTvON2na73q	\N	2025-10-15 06:13:37	2025-10-15 06:13:37	user	66666666
12	hanz petarung	\N	\N	$2y$12$gHATbuZVjxRmlXzD3pic/.PaXbXYU5Fji/SJII1uLG7U3McU79wg6	\N	2025-10-16 03:06:02	2025-10-16 03:06:02	user	77777777
\.


--
-- TOC entry 3684 (class 0 OID 0)
-- Dependencies: 218
-- Name: admins_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.admins_id_seq', 1, true);


--
-- TOC entry 3685 (class 0 OID 0)
-- Dependencies: 220
-- Name: barang_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.barang_id_seq', 1, false);


--
-- TOC entry 3686 (class 0 OID 0)
-- Dependencies: 224
-- Name: categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.categories_id_seq', 5, true);


--
-- TOC entry 3687 (class 0 OID 0)
-- Dependencies: 226
-- Name: divisions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.divisions_id_seq', 4, true);


--
-- TOC entry 3688 (class 0 OID 0)
-- Dependencies: 228
-- Name: failed_jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.failed_jobs_id_seq', 1, false);


--
-- TOC entry 3689 (class 0 OID 0)
-- Dependencies: 230
-- Name: feature_flags_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.feature_flags_id_seq', 1, false);


--
-- TOC entry 3690 (class 0 OID 0)
-- Dependencies: 232
-- Name: incomes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.incomes_id_seq', 1, false);


--
-- TOC entry 3691 (class 0 OID 0)
-- Dependencies: 235
-- Name: jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.jobs_id_seq', 1, false);


--
-- TOC entry 3692 (class 0 OID 0)
-- Dependencies: 237
-- Name: master_barangs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.master_barangs_id_seq', 108, true);


--
-- TOC entry 3693 (class 0 OID 0)
-- Dependencies: 239
-- Name: migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.migrations_id_seq', 57, true);


--
-- TOC entry 3694 (class 0 OID 0)
-- Dependencies: 242
-- Name: pegawais_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pegawais_id_seq', 55, true);


--
-- TOC entry 3695 (class 0 OID 0)
-- Dependencies: 244
-- Name: pengeluarans_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pengeluarans_id_seq', 213, true);


--
-- TOC entry 3696 (class 0 OID 0)
-- Dependencies: 247
-- Name: struks_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.struks_id_seq', 6, true);


--
-- TOC entry 3697 (class 0 OID 0)
-- Dependencies: 249
-- Name: sub_tasks_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.sub_tasks_id_seq', 6, true);


--
-- TOC entry 3698 (class 0 OID 0)
-- Dependencies: 251
-- Name: tasks_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tasks_id_seq', 5, true);


--
-- TOC entry 3699 (class 0 OID 0)
-- Dependencies: 253
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 12, true);


--
-- TOC entry 3415 (class 2606 OID 16532)
-- Name: admins admins_nip_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admins
    ADD CONSTRAINT admins_nip_unique UNIQUE (nip);


--
-- TOC entry 3417 (class 2606 OID 16534)
-- Name: admins admins_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admins
    ADD CONSTRAINT admins_pkey PRIMARY KEY (id);


--
-- TOC entry 3419 (class 2606 OID 16536)
-- Name: barang barang_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.barang
    ADD CONSTRAINT barang_pkey PRIMARY KEY (id);


--
-- TOC entry 3423 (class 2606 OID 16538)
-- Name: cache_locks cache_locks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cache_locks
    ADD CONSTRAINT cache_locks_pkey PRIMARY KEY (key);


--
-- TOC entry 3421 (class 2606 OID 16540)
-- Name: cache cache_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cache
    ADD CONSTRAINT cache_pkey PRIMARY KEY (key);


--
-- TOC entry 3425 (class 2606 OID 16542)
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- TOC entry 3427 (class 2606 OID 16544)
-- Name: divisions divisions_name_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.divisions
    ADD CONSTRAINT divisions_name_unique UNIQUE (name);


--
-- TOC entry 3429 (class 2606 OID 16546)
-- Name: divisions divisions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.divisions
    ADD CONSTRAINT divisions_pkey PRIMARY KEY (id);


--
-- TOC entry 3431 (class 2606 OID 16548)
-- Name: failed_jobs failed_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_pkey PRIMARY KEY (id);


--
-- TOC entry 3433 (class 2606 OID 16550)
-- Name: failed_jobs failed_jobs_uuid_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_uuid_unique UNIQUE (uuid);


--
-- TOC entry 3435 (class 2606 OID 16552)
-- Name: feature_flags feature_flags_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.feature_flags
    ADD CONSTRAINT feature_flags_pkey PRIMARY KEY (id);


--
-- TOC entry 3437 (class 2606 OID 16554)
-- Name: incomes incomes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.incomes
    ADD CONSTRAINT incomes_pkey PRIMARY KEY (id);


--
-- TOC entry 3439 (class 2606 OID 16556)
-- Name: job_batches job_batches_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.job_batches
    ADD CONSTRAINT job_batches_pkey PRIMARY KEY (id);


--
-- TOC entry 3441 (class 2606 OID 16558)
-- Name: jobs jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jobs
    ADD CONSTRAINT jobs_pkey PRIMARY KEY (id);


--
-- TOC entry 3444 (class 2606 OID 16560)
-- Name: master_barang master_barangs_nama_barang_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.master_barang
    ADD CONSTRAINT master_barangs_nama_barang_unique UNIQUE (nama_barang);


--
-- TOC entry 3446 (class 2606 OID 16562)
-- Name: master_barang master_barangs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.master_barang
    ADD CONSTRAINT master_barangs_pkey PRIMARY KEY (id);


--
-- TOC entry 3448 (class 2606 OID 16564)
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- TOC entry 3450 (class 2606 OID 16566)
-- Name: password_reset_tokens password_reset_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_pkey PRIMARY KEY (email);


--
-- TOC entry 3452 (class 2606 OID 16568)
-- Name: pegawais pegawais_nip_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pegawais
    ADD CONSTRAINT pegawais_nip_unique UNIQUE (nip);


--
-- TOC entry 3454 (class 2606 OID 16570)
-- Name: pegawais pegawais_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pegawais
    ADD CONSTRAINT pegawais_pkey PRIMARY KEY (id);


--
-- TOC entry 3456 (class 2606 OID 16572)
-- Name: pengeluarans pengeluarans_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pengeluarans
    ADD CONSTRAINT pengeluarans_pkey PRIMARY KEY (id);


--
-- TOC entry 3459 (class 2606 OID 16574)
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- TOC entry 3462 (class 2606 OID 16576)
-- Name: struks struks_nomor_struk_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.struks
    ADD CONSTRAINT struks_nomor_struk_unique UNIQUE (nomor_struk);


--
-- TOC entry 3464 (class 2606 OID 16578)
-- Name: struks struks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.struks
    ADD CONSTRAINT struks_pkey PRIMARY KEY (id);


--
-- TOC entry 3466 (class 2606 OID 16580)
-- Name: sub_tasks sub_tasks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sub_tasks
    ADD CONSTRAINT sub_tasks_pkey PRIMARY KEY (id);


--
-- TOC entry 3468 (class 2606 OID 16582)
-- Name: tasks tasks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_pkey PRIMARY KEY (id);


--
-- TOC entry 3470 (class 2606 OID 16584)
-- Name: users users_email_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_unique UNIQUE (email);


--
-- TOC entry 3472 (class 2606 OID 16586)
-- Name: users users_nip_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_nip_unique UNIQUE (nip);


--
-- TOC entry 3474 (class 2606 OID 16588)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 3442 (class 1259 OID 16589)
-- Name: jobs_queue_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX jobs_queue_index ON public.jobs USING btree (queue);


--
-- TOC entry 3457 (class 1259 OID 16590)
-- Name: sessions_last_activity_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX sessions_last_activity_index ON public.sessions USING btree (last_activity);


--
-- TOC entry 3460 (class 1259 OID 16591)
-- Name: sessions_user_id_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX sessions_user_id_index ON public.sessions USING btree (user_id);


--
-- TOC entry 3475 (class 2606 OID 16592)
-- Name: pegawais pegawais_divisi_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pegawais
    ADD CONSTRAINT pegawais_divisi_id_foreign FOREIGN KEY (divisi_id) REFERENCES public.divisions(id) ON DELETE SET NULL;


--
-- TOC entry 3476 (class 2606 OID 16597)
-- Name: pegawais pegawais_user_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pegawais
    ADD CONSTRAINT pegawais_user_id_foreign FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 3477 (class 2606 OID 16602)
-- Name: pengeluarans pengeluarans_income_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pengeluarans
    ADD CONSTRAINT pengeluarans_income_id_foreign FOREIGN KEY (income_id) REFERENCES public.incomes(id) ON DELETE SET NULL;


--
-- TOC entry 3478 (class 2606 OID 16607)
-- Name: pengeluarans pengeluarans_pegawai_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pengeluarans
    ADD CONSTRAINT pengeluarans_pegawai_id_foreign FOREIGN KEY (pegawai_id) REFERENCES public.pegawais(id) ON DELETE RESTRICT;


--
-- TOC entry 3479 (class 2606 OID 16612)
-- Name: sub_tasks sub_tasks_task_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sub_tasks
    ADD CONSTRAINT sub_tasks_task_id_foreign FOREIGN KEY (task_id) REFERENCES public.tasks(id) ON DELETE CASCADE;


--
-- TOC entry 3480 (class 2606 OID 16617)
-- Name: tasks tasks_category_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_category_id_foreign FOREIGN KEY (category_id) REFERENCES public.categories(id);


-- Completed on 2025-12-08 20:02:17 WIB

--
-- PostgreSQL database dump complete
--

\unrestrict WhK8d9xZSduLZmtR1XPKSurrZGEJyJsygnUeJXUYcCWG8CQzge7UTiNWI9RstAe

