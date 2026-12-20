--
-- PostgreSQL database dump
--

\restrict MElqfMBvdUSeAibTkqzGxFp4I7UkN5JmtIbUQWd46kCyUanzW0O9JvsNqS86Tpu

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

-- Started on 2026-12-06 18:17:32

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
-- TOC entry 225 (class 1259 OID 17585)
-- Name: cache; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cache (
    key character varying(255) NOT NULL,
    value text NOT NULL,
    expiration integer NOT NULL
);


ALTER TABLE public.cache OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 17596)
-- Name: cache_locks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cache_locks (
    key character varying(255) NOT NULL,
    owner character varying(255) NOT NULL,
    expiration integer NOT NULL
);


ALTER TABLE public.cache_locks OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 17638)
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
-- TOC entry 230 (class 1259 OID 17637)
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
-- TOC entry 5216 (class 0 OID 0)
-- Dependencies: 230
-- Name: failed_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.failed_jobs_id_seq OWNED BY public.failed_jobs.id;


--
-- TOC entry 239 (class 1259 OID 17770)
-- Name: instruktur; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.instruktur (
    nim_nik character varying(16) NOT NULL,
    ustadz_id character(5) NOT NULL
);


ALTER TABLE public.instruktur OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 17623)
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
-- TOC entry 228 (class 1259 OID 17608)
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
-- TOC entry 227 (class 1259 OID 17607)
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
-- TOC entry 5217 (class 0 OID 0)
-- Dependencies: 227
-- Name: jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.jobs_id_seq OWNED BY public.jobs.id;


--
-- TOC entry 240 (class 1259 OID 17787)
-- Name: kelompok_kbm; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.kelompok_kbm (
    id_kelompok character(6) NOT NULL,
    nim_nik_instruktur character varying(16) NOT NULL,
    nama_kelompok character varying(50) NOT NULL
);


ALTER TABLE public.kelompok_kbm OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 17540)
-- Name: migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    migration character varying(255) NOT NULL,
    batch integer NOT NULL
);


ALTER TABLE public.migrations OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 17539)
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
-- TOC entry 5218 (class 0 OID 0)
-- Dependencies: 219
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- TOC entry 223 (class 1259 OID 17564)
-- Name: password_reset_tokens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.password_reset_tokens (
    email character varying(255) NOT NULL,
    token character varying(255) NOT NULL,
    created_at timestamp(0) without time zone
);


ALTER TABLE public.password_reset_tokens OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 17672)
-- Name: pendaftar; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pendaftar (
    nim_nik character varying(16) NOT NULL,
    no_registrasi character(10) NOT NULL,
    nama character varying(100) NOT NULL,
    email character varying(100) NOT NULL,
    peran_daftar character varying(15) NOT NULL,
    id_program character(5) NOT NULL,
    CONSTRAINT pendaftar_peran_daftar_check CHECK (((peran_daftar)::text = ANY ((ARRAY['Santri'::character varying, 'Instruktur'::character varying])::text[])))
);


ALTER TABLE public.pendaftar OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 17695)
-- Name: persyaratan_pendaftaran; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.persyaratan_pendaftaran (
    nim_nik character varying(16) NOT NULL,
    rekaman_audio character varying(255) NOT NULL,
    bukti_following character varying(255) NOT NULL,
    bukti_twibbon character varying(255) NOT NULL
);


ALTER TABLE public.persyaratan_pendaftaran OWNER TO postgres;

--
-- TOC entry 243 (class 1259 OID 17846)
-- Name: presensi_kbm; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.presensi_kbm (
    id_presensi bigint NOT NULL,
    id_kelompok character(6) NOT NULL,
    nim_nik_santri character varying(16) NOT NULL,
    pertemuan_ke integer NOT NULL,
    tanggal_kbm date NOT NULL,
    status_kehadiran character varying(15) NOT NULL,
    catatan_materi text,
    CONSTRAINT presensi_kbm_status_kehadiran_check CHECK (((status_kehadiran)::text = ANY ((ARRAY['Hadir'::character varying, 'Izin'::character varying, 'Sakit'::character varying, 'Alpha'::character varying])::text[])))
);


ALTER TABLE public.presensi_kbm OWNER TO postgres;

--
-- TOC entry 242 (class 1259 OID 17845)
-- Name: presensi_kbm_id_presensi_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.presensi_kbm_id_presensi_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.presensi_kbm_id_presensi_seq OWNER TO postgres;

--
-- TOC entry 5219 (class 0 OID 0)
-- Dependencies: 242
-- Name: presensi_kbm_id_presensi_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.presensi_kbm_id_presensi_seq OWNED BY public.presensi_kbm.id_presensi;


--
-- TOC entry 232 (class 1259 OID 17656)
-- Name: program; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.program (
    id_program character(5) NOT NULL,
    nama_program character varying(50) NOT NULL
);


ALTER TABLE public.program OWNER TO postgres;

--
-- TOC entry 241 (class 1259 OID 17802)
-- Name: santri; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.santri (
    nim_nik character varying(16) NOT NULL,
    ustadz_id character(5) NOT NULL,
    id_kelompok character(6) NOT NULL
);


ALTER TABLE public.santri OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 17711)
-- Name: seleksi; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.seleksi (
    id_seleksi character(6) NOT NULL,
    nim_nik character varying(16) NOT NULL,
    ustadz_id character(5) NOT NULL,
    tanggal_seleksi date DEFAULT CURRENT_DATE NOT NULL
);


ALTER TABLE public.seleksi OWNER TO postgres;

--
-- TOC entry 238 (class 1259 OID 17750)
-- Name: seleksi_instruktur; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.seleksi_instruktur (
    id_seleksi character(6) NOT NULL,
    nilai_microteaching numeric(5,2) NOT NULL,
    nilai_wawancara numeric(5,2) NOT NULL,
    pengalaman_mengajar text,
    hasil_seleksi character varying(20) DEFAULT 'Menunggu'::character varying NOT NULL,
    CONSTRAINT seleksi_instruktur_hasil_seleksi_check CHECK (((hasil_seleksi)::text = ANY ((ARRAY['Lulus'::character varying, 'Tidak Lulus'::character varying, 'Menunggu'::character varying])::text[]))),
    CONSTRAINT seleksi_instruktur_nilai_microteaching_check CHECK (((nilai_microteaching >= (0)::numeric) AND (nilai_microteaching <= (100)::numeric))),
    CONSTRAINT seleksi_instruktur_nilai_wawancara_check CHECK (((nilai_wawancara >= (0)::numeric) AND (nilai_wawancara <= (100)::numeric)))
);


ALTER TABLE public.seleksi_instruktur OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 17733)
-- Name: seleksi_santri; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.seleksi_santri (
    id_seleksi character(6) NOT NULL,
    nilai_makhraj numeric(5,2) NOT NULL,
    nilai_tajwid numeric(5,2) NOT NULL,
    hasil_penempatan character varying(50) NOT NULL,
    CONSTRAINT seleksi_santri_hasil_penempatan_check CHECK (((hasil_penempatan)::text = ANY ((ARRAY['Tahfiz'::character varying, 'Tahsin'::character varying])::text[]))),
    CONSTRAINT seleksi_santri_nilai_makhraj_check CHECK (((nilai_makhraj >= (0)::numeric) AND (nilai_makhraj <= (100)::numeric))),
    CONSTRAINT seleksi_santri_nilai_tajwid_check CHECK (((nilai_tajwid >= (0)::numeric) AND (nilai_tajwid <= (100)::numeric)))
);


ALTER TABLE public.seleksi_santri OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 17573)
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
-- TOC entry 222 (class 1259 OID 17550)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    email_verified_at timestamp(0) without time zone,
    password character varying(255) NOT NULL,
    remember_token character varying(100),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    role character varying(20) DEFAULT 'santri'::character varying NOT NULL,
    ustadz_id character(5),
    nim_nik character varying(16),
    must_change_password boolean DEFAULT true NOT NULL,
    CONSTRAINT users_role_check CHECK (((role)::text = ANY ((ARRAY['admin'::character varying, 'ustadz'::character varying, 'instruktur'::character varying, 'santri'::character varying])::text[])))
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 17549)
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
-- TOC entry 5220 (class 0 OID 0)
-- Dependencies: 221
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 233 (class 1259 OID 17665)
-- Name: ustadz; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ustadz (
    ustadz_id character(5) NOT NULL,
    nama character varying(100) NOT NULL
);


ALTER TABLE public.ustadz OWNER TO postgres;

--
-- TOC entry 4941 (class 2604 OID 17641)
-- Name: failed_jobs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs ALTER COLUMN id SET DEFAULT nextval('public.failed_jobs_id_seq'::regclass);


--
-- TOC entry 4940 (class 2604 OID 17611)
-- Name: jobs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jobs ALTER COLUMN id SET DEFAULT nextval('public.jobs_id_seq'::regclass);


--
-- TOC entry 4936 (class 2604 OID 17543)
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- TOC entry 4945 (class 2604 OID 17849)
-- Name: presensi_kbm id_presensi; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.presensi_kbm ALTER COLUMN id_presensi SET DEFAULT nextval('public.presensi_kbm_id_presensi_seq'::regclass);


--
-- TOC entry 4937 (class 2604 OID 17553)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 5192 (class 0 OID 17585)
-- Dependencies: 225
-- Data for Name: cache; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cache (key, value, expiration) FROM stdin;
laravel-cache-adminsekolahquran@apps.ipb.ac.id|127.0.0.1:timer	i:1796480695;	1796480695
laravel-cache-adminsekolahquran@apps.ipb.ac.id|127.0.0.1	i:1;	1796480695
\.


--
-- TOC entry 5193 (class 0 OID 17596)
-- Dependencies: 226
-- Data for Name: cache_locks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cache_locks (key, owner, expiration) FROM stdin;
\.


--
-- TOC entry 5198 (class 0 OID 17638)
-- Dependencies: 231
-- Data for Name: failed_jobs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.failed_jobs (id, uuid, connection, queue, payload, exception, failed_at) FROM stdin;
\.


--
-- TOC entry 5206 (class 0 OID 17770)
-- Dependencies: 239
-- Data for Name: instruktur; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.instruktur (nim_nik, ustadz_id) FROM stdin;
3271011203990001	UST01
3271012405000002	UST02
\.


--
-- TOC entry 5196 (class 0 OID 17623)
-- Dependencies: 229
-- Data for Name: job_batches; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.job_batches (id, name, total_jobs, pending_jobs, failed_jobs, failed_job_ids, options, cancelled_at, created_at, finished_at) FROM stdin;
\.


--
-- TOC entry 5195 (class 0 OID 17608)
-- Dependencies: 228
-- Data for Name: jobs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.jobs (id, queue, payload, attempts, reserved_at, available_at, created_at) FROM stdin;
\.


--
-- TOC entry 5207 (class 0 OID 17787)
-- Dependencies: 240
-- Data for Name: kelompok_kbm; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.kelompok_kbm (id_kelompok, nim_nik_instruktur, nama_kelompok) FROM stdin;
KBM001	3271011203990001	Halaqah Al-Fatihah
KBM002	3271012405000002	Halaqah Al-Baqarah
\.


--
-- TOC entry 5187 (class 0 OID 17540)
-- Dependencies: 220
-- Data for Name: migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.migrations (id, migration, batch) FROM stdin;
1	0001_01_01_000000_create_users_table	1
2	0001_01_01_000001_create_cache_table	1
3	0001_01_01_000002_create_jobs_table	1
4	2026_01_01_000001_create_program_table	1
5	2026_01_01_000002_create_ustadz_table	1
6	2026_01_01_000003_create_pendaftar_table	1
7	2026_01_01_000004_create_persyaratan_pendaftaran_table	1
8	2026_01_01_000005_create_seleksi_table	1
9	2026_01_01_000006_create_seleksi_santri_table	1
10	2026_01_01_000007_create_seleksi_instruktur_table	1
11	2026_01_01_000008_create_instruktur_table	1
12	2026_01_01_000009_create_kelompok_kbm_table	1
13	2026_01_01_000010_create_santri_table	1
14	2026_01_01_000011_add_role_and_relations_to_users_table	1
15	2026_01_01_000012_create_presensi_kbm_table	1
\.


--
-- TOC entry 5190 (class 0 OID 17564)
-- Dependencies: 223
-- Data for Name: password_reset_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.password_reset_tokens (email, token, created_at) FROM stdin;
\.


--
-- TOC entry 5201 (class 0 OID 17672)
-- Dependencies: 234
-- Data for Name: pendaftar; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pendaftar (nim_nik, no_registrasi, nama, email, peran_daftar, id_program) FROM stdin;
3271011203990001	SQ26-00001	Fajar Nugroho	fajar.nugroho@apps.ipb.ac.id	Instruktur	PRG01
3271012405000002	SQ26-00002	Siti Aisyah Rahma	aisyah.rahma@apps.ipb.ac.id	Instruktur	PRG02
3271011508010003	SQ26-00003	Hafizh Al-Baihaqi	hafizh.baihaqi@apps.ipb.ac.id	Instruktur	PRG01
G6401221001	SQ26-00004	Zaid Abdullah	zaid.abdullah@apps.ipb.ac.id	Santri	PRG01
G6401221002	SQ26-00005	Nadia Khairunnisa	nadia.khairunnisa@apps.ipb.ac.id	Santri	PRG02
G6401221003	SQ26-00006	Rizky Ramadhan	rizky.ramadhan@apps.ipb.ac.id	Santri	PRG01
G6401231004	SQ26-00007	Salma Salsabila	salma.salsabila@apps.ipb.ac.id	Santri	PRG02
G6401231005	SQ26-00008	Farhan Hakim	farhan.hakim@apps.ipb.ac.id	Santri	PRG01
M0403251051	SQ26-00009	Achmad Niedzar	ahmdnzr07@gmail.com	Santri	PRG01
M0403251000	SQ26-00010	Budi	budigaming123@gmail.com	Santri	PRG03
\.


--
-- TOC entry 5202 (class 0 OID 17695)
-- Dependencies: 235
-- Data for Name: persyaratan_pendaftaran; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.persyaratan_pendaftaran (nim_nik, rekaman_audio, bukti_following, bukti_twibbon) FROM stdin;
3271011203990001	https://drive.google.com/file/d/audio-sq26-00001	https://drive.google.com/file/d/follow-sq26-00001	https://drive.google.com/file/d/twibbon-sq26-00001
3271012405000002	https://drive.google.com/file/d/audio-sq26-00002	https://drive.google.com/file/d/follow-sq26-00002	https://drive.google.com/file/d/twibbon-sq26-00002
3271011508010003	https://drive.google.com/file/d/audio-sq26-00003	https://drive.google.com/file/d/follow-sq26-00003	https://drive.google.com/file/d/twibbon-sq26-00003
G6401221001	https://drive.google.com/file/d/audio-sq26-00004	https://drive.google.com/file/d/follow-sq26-00004	https://drive.google.com/file/d/twibbon-sq26-00004
G6401221002	https://drive.google.com/file/d/audio-sq26-00005	https://drive.google.com/file/d/follow-sq26-00005	https://drive.google.com/file/d/twibbon-sq26-00005
G6401221003	https://drive.google.com/file/d/audio-sq26-00006	https://drive.google.com/file/d/follow-sq26-00006	https://drive.google.com/file/d/twibbon-sq26-00006
G6401231004	https://drive.google.com/file/d/audio-sq26-00007	https://drive.google.com/file/d/follow-sq26-00007	https://drive.google.com/file/d/twibbon-sq26-00007
G6401231005	https://drive.google.com/file/d/audio-sq26-00008	https://drive.google.com/file/d/follow-sq26-00008	https://drive.google.com/file/d/twibbon-sq26-00008
M0403251051	https://drive	https://drive	https://drive
M0403251000	https://drive-audio	https://drive-medsos	https://drive-twibbon
\.


--
-- TOC entry 5210 (class 0 OID 17846)
-- Dependencies: 243
-- Data for Name: presensi_kbm; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.presensi_kbm (id_presensi, id_kelompok, nim_nik_santri, pertemuan_ke, tanggal_kbm, status_kehadiran, catatan_materi) FROM stdin;
1	KBM001	G6401221001	1	2026-11-20	Hadir	Makharijul Huruf Al-Jauf & Al-Halq
2	KBM001	G6401221003	1	2026-11-20	Hadir	Makharijul Huruf Al-Jauf & Al-Halq
3	KBM001	G6401221001	2	2026-11-27	Hadir	Sifatul Huruf & Praktik Surah Al-Fatihah
4	KBM001	G6401221003	2	2026-11-27	Izin	Sifatul Huruf & Praktik Surah Al-Fatihah
5	KBM002	G6401221002	1	2026-11-30	Hadir	Murajaah Juz 30 & Setoran An-Naba 1-20
7	KBM002	G6401221002	2	2026-12-04	Hadir	\N
\.


--
-- TOC entry 5199 (class 0 OID 17656)
-- Dependencies: 232
-- Data for Name: program; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.program (id_program, nama_program) FROM stdin;
PRG01	Tahsin
PRG02	Tahfiz
PRG03	Bahasa Arab
\.


--
-- TOC entry 5208 (class 0 OID 17802)
-- Dependencies: 241
-- Data for Name: santri; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.santri (nim_nik, ustadz_id, id_kelompok) FROM stdin;
G6401221001	UST01	KBM001
G6401221002	UST02	KBM002
G6401221003	UST01	KBM001
G6401231005	UST01	KBM001
\.


--
-- TOC entry 5203 (class 0 OID 17711)
-- Dependencies: 236
-- Data for Name: seleksi; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.seleksi (id_seleksi, nim_nik, ustadz_id, tanggal_seleksi) FROM stdin;
SEL001	3271011203990001	UST01	2026-11-10
SEL002	3271012405000002	UST02	2026-11-10
SEL004	G6401221001	UST01	2026-11-12
SEL005	G6401221002	UST02	2026-11-12
SEL006	G6401221003	UST01	2026-11-13
SEL007	G6401231004	UST02	2026-11-28
SEL009	G6401231005	UST01	2026-12-03
SEL003	3271011508010003	UST01	2026-11-15
SEL008	M0403251051	UST01	2026-12-04
\.


--
-- TOC entry 5205 (class 0 OID 17750)
-- Dependencies: 238
-- Data for Name: seleksi_instruktur; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.seleksi_instruktur (id_seleksi, nilai_microteaching, nilai_wawancara, pengalaman_mengajar, hasil_seleksi) FROM stdin;
SEL001	92.50	90.00	Mengajar Tahsin 3 tahun di LDK Al-Hurriyyah IPB	Lulus
SEL002	94.00	91.50	Hafizah 30 Juz, pembina halaqah Tahfiz mahasiswa	Lulus
SEL003	78.00	80.00	Asisten mentor PAI IPB	Menunggu
\.


--
-- TOC entry 5204 (class 0 OID 17733)
-- Dependencies: 237
-- Data for Name: seleksi_santri; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.seleksi_santri (id_seleksi, nilai_makhraj, nilai_tajwid, hasil_penempatan) FROM stdin;
SEL004	85.00	82.50	Tahsin
SEL005	91.00	89.00	Tahfiz
SEL006	79.50	80.00	Tahsin
SEL008	90.00	90.00	Tahsin
SEL009	90.00	90.00	Tahsin
\.


--
-- TOC entry 5191 (class 0 OID 17573)
-- Dependencies: 224
-- Data for Name: sessions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sessions (id, user_id, ip_address, user_agent, payload, last_activity) FROM stdin;
QESvfzNnai3DLxflAT0WPwu6fcxAA86KOASiMEY8	3	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	YTo1OntzOjY6Il90b2tlbiI7czo0MDoiTFlZc2R1S3VUQU52czFNRFFSVm4zNmhQcEduSUJma1RnY1VxbTFTZSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9zYW50cmkiO3M6NToicm91dGUiO3M6MTg6ImFkbWluLnNhbnRyaS5pbmRleCI7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjM7czoxNzoicGFzc3dvcmRfaGFzaF93ZWIiO3M6NjQ6IjM1MmZkZjE4YzI1ZDAwZTFiNzA2YWMzZWUxNjhjMDlkMjhkNWEwZDI1ZjZmZjg4YmUwZTg1NWU0Y2RmZjBhMWQiO30=	1796398940
C7BjH6lSlee9pCo0trrdWM8WhQ5Ug1j7XPlg6QCW	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	YTozOntzOjY6Il90b2tlbiI7czo0MDoiY0QwNXF5NnY5TTZ2bmVIdHNFY0RCdmZ6dmJacU9HTndNWlc5dllUSyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9jZWstc3RhdHVzP3E9U1EyNi0wMDAxMCI7czo1OiJyb3V0ZSI7czoxNzoicHVibGlrLmNlay1zdGF0dXMiO319	1796481163
W7iktJiZgkeuvTTsL0rCGk8BxP5IpdmQfqprVgGe	3	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	YTo1OntzOjY6Il90b2tlbiI7czo0MDoiQ0l3Smw2czBWR0VpcVJaZEtSR29mMzk5VnNFWjJPeHBONEE3VkhyUiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9sYXBvcmFuP3RhYj0xIjtzOjU6InJvdXRlIjtzOjE5OiJhZG1pbi5sYXBvcmFuLmluZGV4Ijt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MztzOjE3OiJwYXNzd29yZF9oYXNoX3dlYiI7czo2NDoiMzUyZmRmMThjMjVkMDBlMWI3MDZhYzNlZTE2OGMwOWQyOGQ1YTBkMjVmNmZmODhiZTBlODU1ZTRjZGZmMGExZCI7fQ==	1796481777
VPWyFihm5btBXNFJ1kigDTrqWq9qVu4pZmqVjnmj	1	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	YTo1OntzOjY6Il90b2tlbiI7czo0MDoia1RObndvZGhQVmZmN1BKRWZOVm11bEtiOUR0Sm1SalBtZUE3aXVCVyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7czoxNzoicGFzc3dvcmRfaGFzaF93ZWIiO3M6NjQ6IjZhMzM1MDBmNGU0MjQ3MjMwMWZlZWU3ZWU1Y2FmNmQzZmZmOWVlOWJmMTM0ZGRkOGQ5MTcxNDYwNWEwM2QyN2IiO30=	1796388008
uadfstA8Hpfs3PlJNJrJlPLD97iB3tZtnCX4dQOc	\N	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ2wyWEpxNjVRc2lrV2E2MVA3d0ZlMkpjTTZPQmZnYjI2bGxMR2ZWUiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7czo1OiJyb3V0ZSI7czo1OiJsb2dpbiI7fX0=	1796452784
2f9e10QIVviWHH6QLtzUVakgcPrO251pl2q5cqJL	3	127.0.0.1	Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36	YTo1OntzOjY6Il90b2tlbiI7czo0MDoiRnNnd29sV1dtb2Jhd3IxeDE1WFJhOU1saXBtVkdmbEpBVWRtUkpCNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9wZW5kYWZ0YXIiO3M6NToicm91dGUiO3M6MjE6ImFkbWluLnBlbmRhZnRhci5pbmRleCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjM7czoxNzoicGFzc3dvcmRfaGFzaF93ZWIiO3M6NjQ6IjM1MmZkZjE4YzI1ZDAwZTFiNzA2YWMzZWUxNjhjMDlkMjhkNWEwZDI1ZjZmZjg4YmUwZTg1NWU0Y2RmZjBhMWQiO30=	1796554924
\.


--
-- TOC entry 5189 (class 0 OID 17550)
-- Dependencies: 222
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, name, email, email_verified_at, password, remember_token, created_at, updated_at, role, ustadz_id, nim_nik, must_change_password) FROM stdin;
9	Achmad Niedzar	ahmdnzr07@gmail.com	\N	$2y$12$zV.6CM2INqb87SZXCq/dzunky1F6OEGVjCk4w7/jVtpJSv0M999wu	\N	2026-12-03 08:08:09	2026-12-03 08:08:09	santri	\N	M0403251051	t
10	Farhan Hakim	farhan.hakim@apps.ipb.ac.id	\N	$2y$12$EzS1WnZj.0T8ojC9xHNE9ek1FGHRa.ScMHvqHsYr9VNNUmxqoYuTy	\N	2026-12-03 09:14:46	2026-12-03 09:14:46	santri	\N	G6401231005	t
1	Ustadz Ahmad Fauzan, Lc.	ahmad.fauzan@sekolahquran.ipb.ac.id	2026-12-04 12:39:35	$2y$12$ZEYWqa4ej1v6ZJSi/XFyRO6ensQ61jMc2pLFNBF/c.2KfU8StNse.	\N	2026-11-27 03:55:42	2026-12-04 12:39:35	ustadz	UST01	\N	f
2	Ustadz Muhammad Ridwan, M.Ag.	m.ridwan@sekolahquran.ipb.ac.id	2026-12-04 12:39:35	$2y$12$O3wMbDpCKVZEQ1Ra64lL4evunw2EeEnS.JPG7wh97WSdckdkyDH/m	\N	2026-11-27 03:55:42	2026-12-04 12:39:35	ustadz	UST02	\N	f
3	Admin Sekolah Qur'an	admin@sekolahquran.ipb.ac.id	2026-12-04 12:39:35	$2y$12$51gE/ANZ9R6zWm0/IV.gM.UAYndggYGWZlk6yahPLkh3a8spVJIm2	\N	2026-11-27 03:55:42	2026-12-04 12:39:35	admin	\N	\N	f
4	Fajar Nugroho	fajar.nugroho@apps.ipb.ac.id	2026-12-04 12:39:36	$2y$12$WnsUOSzlzTYhCL1WqW8/CeRbzBGlmrBiOhp88pIxs2F7S9o4HJrF2	\N	2026-11-27 03:55:42	2026-12-04 12:39:36	instruktur	\N	3271011203990001	f
5	Siti Aisyah Rahma	aisyah.rahma@apps.ipb.ac.id	2026-12-04 12:39:36	$2y$12$EeOeQR5SbZX/P8ZXipsUKOdVJQNRvc/AGiJOgpTKH71f/mtF0/Al2	\N	2026-11-27 03:55:42	2026-12-04 12:39:36	instruktur	\N	3271012405000002	f
6	Zaid Abdullah	zaid.abdullah@apps.ipb.ac.id	2026-12-04 12:39:36	$2y$12$eTW4leJk0PnMJbwvr9pPqegbjCT/L9F2PMvjfk9ABXkVEBRvlSPBW	\N	2026-11-27 03:55:43	2026-12-04 12:39:36	santri	\N	G6401221001	f
7	Nadia Khairunnisa	nadia.khairunnisa@apps.ipb.ac.id	2026-12-04 12:39:36	$2y$12$KlZsWdkO2qUXu9opbeHtYuim.FGZfer.qJRpbBf66h5/YB8RDZMLu	\N	2026-11-27 03:55:43	2026-12-04 12:39:36	santri	\N	G6401221002	f
8	Rizky Ramadhan	rizky.ramadhan@apps.ipb.ac.id	2026-12-04 12:39:36	$2y$12$ZWrF6I5Ifv9ShQTSsSz55.lusl9hltuMjDyohqIKMBrivwJYjtU9.	\N	2026-11-27 03:55:43	2026-12-04 12:39:36	santri	\N	G6401221003	f
\.


--
-- TOC entry 5200 (class 0 OID 17665)
-- Dependencies: 233
-- Data for Name: ustadz; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ustadz (ustadz_id, nama) FROM stdin;
UST01	Ustadz Ahmad Fauzan, Lc.
UST02	Ustadz Muhammad Ridwan, M.Ag.
\.


--
-- TOC entry 5221 (class 0 OID 0)
-- Dependencies: 230
-- Name: failed_jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.failed_jobs_id_seq', 1, false);


--
-- TOC entry 5222 (class 0 OID 0)
-- Dependencies: 227
-- Name: jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.jobs_id_seq', 1, false);


--
-- TOC entry 5223 (class 0 OID 0)
-- Dependencies: 219
-- Name: migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.migrations_id_seq', 15, true);


--
-- TOC entry 5224 (class 0 OID 0)
-- Dependencies: 242
-- Name: presensi_kbm_id_presensi_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.presensi_kbm_id_presensi_seq', 8, true);


--
-- TOC entry 5225 (class 0 OID 0)
-- Dependencies: 221
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 10, true);


--
-- TOC entry 4976 (class 2606 OID 17605)
-- Name: cache_locks cache_locks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cache_locks
    ADD CONSTRAINT cache_locks_pkey PRIMARY KEY (key);


--
-- TOC entry 4973 (class 2606 OID 17594)
-- Name: cache cache_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cache
    ADD CONSTRAINT cache_pkey PRIMARY KEY (key);


--
-- TOC entry 4983 (class 2606 OID 17653)
-- Name: failed_jobs failed_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_pkey PRIMARY KEY (id);


--
-- TOC entry 4985 (class 2606 OID 17655)
-- Name: failed_jobs failed_jobs_uuid_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_uuid_unique UNIQUE (uuid);


--
-- TOC entry 5011 (class 2606 OID 17786)
-- Name: instruktur instruktur_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instruktur
    ADD CONSTRAINT instruktur_pkey PRIMARY KEY (nim_nik);


--
-- TOC entry 4981 (class 2606 OID 17636)
-- Name: job_batches job_batches_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.job_batches
    ADD CONSTRAINT job_batches_pkey PRIMARY KEY (id);


--
-- TOC entry 4978 (class 2606 OID 17621)
-- Name: jobs jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jobs
    ADD CONSTRAINT jobs_pkey PRIMARY KEY (id);


--
-- TOC entry 5013 (class 2606 OID 17801)
-- Name: kelompok_kbm kelompok_kbm_nama_kelompok_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.kelompok_kbm
    ADD CONSTRAINT kelompok_kbm_nama_kelompok_unique UNIQUE (nama_kelompok);


--
-- TOC entry 5015 (class 2606 OID 17799)
-- Name: kelompok_kbm kelompok_kbm_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.kelompok_kbm
    ADD CONSTRAINT kelompok_kbm_pkey PRIMARY KEY (id_kelompok);


--
-- TOC entry 4956 (class 2606 OID 17548)
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- TOC entry 4966 (class 2606 OID 17572)
-- Name: password_reset_tokens password_reset_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_pkey PRIMARY KEY (email);


--
-- TOC entry 4993 (class 2606 OID 17692)
-- Name: pendaftar pendaftar_email_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pendaftar
    ADD CONSTRAINT pendaftar_email_unique UNIQUE (email);


--
-- TOC entry 4997 (class 2606 OID 17689)
-- Name: pendaftar pendaftar_no_registrasi_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pendaftar
    ADD CONSTRAINT pendaftar_no_registrasi_unique UNIQUE (no_registrasi);


--
-- TOC entry 4999 (class 2606 OID 17687)
-- Name: pendaftar pendaftar_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pendaftar
    ADD CONSTRAINT pendaftar_pkey PRIMARY KEY (nim_nik);


--
-- TOC entry 5001 (class 2606 OID 17710)
-- Name: persyaratan_pendaftaran persyaratan_pendaftaran_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.persyaratan_pendaftaran
    ADD CONSTRAINT persyaratan_pendaftaran_pkey PRIMARY KEY (nim_nik);


--
-- TOC entry 5020 (class 2606 OID 17861)
-- Name: presensi_kbm presensi_kbm_kelompok_santri_pertemuan_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.presensi_kbm
    ADD CONSTRAINT presensi_kbm_kelompok_santri_pertemuan_unique UNIQUE (id_kelompok, nim_nik_santri, pertemuan_ke);


--
-- TOC entry 5022 (class 2606 OID 17859)
-- Name: presensi_kbm presensi_kbm_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.presensi_kbm
    ADD CONSTRAINT presensi_kbm_pkey PRIMARY KEY (id_presensi);


--
-- TOC entry 4987 (class 2606 OID 17664)
-- Name: program program_nama_program_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.program
    ADD CONSTRAINT program_nama_program_unique UNIQUE (nama_program);


--
-- TOC entry 4989 (class 2606 OID 17662)
-- Name: program program_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.program
    ADD CONSTRAINT program_pkey PRIMARY KEY (id_program);


--
-- TOC entry 5018 (class 2606 OID 17824)
-- Name: santri santri_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.santri
    ADD CONSTRAINT santri_pkey PRIMARY KEY (nim_nik);


--
-- TOC entry 5009 (class 2606 OID 17766)
-- Name: seleksi_instruktur seleksi_instruktur_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.seleksi_instruktur
    ADD CONSTRAINT seleksi_instruktur_pkey PRIMARY KEY (id_seleksi);


--
-- TOC entry 5003 (class 2606 OID 17732)
-- Name: seleksi seleksi_nim_nik_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.seleksi
    ADD CONSTRAINT seleksi_nim_nik_unique UNIQUE (nim_nik);


--
-- TOC entry 5005 (class 2606 OID 17730)
-- Name: seleksi seleksi_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.seleksi
    ADD CONSTRAINT seleksi_pkey PRIMARY KEY (id_seleksi);


--
-- TOC entry 5007 (class 2606 OID 17746)
-- Name: seleksi_santri seleksi_santri_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.seleksi_santri
    ADD CONSTRAINT seleksi_santri_pkey PRIMARY KEY (id_seleksi);


--
-- TOC entry 4969 (class 2606 OID 17582)
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- TOC entry 4958 (class 2606 OID 17563)
-- Name: users users_email_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_unique UNIQUE (email);


--
-- TOC entry 4960 (class 2606 OID 17843)
-- Name: users users_nim_nik_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_nim_nik_unique UNIQUE (nim_nik);


--
-- TOC entry 4962 (class 2606 OID 17561)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 4964 (class 2606 OID 17841)
-- Name: users users_ustadz_id_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_ustadz_id_unique UNIQUE (ustadz_id);


--
-- TOC entry 4991 (class 2606 OID 17671)
-- Name: ustadz ustadz_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ustadz
    ADD CONSTRAINT ustadz_pkey PRIMARY KEY (ustadz_id);


--
-- TOC entry 4971 (class 1259 OID 17595)
-- Name: cache_expiration_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX cache_expiration_index ON public.cache USING btree (expiration);


--
-- TOC entry 4974 (class 1259 OID 17606)
-- Name: cache_locks_expiration_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX cache_locks_expiration_index ON public.cache_locks USING btree (expiration);


--
-- TOC entry 4979 (class 1259 OID 17622)
-- Name: jobs_queue_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX jobs_queue_index ON public.jobs USING btree (queue);


--
-- TOC entry 4994 (class 1259 OID 17693)
-- Name: pendaftar_id_program_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX pendaftar_id_program_index ON public.pendaftar USING btree (id_program);


--
-- TOC entry 4995 (class 1259 OID 17690)
-- Name: pendaftar_nama_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX pendaftar_nama_index ON public.pendaftar USING btree (nama);


--
-- TOC entry 5016 (class 1259 OID 17825)
-- Name: santri_id_kelompok_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX santri_id_kelompok_index ON public.santri USING btree (id_kelompok);


--
-- TOC entry 4967 (class 1259 OID 17584)
-- Name: sessions_last_activity_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX sessions_last_activity_index ON public.sessions USING btree (last_activity);


--
-- TOC entry 4970 (class 1259 OID 17583)
-- Name: sessions_user_id_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX sessions_user_id_index ON public.sessions USING btree (user_id);


--
-- TOC entry 5031 (class 2606 OID 17775)
-- Name: instruktur instruktur_nim_nik_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instruktur
    ADD CONSTRAINT instruktur_nim_nik_foreign FOREIGN KEY (nim_nik) REFERENCES public.pendaftar(nim_nik) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5032 (class 2606 OID 17780)
-- Name: instruktur instruktur_ustadz_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instruktur
    ADD CONSTRAINT instruktur_ustadz_id_foreign FOREIGN KEY (ustadz_id) REFERENCES public.ustadz(ustadz_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5033 (class 2606 OID 17793)
-- Name: kelompok_kbm kelompok_kbm_nim_nik_instruktur_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.kelompok_kbm
    ADD CONSTRAINT kelompok_kbm_nim_nik_instruktur_foreign FOREIGN KEY (nim_nik_instruktur) REFERENCES public.instruktur(nim_nik) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5025 (class 2606 OID 17681)
-- Name: pendaftar pendaftar_id_program_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pendaftar
    ADD CONSTRAINT pendaftar_id_program_foreign FOREIGN KEY (id_program) REFERENCES public.program(id_program) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5026 (class 2606 OID 17704)
-- Name: persyaratan_pendaftaran persyaratan_pendaftaran_nim_nik_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.persyaratan_pendaftaran
    ADD CONSTRAINT persyaratan_pendaftaran_nim_nik_foreign FOREIGN KEY (nim_nik) REFERENCES public.pendaftar(nim_nik) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 5037 (class 2606 OID 17862)
-- Name: presensi_kbm presensi_kbm_id_kelompok_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.presensi_kbm
    ADD CONSTRAINT presensi_kbm_id_kelompok_foreign FOREIGN KEY (id_kelompok) REFERENCES public.kelompok_kbm(id_kelompok) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 5038 (class 2606 OID 17867)
-- Name: presensi_kbm presensi_kbm_nim_nik_santri_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.presensi_kbm
    ADD CONSTRAINT presensi_kbm_nim_nik_santri_foreign FOREIGN KEY (nim_nik_santri) REFERENCES public.santri(nim_nik) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 5034 (class 2606 OID 17818)
-- Name: santri santri_id_kelompok_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.santri
    ADD CONSTRAINT santri_id_kelompok_foreign FOREIGN KEY (id_kelompok) REFERENCES public.kelompok_kbm(id_kelompok) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5035 (class 2606 OID 17808)
-- Name: santri santri_nim_nik_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.santri
    ADD CONSTRAINT santri_nim_nik_foreign FOREIGN KEY (nim_nik) REFERENCES public.pendaftar(nim_nik) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5036 (class 2606 OID 17813)
-- Name: santri santri_ustadz_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.santri
    ADD CONSTRAINT santri_ustadz_id_foreign FOREIGN KEY (ustadz_id) REFERENCES public.ustadz(ustadz_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5030 (class 2606 OID 17760)
-- Name: seleksi_instruktur seleksi_instruktur_id_seleksi_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.seleksi_instruktur
    ADD CONSTRAINT seleksi_instruktur_id_seleksi_foreign FOREIGN KEY (id_seleksi) REFERENCES public.seleksi(id_seleksi) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 5027 (class 2606 OID 17719)
-- Name: seleksi seleksi_nim_nik_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.seleksi
    ADD CONSTRAINT seleksi_nim_nik_foreign FOREIGN KEY (nim_nik) REFERENCES public.pendaftar(nim_nik) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5029 (class 2606 OID 17740)
-- Name: seleksi_santri seleksi_santri_id_seleksi_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.seleksi_santri
    ADD CONSTRAINT seleksi_santri_id_seleksi_foreign FOREIGN KEY (id_seleksi) REFERENCES public.seleksi(id_seleksi) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 5028 (class 2606 OID 17724)
-- Name: seleksi seleksi_ustadz_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.seleksi
    ADD CONSTRAINT seleksi_ustadz_id_foreign FOREIGN KEY (ustadz_id) REFERENCES public.ustadz(ustadz_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5023 (class 2606 OID 17835)
-- Name: users users_nim_nik_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_nim_nik_foreign FOREIGN KEY (nim_nik) REFERENCES public.pendaftar(nim_nik) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 5024 (class 2606 OID 17830)
-- Name: users users_ustadz_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_ustadz_id_foreign FOREIGN KEY (ustadz_id) REFERENCES public.ustadz(ustadz_id) ON UPDATE CASCADE ON DELETE CASCADE;


-- Completed on 2026-12-06 18:17:33

--
-- PostgreSQL database dump complete    
--

\unrestrict MElqfMBvdUSeAibTkqzGxFp4I7UkN5JmtIbUQWd46kCyUanzW0O9JvsNqS86Tpu

