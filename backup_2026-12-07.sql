--
-- PostgreSQL database dump
--

\restrict Jhia4ELtaE3MS3b7SdK7WzBd3o4q0vhfG8HLK7GlVcpKeJzOWNTdmg2vN0vEdvZ

-- Dumped from database version 17.10
-- Dumped by pg_dump version 17.10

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
-- Name: pg_trgm; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_trgm WITH SCHEMA public;


--
-- Name: EXTENSION pg_trgm; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pg_trgm IS 'text similarity measurement and index searching based on trigrams';


--
-- Name: update_updated_at_column(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.update_updated_at_column() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.update_updated_at_column() OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: activity_logs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.activity_logs (
    id integer NOT NULL,
    "time" timestamp without time zone DEFAULT now() NOT NULL,
    name character varying(255) NOT NULL,
    division character varying(50) NOT NULL,
    action character varying(20) NOT NULL,
    table_name character varying(50) NOT NULL,
    no_data character varying(100) NOT NULL,
    detail text NOT NULL,
    CONSTRAINT activity_logs_action_check CHECK (((action)::text = ANY (ARRAY[('create'::character varying)::text, ('update'::character varying)::text, ('delete'::character varying)::text, ('restore'::character varying)::text]))),
    CONSTRAINT activity_logs_table_name_check CHECK (((table_name)::text = ANY (ARRAY[('Diversifikasi RM'::character varying)::text, ('Diversifikasi PM'::character varying)::text])))
);


ALTER TABLE public.activity_logs OWNER TO postgres;

--
-- Name: activity_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.activity_logs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.activity_logs_id_seq OWNER TO postgres;

--
-- Name: activity_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.activity_logs_id_seq OWNED BY public.activity_logs.id;


--
-- Name: diversifikasi_pm; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.diversifikasi_pm (
    id integer NOT NULL,
    nomor_pm character varying(20) NOT NULL,
    revision integer DEFAULT 0 NOT NULL,
    parent_id integer,
    status_project character varying(20) DEFAULT ''::character varying,
    tgl_penerimaan date,
    kode_item character varying(100),
    nama_material character varying(255),
    manufacture character varying(255),
    no_batch_material character varying(100),
    pm_tgl_analisa date,
    pm_tgl_report date,
    pm_hasil_analisa character varying(50) DEFAULT ''::character varying,
    pm_keterangan text,
    trial_kode_produk character varying(100),
    trial_no_batch character varying(100),
    trial_hasil_final character varying(50) DEFAULT ''::character varying,
    link_file_diversifikasi text,
    kesimpulan text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    created_by character varying(100),
    updated_by character varying(100),
    deleted_at timestamp without time zone,
    deleted_by character varying(255) DEFAULT NULL::character varying,
    CONSTRAINT diversifikasi_pm_pm_hasil_analisa_check CHECK (((pm_hasil_analisa)::text = ANY ((ARRAY['Reject'::character varying, 'Release'::character varying, 'On Progress'::character varying, 'N/A'::character varying, 'Accepted with variance'::character varying, ''::character varying])::text[]))),
    CONSTRAINT diversifikasi_pm_status_project_check CHECK (((status_project)::text = ANY (ARRAY[('Done'::character varying)::text, ('Drop'::character varying)::text, ('On Progress'::character varying)::text, (''::character varying)::text]))),
    CONSTRAINT diversifikasi_pm_trial_hasil_final_check CHECK (((trial_hasil_final)::text = ANY ((ARRAY['MS'::character varying, 'TMS'::character varying, 'OP'::character varying, 'N/A'::character varying, 'Accepted with variance'::character varying, ''::character varying])::text[])))
);


ALTER TABLE public.diversifikasi_pm OWNER TO postgres;

--
-- Name: diversifikasi_pm_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.diversifikasi_pm_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.diversifikasi_pm_id_seq OWNER TO postgres;

--
-- Name: diversifikasi_pm_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.diversifikasi_pm_id_seq OWNED BY public.diversifikasi_pm.id;


--
-- Name: diversifikasi_produk; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.diversifikasi_produk (
    id integer NOT NULL,
    diversifikasi_rm_id integer NOT NULL,
    kode_produk character varying(100),
    produk_tgl_kirim_qc date,
    produk_tgl_keluar_hasil date,
    produk_fisik character varying(50) DEFAULT ''::character varying,
    produk_kimia character varying(50) DEFAULT ''::character varying,
    produk_mikrobiologi character varying(50) DEFAULT ''::character varying,
    produk_sensori character varying(50) DEFAULT ''::character varying,
    produk_cek_karakteristik character varying(50) DEFAULT ''::character varying,
    stabtest_fisik character varying(50) DEFAULT ''::character varying,
    stabtest_kimia character varying(50) DEFAULT ''::character varying,
    stabtest_mikrobiologi character varying(50) DEFAULT ''::character varying,
    stabtest_sensori_dfct character varying(50) DEFAULT ''::character varying,
    stabtest_status character varying(50) DEFAULT ''::character varying,
    keterangan text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT diversifikasi_produk_produk_cek_karakteristik_check CHECK (((produk_cek_karakteristik)::text = ANY ((ARRAY['MS'::character varying, 'TMS'::character varying, 'OP'::character varying, 'N/A'::character varying, 'Accepted with variance'::character varying, ''::character varying])::text[]))),
    CONSTRAINT diversifikasi_produk_produk_fisik_check CHECK (((produk_fisik)::text = ANY ((ARRAY['MS'::character varying, 'TMS'::character varying, 'OP'::character varying, 'N/A'::character varying, 'Accepted with variance'::character varying, ''::character varying])::text[]))),
    CONSTRAINT diversifikasi_produk_produk_kimia_check CHECK (((produk_kimia)::text = ANY ((ARRAY['MS'::character varying, 'TMS'::character varying, 'OP'::character varying, 'N/A'::character varying, 'Accepted with variance'::character varying, ''::character varying])::text[]))),
    CONSTRAINT diversifikasi_produk_produk_mikrobiologi_check CHECK (((produk_mikrobiologi)::text = ANY ((ARRAY['MS'::character varying, 'TMS'::character varying, 'OP'::character varying, 'N/A'::character varying, 'Accepted with variance'::character varying, ''::character varying])::text[]))),
    CONSTRAINT diversifikasi_produk_produk_sensori_check CHECK (((produk_sensori)::text = ANY ((ARRAY['MS'::character varying, 'TMS'::character varying, 'OP'::character varying, 'N/A'::character varying, 'Accepted with variance'::character varying, ''::character varying])::text[]))),
    CONSTRAINT diversifikasi_produk_stabtest_fisik_check CHECK (((stabtest_fisik)::text = ANY ((ARRAY['MS'::character varying, 'TMS'::character varying, 'OP'::character varying, 'N/A'::character varying, 'Accepted with variance'::character varying, ''::character varying])::text[]))),
    CONSTRAINT diversifikasi_produk_stabtest_kimia_check CHECK (((stabtest_kimia)::text = ANY ((ARRAY['MS'::character varying, 'TMS'::character varying, 'OP'::character varying, 'N/A'::character varying, 'Accepted with variance'::character varying, ''::character varying])::text[]))),
    CONSTRAINT diversifikasi_produk_stabtest_mikrobiologi_check CHECK (((stabtest_mikrobiologi)::text = ANY ((ARRAY['MS'::character varying, 'TMS'::character varying, 'OP'::character varying, 'N/A'::character varying, 'Accepted with variance'::character varying, ''::character varying])::text[]))),
    CONSTRAINT diversifikasi_produk_stabtest_sensori_dfct_check CHECK (((stabtest_sensori_dfct)::text = ANY ((ARRAY['MS'::character varying, 'TMS'::character varying, 'OP'::character varying, 'N/A'::character varying, 'Accepted with variance'::character varying, ''::character varying])::text[]))),
    CONSTRAINT diversifikasi_produk_stabtest_status_check CHECK (((stabtest_status)::text = ANY ((ARRAY['Reject'::character varying, 'Release'::character varying, 'On Progress'::character varying, 'N/A'::character varying, 'Accepted with variance'::character varying, ''::character varying])::text[])))
);


ALTER TABLE public.diversifikasi_produk OWNER TO postgres;

--
-- Name: diversifikasi_produk_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.diversifikasi_produk_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.diversifikasi_produk_id_seq OWNER TO postgres;

--
-- Name: diversifikasi_produk_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.diversifikasi_produk_id_seq OWNED BY public.diversifikasi_produk.id;


--
-- Name: diversifikasi_produk_pm; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.diversifikasi_produk_pm (
    id integer NOT NULL,
    diversifikasi_pm_id integer NOT NULL,
    kode_produk character varying(100),
    produk_tgl_kirim_qc date,
    produk_tgl_keluar_hasil date,
    evaluasi_as_kemasan character varying(10) DEFAULT ''::character varying,
    produk_fisik character varying(10) DEFAULT ''::character varying,
    produk_kimia character varying(10) DEFAULT ''::character varying,
    produk_mikrobiologi character varying(10) DEFAULT ''::character varying,
    produk_sensori character varying(10) DEFAULT ''::character varying,
    produk_cek_karakteristik character varying(10) DEFAULT ''::character varying,
    stabtest_fisik character varying(10) DEFAULT ''::character varying,
    stabtest_kimia character varying(10) DEFAULT ''::character varying,
    stabtest_mikrobiologi character varying(10) DEFAULT ''::character varying,
    stabtest_sensori_dfct character varying(10) DEFAULT ''::character varying,
    stabtest_keterangan text,
    stabtest_status character varying(20) DEFAULT ''::character varying,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT diversifikasi_produk_pm_evaluasi_as_kemasan_check CHECK (((evaluasi_as_kemasan)::text = ANY (ARRAY[('MS'::character varying)::text, ('TMS'::character varying)::text, ('OP'::character varying)::text, ('N/A'::character varying)::text, (''::character varying)::text]))),
    CONSTRAINT diversifikasi_produk_pm_produk_cek_karakteristik_check CHECK (((produk_cek_karakteristik)::text = ANY (ARRAY[('MS'::character varying)::text, ('TMS'::character varying)::text, ('OP'::character varying)::text, ('N/A'::character varying)::text, (''::character varying)::text]))),
    CONSTRAINT diversifikasi_produk_pm_produk_fisik_check CHECK (((produk_fisik)::text = ANY (ARRAY[('MS'::character varying)::text, ('TMS'::character varying)::text, ('OP'::character varying)::text, ('N/A'::character varying)::text, (''::character varying)::text]))),
    CONSTRAINT diversifikasi_produk_pm_produk_kimia_check CHECK (((produk_kimia)::text = ANY (ARRAY[('MS'::character varying)::text, ('TMS'::character varying)::text, ('OP'::character varying)::text, ('N/A'::character varying)::text, (''::character varying)::text]))),
    CONSTRAINT diversifikasi_produk_pm_produk_mikrobiologi_check CHECK (((produk_mikrobiologi)::text = ANY (ARRAY[('MS'::character varying)::text, ('TMS'::character varying)::text, ('OP'::character varying)::text, ('N/A'::character varying)::text, (''::character varying)::text]))),
    CONSTRAINT diversifikasi_produk_pm_produk_sensori_check CHECK (((produk_sensori)::text = ANY (ARRAY[('MS'::character varying)::text, ('TMS'::character varying)::text, ('OP'::character varying)::text, ('N/A'::character varying)::text, (''::character varying)::text]))),
    CONSTRAINT diversifikasi_produk_pm_stabtest_fisik_check CHECK (((stabtest_fisik)::text = ANY (ARRAY[('MS'::character varying)::text, ('TMS'::character varying)::text, ('OP'::character varying)::text, ('N/A'::character varying)::text, (''::character varying)::text]))),
    CONSTRAINT diversifikasi_produk_pm_stabtest_kimia_check CHECK (((stabtest_kimia)::text = ANY (ARRAY[('MS'::character varying)::text, ('TMS'::character varying)::text, ('OP'::character varying)::text, ('N/A'::character varying)::text, (''::character varying)::text]))),
    CONSTRAINT diversifikasi_produk_pm_stabtest_mikrobiologi_check CHECK (((stabtest_mikrobiologi)::text = ANY (ARRAY[('MS'::character varying)::text, ('TMS'::character varying)::text, ('OP'::character varying)::text, ('N/A'::character varying)::text, (''::character varying)::text]))),
    CONSTRAINT diversifikasi_produk_pm_stabtest_sensori_dfct_check CHECK (((stabtest_sensori_dfct)::text = ANY (ARRAY[('MS'::character varying)::text, ('TMS'::character varying)::text, ('OP'::character varying)::text, ('N/A'::character varying)::text, (''::character varying)::text]))),
    CONSTRAINT diversifikasi_produk_pm_stabtest_status_check CHECK (((stabtest_status)::text = ANY (ARRAY[('Reject'::character varying)::text, ('Release'::character varying)::text, ('On Progress'::character varying)::text, ('N/A'::character varying)::text, (''::character varying)::text])))
);


ALTER TABLE public.diversifikasi_produk_pm OWNER TO postgres;

--
-- Name: diversifikasi_produk_pm_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.diversifikasi_produk_pm_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.diversifikasi_produk_pm_id_seq OWNER TO postgres;

--
-- Name: diversifikasi_produk_pm_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.diversifikasi_produk_pm_id_seq OWNED BY public.diversifikasi_produk_pm.id;


--
-- Name: diversifikasi_rm; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.diversifikasi_rm (
    id integer NOT NULL,
    nomor_rm character varying(20) NOT NULL,
    revision integer DEFAULT 0 NOT NULL,
    parent_id integer,
    status_project character varying(20) DEFAULT ''::character varying,
    tgl_kirim_cpro date,
    tgl_terima_ts date,
    kode_item character varying(100),
    nama_material character varying(255),
    manufacture character varying(255),
    no_batch_material character varying(100),
    perlu_analisa_andev character varying(3) DEFAULT ''::character varying,
    andev_kimia character varying(50) DEFAULT ''::character varying,
    andev_verifikasi_ma character varying(50) DEFAULT ''::character varying,
    andev_status character varying(50) DEFAULT ''::character varying,
    rm_tgl_kirim_qc date,
    rm_tgl_keluar_hasil_analisa date,
    rm_fisik character varying(50) DEFAULT ''::character varying,
    rm_kimia character varying(50) DEFAULT ''::character varying,
    rm_mikrobiologi character varying(50) DEFAULT ''::character varying,
    rm_sensori_material character varying(50) DEFAULT ''::character varying,
    rm_cek_karakteristik character varying(50) DEFAULT ''::character varying,
    rm_status character varying(50) DEFAULT ''::character varying,
    scale_up_kode_produk character varying(100) DEFAULT ''::character varying,
    no_batch_scale_up character varying(100),
    scale_up_status character varying(50) DEFAULT ''::character varying,
    tgl_dilakukan_scale_up date,
    scale_up_tgl_kirim_qc date,
    scale_up_tgl_keluar_hasil_analisa date,
    link_file_diversifikasi text,
    kesimpulan text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    created_by character varying(100),
    updated_by character varying(100),
    deleted_at timestamp without time zone,
    deleted_by character varying(255) DEFAULT NULL::character varying,
    CONSTRAINT diversifikasi_rm_andev_kimia_check CHECK (((andev_kimia)::text = ANY ((ARRAY['MS'::character varying, 'TMS'::character varying, 'OP'::character varying, 'N/A'::character varying, 'Accepted with variance'::character varying, ''::character varying])::text[]))),
    CONSTRAINT diversifikasi_rm_andev_status_check CHECK (((andev_status)::text = ANY ((ARRAY['Reject'::character varying, 'Release'::character varying, 'On Progress'::character varying, 'N/A'::character varying, 'Accepted with variance'::character varying, ''::character varying])::text[]))),
    CONSTRAINT diversifikasi_rm_andev_verifikasi_ma_check CHECK (((andev_verifikasi_ma)::text = ANY ((ARRAY['MS'::character varying, 'TMS'::character varying, 'OP'::character varying, 'N/A'::character varying, 'Accepted with variance'::character varying, ''::character varying])::text[]))),
    CONSTRAINT diversifikasi_rm_perlu_analisa_andev_check CHECK (((perlu_analisa_andev)::text = ANY (ARRAY[('Yes'::character varying)::text, ('No'::character varying)::text, (''::character varying)::text]))),
    CONSTRAINT diversifikasi_rm_rm_cek_karakteristik_check CHECK (((rm_cek_karakteristik)::text = ANY ((ARRAY['MS'::character varying, 'TMS'::character varying, 'OP'::character varying, 'N/A'::character varying, 'Accepted with variance'::character varying, ''::character varying])::text[]))),
    CONSTRAINT diversifikasi_rm_rm_fisik_check CHECK (((rm_fisik)::text = ANY ((ARRAY['MS'::character varying, 'TMS'::character varying, 'OP'::character varying, 'N/A'::character varying, 'Accepted with variance'::character varying, ''::character varying])::text[]))),
    CONSTRAINT diversifikasi_rm_rm_kimia_check CHECK (((rm_kimia)::text = ANY ((ARRAY['MS'::character varying, 'TMS'::character varying, 'OP'::character varying, 'N/A'::character varying, 'Accepted with variance'::character varying, ''::character varying])::text[]))),
    CONSTRAINT diversifikasi_rm_rm_mikrobiologi_check CHECK (((rm_mikrobiologi)::text = ANY ((ARRAY['MS'::character varying, 'TMS'::character varying, 'OP'::character varying, 'N/A'::character varying, 'Accepted with variance'::character varying, ''::character varying])::text[]))),
    CONSTRAINT diversifikasi_rm_rm_sensori_material_check CHECK (((rm_sensori_material)::text = ANY ((ARRAY['MS'::character varying, 'TMS'::character varying, 'OP'::character varying, 'N/A'::character varying, 'Accepted with variance'::character varying, ''::character varying])::text[]))),
    CONSTRAINT diversifikasi_rm_rm_status_check CHECK (((rm_status)::text = ANY ((ARRAY['Reject'::character varying, 'Release'::character varying, 'On Progress'::character varying, 'N/A'::character varying, 'Accepted with variance'::character varying, ''::character varying])::text[]))),
    CONSTRAINT diversifikasi_rm_scale_up_status_check CHECK (((scale_up_status)::text = ANY ((ARRAY['Reject'::character varying, 'Release'::character varying, 'On Progress'::character varying, 'N/A'::character varying, 'Accepted with variance'::character varying, ''::character varying])::text[]))),
    CONSTRAINT diversifikasi_rm_status_project_check CHECK (((status_project)::text = ANY (ARRAY[('Done'::character varying)::text, ('Drop'::character varying)::text, ('On Progress'::character varying)::text, (''::character varying)::text])))
);


ALTER TABLE public.diversifikasi_rm OWNER TO postgres;

--
-- Name: diversifikasi_rm_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.diversifikasi_rm_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.diversifikasi_rm_id_seq OWNER TO postgres;

--
-- Name: diversifikasi_rm_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.diversifikasi_rm_id_seq OWNED BY public.diversifikasi_rm.id;


--
-- Name: master_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.master_items (
    id integer NOT NULL,
    kode_item character varying(100),
    nama_material character varying(255),
    manufacture character varying(255),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.master_items OWNER TO postgres;

--
-- Name: master_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.master_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.master_items_id_seq OWNER TO postgres;

--
-- Name: master_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.master_items_id_seq OWNED BY public.master_items.id;


--
-- Name: master_items_pm; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.master_items_pm (
    id integer NOT NULL,
    kode_item character varying(100) NOT NULL,
    nama_material character varying(255) NOT NULL,
    manufacture character varying(255),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.master_items_pm OWNER TO postgres;

--
-- Name: master_items_pm_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.master_items_pm_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.master_items_pm_id_seq OWNER TO postgres;

--
-- Name: master_items_pm_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.master_items_pm_id_seq OWNED BY public.master_items_pm.id;


--
-- Name: master_products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.master_products (
    id integer NOT NULL,
    kode_produk character varying(100) NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.master_products OWNER TO postgres;

--
-- Name: master_products_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.master_products_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.master_products_id_seq OWNER TO postgres;

--
-- Name: master_products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.master_products_id_seq OWNED BY public.master_products.id;


--
-- Name: nomor_pm_counter; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.nomor_pm_counter (
    prefix text NOT NULL,
    last_counter integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.nomor_pm_counter OWNER TO postgres;

--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    password character varying(500) NOT NULL,
    division character varying(50) NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    password_encoded character varying(500) DEFAULT ''::character varying NOT NULL,
    refresh_token text,
    refresh_token_expiry timestamp without time zone,
    last_activity timestamp without time zone,
    CONSTRAINT users_division_check CHECK (((division)::text = ANY (ARRAY[('Admin'::character varying)::text, ('CPro'::character varying)::text, ('QC'::character varying)::text, ('TS'::character varying)::text, ('Andev'::character varying)::text])))
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: activity_logs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.activity_logs ALTER COLUMN id SET DEFAULT nextval('public.activity_logs_id_seq'::regclass);


--
-- Name: diversifikasi_pm id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diversifikasi_pm ALTER COLUMN id SET DEFAULT nextval('public.diversifikasi_pm_id_seq'::regclass);


--
-- Name: diversifikasi_produk id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diversifikasi_produk ALTER COLUMN id SET DEFAULT nextval('public.diversifikasi_produk_id_seq'::regclass);


--
-- Name: diversifikasi_produk_pm id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diversifikasi_produk_pm ALTER COLUMN id SET DEFAULT nextval('public.diversifikasi_produk_pm_id_seq'::regclass);


--
-- Name: diversifikasi_rm id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diversifikasi_rm ALTER COLUMN id SET DEFAULT nextval('public.diversifikasi_rm_id_seq'::regclass);


--
-- Name: master_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.master_items ALTER COLUMN id SET DEFAULT nextval('public.master_items_id_seq'::regclass);


--
-- Name: master_items_pm id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.master_items_pm ALTER COLUMN id SET DEFAULT nextval('public.master_items_pm_id_seq'::regclass);


--
-- Name: master_products id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.master_products ALTER COLUMN id SET DEFAULT nextval('public.master_products_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: activity_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.activity_logs (id, "time", name, division, action, table_name, no_data, detail) FROM stdin;
1	2026-07-01 01:38:21.867406	TS B7	Admin	create	Diversifikasi RM	RM_07_2026_001	Membuat data baru RM_07_2026_001
2	2026-07-01 02:12:31.765703	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_001	Update: rm_mikrobiologi, rm_sensori_material, rm_status, rm_kimia, rm_cek_karakteristik, scale_up_kode_produk, rm_fisik||rm_mikrobiologi: "(kosong)" → "OP"\nrm_sensori_material: "(kosong)" → "OP"\nrm_status: "(kosong)" → "Release"\nrm_kimia: "(kosong)" → "OP"\nrm_cek_karakteristik: "(kosong)" → "OP"\nscale_up_kode_produk: "(kosong)" → "Lab Scale"\nrm_fisik: "(kosong)" → "OP"
3	2026-07-01 02:18:46.526522	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_001	Update: no_batch_scale_up, scale_up_status, scale_up_kode_produk||no_batch_scale_up: "(kosong)" → "Lab scale"\nscale_up_status: "(kosong)" → "Release"\nscale_up_kode_produk: "Lab Scale" → "PEBJ3 - Cikarang"
4	2026-07-01 02:21:07.979187	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_001	Update: no_batch_material||no_batch_material: "(kosong)" → "1000029462, 1000032751, 1000033565"
5	2026-07-01 02:21:34.033427	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_001	Update: status_project||status_project: "On Progress" → "Done"
6	2026-07-01 02:22:03.008954	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_001	Update: status_project||status_project: "Done" → "On Progress"
7	2026-07-01 02:22:45.064386	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_001	Update: rm_sensori_material, rm_fisik, rm_kimia, rm_mikrobiologi, rm_cek_karakteristik||rm_sensori_material: "OP" → "MS"\nrm_fisik: "OP" → "MS"\nrm_kimia: "OP" → "MS"\nrm_mikrobiologi: "OP" → "MS"\nrm_cek_karakteristik: "OP" → "MS"
8	2026-07-01 02:42:39.122373	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_001	Update: no_batch_scale_up, manufacture, kesimpulan||no_batch_scale_up: "Lab scale" → "1000034586"\nmanufacture: "Novabay" → "Novabay Pte Ltd"\nkesimpulan: "(kosong)" → "Pilot scale PEBJ3 memenuhi syarat, dilakukan registrasi active di bulan juni 2026"
9	2026-07-01 03:20:20.577091	TS B7	Admin	create	Diversifikasi RM	RM_07_2026_002	Membuat data baru RM_07_2026_002
10	2026-07-01 03:28:20.695999	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_001	Update: (tidak ada perubahan)||
11	2026-07-01 03:33:21.761914	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_002	Update: (tidak ada perubahan)||
12	2026-07-01 03:55:10.510164	TS B7	Admin	create	Diversifikasi RM	RM_07_2026_003	Membuat data baru RM_07_2026_003
13	2026-07-01 03:59:58.80918	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_003	Update: (tidak ada perubahan)||
14	2026-07-01 04:00:14.202714	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_001	Update: (tidak ada perubahan)||
15	2026-07-01 04:05:04.760383	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_003	Update: scale_up_status, link_file_diversifikasi, scale_up_kode_produk, no_batch_scale_up||scale_up_status: "(kosong)" → "Release"\nlink_file_diversifikasi: "(kosong)" → "https://drive.google.com/drive/folders/14DrsqyIfryWd6gDKj6ZaQKNGmnXK72wX?usp=drive_link"\nscale_up_kode_produk: "(kosong)" → "PEBJ3 - Cikarang"\nno_batch_scale_up: "(kosong)" → "JF1"
16	2026-07-01 04:05:15.006697	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_003	Update: (tidak ada perubahan)||
17	2026-07-01 04:05:32.902204	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_001	Update: (tidak ada perubahan)||
18	2026-07-01 04:06:44.215987	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_003	Update: kesimpulan||kesimpulan: "(kosong)" → "Pilot scale PEBJ3 memenuhi syarat, dilakukan registrasi active di bulan juni 2026"
19	2026-07-01 04:22:51.650718	TS B7	Admin	create	Diversifikasi RM	RM_07_2026_004	Membuat data baru RM_07_2026_004
20	2026-07-01 04:25:07.399699	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_001	Update: (tidak ada perubahan)||
21	2026-07-01 04:53:26.463519	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_004	Update: (tidak ada perubahan)||
22	2026-07-01 06:10:02.909288	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_004	Update: rm_fisik, rm_mikrobiologi, rm_sensori_material, rm_kimia, rm_status, kode_item||rm_fisik: "OP" → "MS"\nrm_mikrobiologi: "OP" → "MS"\nrm_sensori_material: "OP" → "MS"\nrm_kimia: "OP" → "MS"\nrm_status: "On Progress" → "Release"\nkode_item: "3AG010000" → "3AG010000SA"
23	2026-07-01 06:35:23.118768	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_004	Update: link_file_diversifikasi, scale_up_kode_produk, scale_up_status||link_file_diversifikasi: "(kosong)" → "https://drive.google.com/drive/folders/1claKMBniQrwIhFKfh3YjV77fdJ6QpijF?usp=sharing"\nscale_up_kode_produk: "(kosong)" → "PEGM1 - Cikarang"\nscale_up_status: "(kosong)" → "Release"
24	2026-07-01 06:55:11.246557	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_004	Update: (tidak ada perubahan)||
25	2026-07-01 06:55:27.620851	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_003	Update: (tidak ada perubahan)||
26	2026-07-01 06:56:12.620252	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_004	Update: (tidak ada perubahan)||
27	2026-07-01 07:16:13.189025	TS B7	Admin	create	Diversifikasi RM	RM_07_2026_005	Membuat data baru RM_07_2026_005
28	2026-07-01 07:22:57.241408	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_005	Update: perlu_analisa_andev, no_batch_material, rm_mikrobiologi, rm_sensori_material, rm_cek_karakteristik, rm_status, rm_fisik, rm_kimia||perlu_analisa_andev: "(kosong)" → "No"\nno_batch_material: "(kosong)" → "0018538022, 0018538024"\nrm_mikrobiologi: "(kosong)" → "MS"\nrm_sensori_material: "(kosong)" → "TMS"\nrm_cek_karakteristik: "(kosong)" → "MS"\nrm_status: "(kosong)" → "On Progress"\nrm_fisik: "(kosong)" → "MS"\nrm_kimia: "(kosong)" → "MS"
29	2026-07-01 07:35:29.353181	TS B7	Admin	create	Diversifikasi RM	RM_07_2026_006	Membuat data baru RM_07_2026_006
30	2026-07-01 07:54:48.913537	TS B7	Admin	create	Diversifikasi RM	RM_07_2026_007	Membuat data baru RM_07_2026_007
31	2026-07-01 07:55:25.725704	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_007	Update: link_file_diversifikasi||link_file_diversifikasi: "(kosong)" → "https://drive.google.com/drive/folders/1ANMJrRHpq9Ri3SWbKbs0jnE4AHJFyaDV?usp=sharing"
32	2026-07-01 07:58:48.306444	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_002	Update: link_file_diversifikasi||link_file_diversifikasi: "(kosong)" → "https://drive.google.com/drive/folders/1rDPhC50rILThJBAVbSwxOSIaOIKYPSbr?usp=sharing"
33	2026-07-01 08:08:14.098652	TS B7	Admin	create	Diversifikasi RM	RM_07_2026_008	Membuat data baru RM_07_2026_008
34	2026-07-01 08:08:50.323942	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_008	Update: link_file_diversifikasi||link_file_diversifikasi: "(kosong)" → "https://drive.google.com/drive/folders/1rixeIsmJ7ysH4N8V-gIl30s2iGI6v6YU?usp=drive_link"
35	2026-07-01 08:24:04.566753	TS B7	Admin	create	Diversifikasi RM	RM_07_2026_009	Membuat data baru RM_07_2026_009
36	2026-07-01 08:24:24.28375	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_009	Update: status_project||status_project: "(kosong)" → "On Progress"
37	2026-07-01 08:29:56.467805	TS B7	Admin	create	Diversifikasi RM	RM_07_2026_010	Membuat data baru RM_07_2026_010
38	2026-07-01 08:31:59.324839	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_010	Update: rm_kimia, rm_fisik, rm_cek_karakteristik, rm_mikrobiologi||rm_kimia: "OP" → "MS"\nrm_fisik: "OP" → "TMS"\nrm_cek_karakteristik: "OP" → "TMS"\nrm_mikrobiologi: "OP" → "MS"
39	2026-07-01 08:39:27.43556	TS B7	Admin	create	Diversifikasi RM	RM_07_2026_011	Membuat data baru RM_07_2026_011
40	2026-07-01 08:40:30.257378	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_011	Update: rm_sensori_material, rm_status||rm_sensori_material: "OP" → "MS"\nrm_status: "On Progress" → "Release"
41	2026-07-01 08:41:08.032568	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_011	Update: link_file_diversifikasi||link_file_diversifikasi: "(kosong)" → "https://drive.google.com/drive/folders/1Q4rQhrAQn45zdrPT-wDryObJ1k0SVZ5b?usp=sharing"
42	2026-07-02 03:43:22.331777	TS B7	Admin	create	Diversifikasi RM	RM_07_2026_012	Membuat data baru RM_07_2026_012
43	2026-07-02 03:53:46.370229	TS B7	Admin	create	Diversifikasi RM	RM_07_2026_013	Membuat data baru RM_07_2026_013
44	2026-07-02 03:59:40.510446	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_002	Update: (tidak ada perubahan)||
45	2026-07-02 04:10:39.467528	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_005	Update: (tidak ada perubahan)||
46	2026-07-06 06:47:33.898539	Admin	Admin	update	Diversifikasi RM	RM_07_2026_013	Update: perlu_analisa_andev, andev_status, andev_verifikasi_ma, andev_kimia||perlu_analisa_andev: "No" → "Yes"\nandev_status: "(kosong)" → "On Progress"\nandev_verifikasi_ma: "(kosong)" → "OP"\nandev_kimia: "(kosong)" → "OP"
47	2026-07-06 07:30:35.013359	TS B7	Admin	create	Diversifikasi PM	PM_07_2026_001	Membuat data baru PM_07_2026_001
48	2026-07-06 07:30:45.746273	TS B7	Admin	update	Diversifikasi PM	PM_07_2026_001	Update: (tidak ada perubahan)||
49	2026-07-06 08:00:25.181857	Admin	Admin	update	Diversifikasi RM	RM_07_2026_013	Update: perlu_analisa_andev||perlu_analisa_andev: "Yes" → "No"
50	2026-07-06 08:01:10.500864	Admin	Admin	update	Diversifikasi RM	RM_07_2026_013	Update: perlu_analisa_andev||perlu_analisa_andev: "No" → "Yes"
51	2026-07-06 08:10:53.066011	Admin	Admin	update	Diversifikasi RM	RM_07_2026_013	Update: andev_kimia, andev_verifikasi_ma||andev_kimia: "OP" → "TMS"\nandev_verifikasi_ma: "OP" → "TMS"
52	2026-07-06 08:28:00.822135	Admin	Admin	update	Diversifikasi RM	RM_07_2026_013	Update: perlu_analisa_andev||perlu_analisa_andev: "Yes" → "No"
53	2026-07-06 08:31:36.864508	Admin	Admin	update	Diversifikasi RM	RM_07_2026_001	Update: perlu_analisa_andev, andev_verifikasi_ma, andev_kimia, andev_status||perlu_analisa_andev: "No" → "Yes"\nandev_verifikasi_ma: "(kosong)" → "OP"\nandev_kimia: "(kosong)" → "OP"\nandev_status: "(kosong)" → "On Progress"
54	2026-07-06 09:00:52.528799	TS B7	Admin	create	Diversifikasi RM	RM_07_2026_014	Membuat data baru RM_07_2026_014
55	2026-07-06 09:09:21.184527	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_014	Update: no_batch_material, rm_kimia, rm_sensori_material, rm_cek_karakteristik, rm_status, rm_mikrobiologi||no_batch_material: "(kosong)" → "26-Mar-2025"\nrm_kimia: "OP" → "MS"\nrm_sensori_material: "OP" → "MS"\nrm_cek_karakteristik: "OP" → "MS"\nrm_status: "On Progress" → "Release"\nrm_mikrobiologi: "OP" → "MS"
56	2026-07-06 09:18:36.626238	TS B7	Admin	create	Diversifikasi RM	RM_07_2026_015	Membuat data baru RM_07_2026_015
57	2026-07-06 09:35:10.472248	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_015	Update: (tidak ada perubahan)||
58	2026-07-06 09:49:00.613559	TS B7	Admin	create	Diversifikasi RM	RM_07_2026_016	Membuat data baru RM_07_2026_016
59	2026-07-07 08:57:14.403259	Administrator	Admin	update	Diversifikasi RM	RM_07_2026_001	Update: perlu_analisa_andev||perlu_analisa_andev: "Yes" → "No"
60	2026-07-31 07:33:23.122384	TS B7	Admin	update	Diversifikasi PM	PM_07_2026_001	Update: pm_hasil_analisa||pm_hasil_analisa: "(kosong)" → "Release"
61	2026-07-31 07:49:25.274323	TS B7	Admin	update	Diversifikasi PM	PM_07_2026_001	Update: trial_kode_produk||trial_kode_produk: "(kosong)" → "LEXUA"
62	2026-08-11 01:50:37.406347	TS B7	Admin	update	Diversifikasi PM	PM_07_2026_001	Update: no_batch_material, pm_keterangan||no_batch_material: "(kosong)" → "Kedatangan 6/07/2026 dan MD 6/08/2026"\npm_keterangan: "(kosong)" → "Hasil cek fisik dilakukan dua kali pada bulan juli dan agustus yang memperoleh hasil release dari semua parameter, sehingga PM dapat dilanjutkan untuk dilakukan trial mesin."
63	2026-08-11 01:59:55.662898	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_001	Update: (tidak ada perubahan)||
64	2026-08-11 02:00:48.080662	TS B7	Admin	update	Diversifikasi PM	PM_07_2026_001	Update: (tidak ada perubahan)||
65	2026-08-11 02:16:19.930962	TS B7	Admin	create	Diversifikasi PM	PM_08_2026_001	Membuat data baru PM_08_2026_001
66	2026-08-11 02:18:02.831097	TS B7	Admin	update	Diversifikasi PM	PM_08_2026_001	Update: kesimpulan||kesimpulan: "(kosong)" → "Protokol : https://kalbeconsumerhealth-my.sharepoint.com/:b:/g/personal/dimas_faisal_kalbeconsumerhealth_co_id/IQCZwpJWV070Q4jEPrqsYv8sAUjmjM3vtWgGwWwia91MFfk?e=iwDQIo"
67	2026-08-11 02:19:01.335039	TS B7	Admin	update	Diversifikasi PM	PM_08_2026_001	Update: kesimpulan||kesimpulan: "Protokol : https://kalbeconsumerhealth-my.sharepoint.com/:b:/g/personal/dimas_faisal_kalbeconsumerhealth_co_id/IQCZwpJWV070Q4jEPrqsYv8sAUjmjM3vtWgGwWwia91MFfk?e=iwDQIo" → "Protokol : https://kalbeconsumerhealth-my.sharepoint.com/:b:/g/personal/dimas_faisal_kalbeconsumerhealth_co_id/IQCZwpJWV070Q4jEPrqsYv8sAUjmjM3vtWgGwWwia91MFfk?e=iwDQIo\\n\\nHasil Cek Fisik : https://kalbeconsumerhealth-my.sharepoint.com/:b:/g/personal/dimas_faisal_kalbeconsumerhealth_co_id/IQCxE4R5x_0tS4Pq1wU5jC-KAVy-gTFGZ6OaGtZQ-8FJSnU?e=IbVwOa\\n"
68	2026-08-11 02:33:33.427154	TS B7	Admin	create	Diversifikasi PM	PM_08_2026_002	Membuat data baru PM_08_2026_002
69	2026-08-11 02:34:07.668952	TS B7	Admin	update	Diversifikasi PM	PM_08_2026_001	Update: (tidak ada perubahan)||
70	2026-08-11 02:42:56.114817	TS B7	Admin	update	Diversifikasi PM	PM_08_2026_002	Update: trial_kode_produk, link_file_diversifikasi, kesimpulan, trial_no_batch, pm_keterangan, trial_hasil_final||trial_kode_produk: "(kosong)" → "PEBJ3 - Cikarang"\nlink_file_diversifikasi: "(kosong)" → "https://kalbeconsumerhealth-my.sharepoint.com/:b:/g/personal/dimas_faisal_kalbeconsumerhealth_co_id/IQBGR-cMNzbcTKspfIw60sO0AcS030i7hn4LP2F4q5Bb9mA?e=GXIK4g"\nkesimpulan: "(kosong)" → "PM realease.\\n\\nProtokol : https://kalbeconsumerhealth-my.sharepoint.com/:b:/g/personal/dimas_faisal_kalbeconsumerhealth_co_id/IQCD6xZbgv00RZnKSIKt-SoRAUnyYb6RrLyd6f6Ufh8SRlM?e=MVzdYa"\ntrial_no_batch: "(kosong)" → "GJ269F"\npm_keterangan: "(kosong)" → "PM dapat dilanjutkan untuk trial"\ntrial_hasil_final: "(kosong)" → "MS"
71	2026-08-11 02:43:16.007246	TS B7	Admin	update	Diversifikasi PM	PM_07_2026_001	Update: trial_kode_produk||trial_kode_produk: "LEXUA" → "(kosong)"
72	2026-08-11 02:43:30.723339	TS B7	Admin	update	Diversifikasi PM	PM_08_2026_001	Update: trial_kode_produk||trial_kode_produk: "PEGMC" → "PEGM1 - Cikarang"
73	2026-08-11 02:43:59.837869	TS B7	Admin	update	Diversifikasi PM	PM_08_2026_001	Update: kesimpulan||kesimpulan: "Protokol : https://kalbeconsumerhealth-my.sharepoint.com/:b:/g/personal/dimas_faisal_kalbeconsumerhealth_co_id/IQCZwpJWV070Q4jEPrqsYv8sAUjmjM3vtWgGwWwia91MFfk?e=iwDQIo\\n\\nHasil Cek Fisik : https://kalbeconsumerhealth-my.sharepoint.com/:b:/g/personal/dimas_faisal_kalbeconsumerhealth_co_id/IQCxE4R5x_0tS4Pq1wU5jC-KAVy-gTFGZ6OaGtZQ-8FJSnU?e=IbVwOa\\n" → "PM Release\\n\\nProtokol : https://kalbeconsumerhealth-my.sharepoint.com/:b:/g/personal/dimas_faisal_kalbeconsumerhealth_co_id/IQCZwpJWV070Q4jEPrqsYv8sAUjmjM3vtWgGwWwia91MFfk?e=iwDQIo\\n\\nHasil Cek Fisik : https://kalbeconsumerhealth-my.sharepoint.com/:b:/g/personal/dimas_faisal_kalbeconsumerhealth_co_id/IQCxE4R5x_0tS4Pq1wU5jC-KAVy-gTFGZ6OaGtZQ-8FJSnU?e=IbVwOa\\n"
74	2026-08-11 02:44:10.388816	TS B7	Admin	update	Diversifikasi PM	PM_08_2026_002	Update: (tidak ada perubahan)||
75	2026-08-11 02:44:25.094276	TS B7	Admin	update	Diversifikasi PM	PM_08_2026_002	Update: (tidak ada perubahan)||
76	2026-08-11 02:44:42.472164	TS B7	Admin	update	Diversifikasi PM	PM_08_2026_002	Update: pm_hasil_analisa||pm_hasil_analisa: "On Progress" → "Release"
77	2026-08-11 03:01:30.224152	TS B7	Admin	create	Diversifikasi PM	PM_08_2026_003	Membuat data baru PM_08_2026_003
78	2026-08-11 08:48:40.119027	TS B7	Admin	create	Diversifikasi PM	PM_08_2026_004	Membuat data baru PM_08_2026_004
79	2026-08-11 09:00:17.990499	TS B7	Admin	create	Diversifikasi PM	PM_08_2026_005	Membuat data baru PM_08_2026_005
80	2026-08-11 09:02:22.445035	TS B7	Admin	update	Diversifikasi PM	PM_08_2026_005	Update: kesimpulan||kesimpulan: "PM Realease" → "PM Realease, Done MPN dan bisa dilanjutkan untuk implementasi"
82	2026-08-11 09:02:50.607965	TS B7	Admin	update	Diversifikasi PM	PM_08_2026_004	Update: kesimpulan||kesimpulan: "PM realease" → "PM Realease, Done MPN dan bisa dilanjutkan untuk implementasi"
83	2026-08-11 09:04:15.306481	TS B7	Admin	update	Diversifikasi PM	PM_08_2026_005	Update: no_batch_material||no_batch_material: "MD09-04-2026" → "MD 09-04-2026"
87	2026-10-05 00:54:04.00672	TS B7	Admin	update	Diversifikasi PM	PM_07_2026_001	Update: trial_kode_produk||trial_kode_produk: "(kosong)" → "LEXU1"
88	2026-10-05 01:07:38.705685	TS B7	Admin	update	Diversifikasi PM	PM_07_2026_001	Update: trial_no_batch, trial_hasil_final, link_file_diversifikasi, kesimpulan||trial_no_batch: "(kosong)" → "JJ166"\ntrial_hasil_final: "(kosong)" → "TMS"\nlink_file_diversifikasi: "(kosong)" → "https://kalbeconsumerhealth.sharepoint.com/:f:/s/TSCikarang/IgDVQAIMAVr3QozBhdEZzqiBASHO8K_VZ8NoQkalzu4KqRY?e=D7AbSY"\nkesimpulan: "(kosong)" → "Hasil trial karton diversifikasi belum menunjukkan performa setara dengan karton existing atau TMS, sehingga diperlukan perbaikan sampel oleh vendor untuk mencegah double feeding oleh vakum."
89	2026-10-05 01:33:05.690298	TS B7	Admin	create	Diversifikasi PM	PM_10_2026_001	Membuat data baru PM_10_2026_001
90	2026-10-05 01:33:35.384553	TS B7	Admin	update	Diversifikasi PM	PM_10_2026_001	Update: link_file_diversifikasi, trial_hasil_final||link_file_diversifikasi: "(kosong)" → "https://kalbeconsumerhealth.sharepoint.com/:f:/s/TSCikarang/IgDVQAIMAVr3QozBhdEZzqiBASHO8K_VZ8NoQkalzu4KqRY?e=D7AbSY"\ntrial_hasil_final: "(kosong)" → "OP"
91	2026-10-05 01:56:46.196055	TS B7	Admin	update	Diversifikasi PM	PM_10_2026_001	Update: no_batch_material||no_batch_material: "-" → "Kedatangan 01/09/206 dan 14/09/2026"
97	2026-10-05 03:44:15.688136	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_001	Update: status_project||status_project: "On Progress" → "Done"
101	2026-10-05 04:05:08.187688	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_002	Update: no_batch_scale_up||no_batch_scale_up: "JE1" → "HWPTD322"
102	2026-10-05 04:21:02.992548	TS B7	Admin	create	Diversifikasi RM	RM_10_2026_004	Membuat data baru RM_10_2026_004
104	2026-10-05 04:37:55.572014	TS B7	Admin	create	Diversifikasi RM	RM_10_2026_006	Membuat data baru RM_10_2026_006
105	2026-10-05 04:39:48.997369	TS B7	Admin	create	Diversifikasi RM	RM_10_2026_007	Membuat data baru RM_10_2026_007
81	2026-08-11 09:02:33.63252	TS B7	Admin	update	Diversifikasi PM	PM_08_2026_005	Update: (tidak ada perubahan)||
84	2026-08-11 09:09:23.237395	TS B7	Admin	update	Diversifikasi PM	PM_08_2026_005	Update: manufacture||manufacture: "(kosong)" → "DAYA CIPTA KEMASINDO, PT"
85	2026-08-11 09:23:30.451499	TS B7	Admin	create	Diversifikasi PM	PM_08_2026_006	Membuat data baru PM_08_2026_006
86	2026-08-12 03:29:13.828913	TS B7	Admin	create	Diversifikasi PM	PM_08_2026_007	Membuat data baru PM_08_2026_007
92	2026-10-05 02:17:24.602808	TS B7	Admin	create	Diversifikasi PM	PM_10_2026_002	Membuat data baru PM_10_2026_002
93	2026-10-05 02:21:49.604712	TS B7	Admin	update	Diversifikasi PM	PM_10_2026_002	Update: trial_hasil_final, trial_no_batch, kesimpulan||trial_hasil_final: "(kosong)" → "MS"\ntrial_no_batch: "(kosong)" → "Line A,B,D,E, dan K"\nkesimpulan: "(kosong)" → "Terdapat item yang kurang rapi pada ujung kartonnya. Namun produksi perdana tetap dilanjutkan karena hasilnya diterima dengan catatan"
94	2026-10-05 03:31:36.532508	TS B7	Admin	create	Diversifikasi RM	RM_10_2026_001	Membuat data baru RM_10_2026_001
95	2026-10-05 03:38:04.672582	TS B7	Admin	create	Diversifikasi RM	RM_10_2026_002	Membuat data baru RM_10_2026_002
96	2026-10-05 03:42:46.241023	TS B7	Admin	create	Diversifikasi RM	RM_10_2026_003	Membuat data baru RM_10_2026_003
98	2026-10-05 03:52:44.567919	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_001	Update: (tidak ada perubahan)||
99	2026-10-05 03:54:35.874539	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_001	Update: kesimpulan||kesimpulan: "Pilot scale PEBJ3 memenuhi syarat, dilakukan registrasi active di bulan juni 2026" → "- Pilot scale PEBJ3 memenuhi syarat, dilakukan registrasi active di bulan juni 2026\\n- Optimalisasi di produksi"
100	2026-10-05 04:02:07.207463	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_002	Update: no_batch_scale_up, kesimpulan, status_project, scale_up_status||no_batch_scale_up: "(kosong)" → "JE1"\nkesimpulan: "(kosong)" → "Done registrasi Extra Joss Mangga (PEMA3) dan Anggur (PEGA3)"\nstatus_project: "On Progress" → "Done"\nscale_up_status: "(kosong)" → "Release"
103	2026-10-05 04:29:28.959795	TS B7	Admin	create	Diversifikasi RM	RM_10_2026_005	Membuat data baru RM_10_2026_005
106	2026-10-05 04:41:10.954788	TS B7	Admin	update	Diversifikasi RM	RM_10_2026_001	Update: rm_status||rm_status: "On Progress" → "Release"
107	2026-10-05 04:41:24.476961	TS B7	Admin	update	Diversifikasi RM	RM_10_2026_002	Update: rm_status||rm_status: "On Progress" → "Release"
108	2026-10-05 04:41:39.509508	TS B7	Admin	update	Diversifikasi RM	RM_10_2026_003	Update: rm_status||rm_status: "On Progress" → "Release"
109	2026-10-07 09:12:33.736437	TS B7	Admin	update	Diversifikasi PM	PM_07_2026_001	Update: kesimpulan||kesimpulan: "Hasil trial karton diversifikasi belum menunjukkan performa setara dengan karton existing atau TMS, sehingga diperlukan perbaikan sampel oleh vendor untuk mencegah double feeding oleh vakum." → "Hasil trial karton diversifikasi belum menunjukkan performa setara dengan karton existing atau TMS, sehingga diperlukan perbaikan sampel oleh vendor untuk mencegah double feeding oleh vakum"
110	2026-11-04 01:21:18.926978	TS B7	Admin	update	Diversifikasi RM	RM_10_2026_003	Update: (tidak ada perubahan)||
111	2026-11-04 01:32:42.951974	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_016	Update: status_project, scale_up_kode_produk, no_batch_scale_up, scale_up_status, link_file_diversifikasi, kesimpulan||status_project: "On Progress" → "Done"\nscale_up_kode_produk: "(kosong)" → "LEXUA"\nno_batch_scale_up: "(kosong)" → "JB102"\nscale_up_status: "(kosong)" → "Release"\nlink_file_diversifikasi: "(kosong)" → "https://kalbeconsumerhealth.sharepoint.com/:f:/s/TSCikarang/IgA8ryq5WHMnQasd9c04ExqDAfWWmSFe7XpCAEvSiBH4c8k?e=Cez6uX"\nkesimpulan: "(kosong)" → "Hasil lab scale dan pilot scale MS"
112	2026-11-04 01:36:12.955325	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_015	Update: status_project||status_project: "On Progress" → "Done"
113	2026-11-04 01:37:26.283048	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_004	Update: (tidak ada perubahan)||
114	2026-11-04 01:41:12.475348	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_006	Update: (tidak ada perubahan)||
115	2026-11-04 01:41:48.105817	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_007	Update: (tidak ada perubahan)||
116	2026-11-04 01:49:17.876282	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_008	Update: rm_status, kesimpulan, rm_cek_karakteristik||rm_status: "On Progress" → "Release"\nkesimpulan: "(kosong)" → "produk delisting, tidak akan lanjut pilot\\u200b"\nrm_cek_karakteristik: "TMS" → "MS"
117	2026-11-04 01:54:38.348055	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_010	Update: rm_fisik, status_project, rm_sensori_material, rm_kimia, rm_status, kesimpulan||rm_fisik: "TMS" → "MS"\nstatus_project: "On Progress" → "Drop"\nrm_sensori_material: "OP" → "N/A"\nrm_kimia: "MS" → "TMS"\nrm_status: "On Progress" → "Reject"\nkesimpulan: "(kosong)" → "Tidak dilanjut pilot scale"
118	2026-11-04 01:57:38.163015	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_009	Update: link_file_diversifikasi, rm_status, kesimpulan, rm_sensori_material||link_file_diversifikasi: "(kosong)" → "https://kalbeconsumerhealth.sharepoint.com/:f:/s/TSCikarang/IgDBTAKpVZgMRJOax3Mjom_qAXNaUsfmo6BhVA2GdQR5H-M?e=GsXjKz"\nrm_status: "On Progress" → "Release"\nkesimpulan: "(kosong)" → "OP produksi perdana pada PEMA3"\nrm_sensori_material: "OP" → "N/A"
119	2026-11-04 01:59:55.215239	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_009	Update: (tidak ada perubahan)||
120	2026-11-04 02:01:03.76952	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_011	Update: kesimpulan, status_project||kesimpulan: "(kosong)" → "Sampel tidak cukup untuk stabtest dan RM tdk support Jumbo Bag"\nstatus_project: "On Progress" → "Done"
121	2026-11-04 02:01:13.967589	TS B7	Admin	update	Diversifikasi PM	PM_10_2026_001	Update: trial_no_batch, kesimpulan||trial_no_batch: "(kosong)" → "JK192"\nkesimpulan: "(kosong)" → "Hasil trial menunjukan bahwa karton divers masih belum setara sepenuhnya dengan karton eisting karena masih terjadi ada beberapa kendala yang terjadi, akan tetapi karton divers masih dapat dipertimbangkan sebagai alternatif karton eksisting dengan catatan vendor perlu melakukan evaluasi dan improvement untuk mengoptimalkan kualitas serta performa karton pada proses Auto Case Packer."
122	2026-11-04 02:10:02.631594	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_012	Update: kesimpulan||kesimpulan: "(kosong)" → "OP pilot scale pada perwakilan produk PEBJ4"
123	2026-11-04 02:10:36.473177	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_012	Update: link_file_diversifikasi||link_file_diversifikasi: "(kosong)" → "https://kalbeconsumerhealth.sharepoint.com/:f:/s/TSCikarang/IgCd_1dhT7IeQ5dT4Gg9z7EtAYAH5P5FvaNnpqcuMTCVAVM?e=rVLedf"
124	2026-11-04 02:11:00.062405	TS B7	Admin	update	Diversifikasi PM	PM_10_2026_001	Update: trial_hasil_final||trial_hasil_final: "OP" → "MS"
125	2026-11-04 02:12:13.484662	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_005	Update: kesimpulan||kesimpulan: "(kosong)" → "Menunggu perbaikan sampel dr flv house\\n"
126	2026-11-04 02:17:12.338563	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_013	Update: rm_sensori_material, kesimpulan, rm_status, rm_cek_karakteristik||rm_sensori_material: "OP" → "MS"\nkesimpulan: "(kosong)" → "All parameter MS, dilanjutkan ke pilot scale"\nrm_status: "On Progress" → "Release"\nrm_cek_karakteristik: "OP" → "MS"
127	2026-11-04 02:36:54.483442	TS B7	Admin	update	Diversifikasi PM	PM_10_2026_001	Update: trial_hasil_final||trial_hasil_final: "MS" → "Accepted with variance"
128	2026-11-04 03:39:05.514361	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_005	Update: rm_cek_karakteristik, rm_fisik, rm_kimia, rm_mikrobiologi||rm_cek_karakteristik: "MS" → "OP"\nrm_fisik: "MS" → "OP"\nrm_kimia: "MS" → "OP"\nrm_mikrobiologi: "MS" → "OP"
129	2026-11-04 03:39:46.491358	TS B7	Admin	update	Diversifikasi RM	RM_10_2026_005	Update: status_project||status_project: "On Progress" → "Drop"
130	2026-11-04 03:40:11.319744	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_010	Update: (tidak ada perubahan)||
131	2026-11-04 03:42:07.095578	TS B7	Admin	update	Diversifikasi RM	RM_10_2026_004	Update: status_project||status_project: "On Progress" → "Drop"
132	2026-11-04 03:42:34.354737	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_002	Update: rm_status||rm_status: "On Progress" → "Release"
133	2026-11-04 03:45:06.885867	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_011	Update: (tidak ada perubahan)||
134	2026-11-04 03:45:47.216283	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_011	Update: (tidak ada perubahan)||
135	2026-11-04 03:49:29.18724	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_007	Update: scale_up_status, kesimpulan||scale_up_status: "(kosong)" → "N/A"\nkesimpulan: "(kosong)" → "Tidak dilakukan pilot scale krn produk delisting"
136	2026-11-04 03:49:44.689791	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_007	Update: perlu_analisa_andev||perlu_analisa_andev: "(kosong)" → "No"
137	2026-11-04 03:50:08.615627	TS B7	Admin	update	Diversifikasi RM	RM_10_2026_004	Update: scale_up_status||scale_up_status: "(kosong)" → "N/A"
138	2026-11-04 03:50:18.702674	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_010	Update: scale_up_status||scale_up_status: "(kosong)" → "N/A"
139	2026-11-04 03:50:33.247233	TS B7	Admin	update	Diversifikasi RM	RM_10_2026_005	Update: scale_up_status||scale_up_status: "(kosong)" → "N/A"
140	2026-11-04 03:52:07.323693	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_014	Update: scale_up_status||scale_up_status: "(kosong)" → "N/A"
141	2026-11-04 03:53:33.369148	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_015	Update: scale_up_status||scale_up_status: "(kosong)" → "N/A"
142	2026-11-04 03:54:05.914695	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_008	Update: scale_up_status||scale_up_status: "(kosong)" → "N/A"
143	2026-11-04 03:55:41.436876	TS B7	Admin	update	Diversifikasi PM	PM_10_2026_001	Update: trial_hasil_final||trial_hasil_final: "Accepted with variance" → "TMS"
144	2026-11-04 04:01:50.023974	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_010	Update: rm_sensori_material, scale_up_status, kesimpulan, rm_cek_karakteristik, rm_status, rm_kimia||rm_sensori_material: "N/A" → "MS"\nscale_up_status: "N/A" → "(kosong)"\nkesimpulan: "Tidak dilanjut pilot scale" → "OP stabtest pada PEMA3"\nrm_cek_karakteristik: "TMS" → "MS"\nrm_status: "Reject" → "Release"\nrm_kimia: "TMS" → "MS"
145	2026-11-04 04:29:21.865812	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_010	Update: status_project||status_project: "Drop" → "On Progress"
146	2026-11-04 04:30:02.286735	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_008	Update: (tidak ada perubahan)||
147	2026-11-04 04:31:36.793273	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_014	Update: status_project||status_project: "On Progress" → "Done"
148	2026-11-04 04:32:59.711918	TS B7	Admin	update	Diversifikasi RM	RM_10_2026_004	Update: status_project||status_project: "Drop" → "On Progress"
149	2026-11-13 02:22:16.854834	TS B7	Admin	update	Diversifikasi RM	RM_10_2026_004	Update: rm_kimia||rm_kimia: "MS" → "Accepted with variance"
150	2026-11-13 02:22:30.578345	TS B7	Admin	update	Diversifikasi RM	RM_10_2026_004	Update: rm_kimia||rm_kimia: "Accepted with variance" → "MS"
151	2026-11-30 04:12:45.052823	TS B7	Admin	update	Diversifikasi RM	RM_10_2026_007	Update: rm_kimia, rm_fisik, rm_sensori_material, rm_cek_karakteristik, rm_mikrobiologi, rm_status, kesimpulan||rm_kimia: "(kosong)" → "MS"\nrm_fisik: "(kosong)" → "TMS"\nrm_sensori_material: "(kosong)" → "MS"\nrm_cek_karakteristik: "(kosong)" → "MS"\nrm_mikrobiologi: "(kosong)" → "MS"\nrm_status: "(kosong)" → "Reject"\nkesimpulan: "(kosong)" → "kedua batch TMS pada spec gravity, karena hasilnya melebihi spek B7"
152	2026-11-30 04:22:42.967789	TS B7	Admin	update	Diversifikasi RM	RM_10_2026_006	Update: rm_sensori_material, kesimpulan, rm_mikrobiologi, rm_cek_karakteristik, rm_status, rm_fisik, rm_kimia||rm_sensori_material: "(kosong)" → "MS"\nkesimpulan: "(kosong)" → "Spec vendor lebih luas dari pada spec B7"\nrm_mikrobiologi: "(kosong)" → "MS"\nrm_cek_karakteristik: "(kosong)" → "MS"\nrm_status: "(kosong)" → "Release"\nrm_fisik: "(kosong)" → "MS"\nrm_kimia: "(kosong)" → "MS"
153	2026-11-30 04:27:56.513121	TS B7	Admin	create	Diversifikasi RM	RM_11_2026_001	Membuat data baru RM_11_2026_001
154	2026-11-30 04:28:49.167233	TS B7	Admin	update	Diversifikasi RM	RM_07_2026_003	Update: no_batch_material||no_batch_material: "W0251010751, Wo251010752, W0251010753" → "W0251010751, W0251010752, W0251010753"
155	2026-11-30 04:37:21.494013	TS B7	Admin	create	Diversifikasi RM	RM_11_2026_002	Membuat data baru RM_11_2026_002
\.


--
-- Data for Name: diversifikasi_pm; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.diversifikasi_pm (id, nomor_pm, revision, parent_id, status_project, tgl_penerimaan, kode_item, nama_material, manufacture, no_batch_material, pm_tgl_analisa, pm_tgl_report, pm_hasil_analisa, pm_keterangan, trial_kode_produk, trial_no_batch, trial_hasil_final, link_file_diversifikasi, kesimpulan, created_at, updated_at, created_by, updated_by, deleted_at, deleted_by) FROM stdin;
9	PM_10_2026_001	0	\N	On Progress	2026-09-01	3ME019000	KARTON EXTRA JOSS ULTIMATE/466x743	TRISTAR MAKMUR KARTONINDO, PT	Kedatangan 01/09/206 dan 14/09/2026	2026-09-14	2026-09-14	Release	Hasil cek fisik MS dan bisa dilanjutkan untuk trial mesin	LEXU1 	JK192	TMS	https://kalbeconsumerhealth.sharepoint.com/:f:/s/TSCikarang/IgDVQAIMAVr3QozBhdEZzqiBASHO8K_VZ8NoQkalzu4KqRY?e=D7AbSY	Hasil trial menunjukan bahwa karton divers masih belum setara sepenuhnya dengan karton eisting karena masih terjadi ada beberapa kendala yang terjadi, akan tetapi karton divers masih dapat dipertimbangkan sebagai alternatif karton eksisting dengan catatan vendor perlu melakukan evaluasi dan improvement untuk mengoptimalkan kualitas serta performa karton pada proses Auto Case Packer.	2026-10-05 01:33:05.592346	2026-11-04 03:55:41.426085			\N	\N
3	PM_08_2026_002	0	\N	Done	2024-09-04	2DE009010	PACK EXTRA JOSS ACTIVE (ISI 12)/82x42x62	PT PENJALINDO NUSANTARA	Sample Blank	2024-09-04	2024-09-04	Release	PM dapat dilanjutkan untuk trial	PEBJ3 - Cikarang	GJ269F	MS	https://kalbeconsumerhealth-my.sharepoint.com/:b:/g/personal/dimas_faisal_kalbeconsumerhealth_co_id/IQBGR-cMNzbcTKspfIw60sO0AcS030i7hn4LP2F4q5Bb9mA?e=GXIK4g	PM realease.\n\nProtokol : https://kalbeconsumerhealth-my.sharepoint.com/:b:/g/personal/dimas_faisal_kalbeconsumerhealth_co_id/IQCD6xZbgv00RZnKSIKt-SoRAUnyYb6RrLyd6f6Ufh8SRlM?e=MVzdYa	2026-08-11 02:33:33.425403	2026-08-11 02:44:42.470979			\N	\N
4	PM_08_2026_003	0	\N	Done	2024-05-07	3ME032000	KARTON EXTRA JOSS GO/380x257x170	MULTIBOX INDAH, PT	Keadatangan bulan mei 2024	2024-05-07	2024-05-07	Release	Hasil cek PM release, sehingga dapat dilanjutkan utuk trial mesin						2026-08-11 03:01:30.199419	2026-08-11 03:01:30.199419		\N	\N	\N
5	PM_08_2026_004	0	\N	Done	2026-04-13	3ME020000	KARTON EXTRA JOSS ACTIVE B7/433x259x129	DAYA CIPTA KEMASINDO, PT	MD 09-04-2026	2026-04-13	2026-04-13	Release	Hasil cek fiisk realease, PM dapat dilanjutkan untuk trial Mesin	PEBJ3 - Cikarang	-	MS	https://kalbeconsumerhealth-my.sharepoint.com/:b:/g/personal/dimas_faisal_kalbeconsumerhealth_co_id/IQChOu0hn9ibTr0gGgRyYv_pATB_5QXeNJaCCXffI0U6vkc?e=qPBBpg	PM Realease, Done MPN dan bisa dilanjutkan untuk implementasi	2026-08-11 08:48:40.11586	2026-08-11 09:02:50.606877			\N	\N
6	PM_08_2026_005	0	\N	Done	2026-04-13	3ME020000	KARTON EXTRA JOSS ACTIVE B7/433x259x129	DAYA CIPTA KEMASINDO, PT	MD 09-04-2026	2026-04-13	2026-04-13	Release	Hasil cek fisik release, PM dapat dilanjutkan untuk trial mesin	PEBJ3 - Cikarang	-	MS	https://kalbeconsumerhealth-my.sharepoint.com/:b:/g/personal/dimas_faisal_kalbeconsumerhealth_co_id/IQChOu0hn9ibTr0gGgRyYv_pATB_5QXeNJaCCXffI0U6vkc?e=qPBBpg	PM Realease, Done MPN dan bisa dilanjutkan untuk implementasi	2026-08-11 09:00:17.988993	2026-08-11 09:09:23.232588			\N	\N
2	PM_08_2026_001	0	\N	Done	2024-09-04	2DE008010	PACK EXTRA JOSS ACTIVE (ISI 6)/62x24x82	PT PENJALINDO NUSANTARA	Sample Blank	2024-09-04	2024-09-04	Release	PM dapat dilanjutkan untuk trial	PEGM1 - Cikarang	GJ433T	MS	https://kalbeconsumerhealth-my.sharepoint.com/:b:/g/personal/dimas_faisal_kalbeconsumerhealth_co_id/IQCZwpJWV070Q4jEPrqsYv8sAUjmjM3vtWgGwWwia91MFfk?e=iwDQIo	PM Release\n\nProtokol : https://kalbeconsumerhealth-my.sharepoint.com/:b:/g/personal/dimas_faisal_kalbeconsumerhealth_co_id/IQCZwpJWV070Q4jEPrqsYv8sAUjmjM3vtWgGwWwia91MFfk?e=iwDQIo\n\nHasil Cek Fisik : https://kalbeconsumerhealth-my.sharepoint.com/:b:/g/personal/dimas_faisal_kalbeconsumerhealth_co_id/IQCxE4R5x_0tS4Pq1wU5jC-KAVy-gTFGZ6OaGtZQ-8FJSnU?e=IbVwOa\n	2026-08-11 02:16:19.867885	2026-08-11 02:43:59.836872			\N	\N
7	PM_08_2026_006	0	\N	Done	2026-01-27	2DE045010	PACK EXTRA JOSS ACTIVE (ISI 12)/82x42x62	MEDIATAMA PERKASA, CV	220126MPE	2026-01-27	2026-01-28	Release	Hasil cek fisik realease, PM dapat dilanjutkan untuk trial mesin	PEBJ3 - Cikarang	JA702G, JA713A	MS	https://kalbeconsumerhealth-my.sharepoint.com/:b:/g/personal/dimas_faisal_kalbeconsumerhealth_co_id/IQA43w3MCxxFQo3rPo8CskdpAQEi-VIIpf3fsWzVgiJ7UZc?e=irNKRB	PM release, Done implementasi komersial	2026-08-11 09:23:30.434986	2026-08-11 09:23:30.434986		\N	\N	\N
8	PM_08_2026_007	0	\N	Done	2026-01-27	2DE044010	PACK EXTRA JOSS ACTIVE (ISI 6)/62x24x82	MEDIATAMA PERKASA, CV		\N	\N								2026-08-12 03:29:13.818283	2026-08-12 03:29:13.818283		\N	\N	\N
10	PM_10_2026_002	0	\N	Done	2026-09-10	3ME020000	KARTON EXTRA JOSS ACTIVE B7/433x259x129	DAYA CIPTA KEMASINDO, PT	3K/2609/0036	2026-09-10	2026-09-10	Release	Potongan ujung karton kurang rapi sebanyak 31 ikat dari 50 ikat yang disampling.\nDiterima dengan catatan	PEBJ4	Line A,B,D,E, dan K	MS		Terdapat item yang kurang rapi pada ujung kartonnya. Namun produksi perdana tetap dilanjutkan karena hasilnya diterima dengan catatan	2026-10-05 02:17:24.549745	2026-10-05 02:21:49.588579			\N	\N
1	PM_07_2026_001	0	\N	On Progress	2026-07-06	3ME019000	KARTON EXTRA JOSS ULTIMATE/466x743	PT DAYA CIPTA KEMASINDO	Kedatangan 6/07/2026 dan MD 6/08/2026	2026-07-08	2026-07-13	Release	Hasil cek fisik dilakukan dua kali pada bulan juli dan agustus yang memperoleh hasil release dari semua parameter, sehingga PM dapat dilanjutkan untuk dilakukan trial mesin.	LEXU1	JJ166	TMS	https://kalbeconsumerhealth.sharepoint.com/:f:/s/TSCikarang/IgDVQAIMAVr3QozBhdEZzqiBASHO8K_VZ8NoQkalzu4KqRY?e=D7AbSY	Hasil trial karton diversifikasi belum menunjukkan performa setara dengan karton existing atau TMS, sehingga diperlukan perbaikan sampel oleh vendor untuk mencegah double feeding oleh vakum	2026-07-06 07:30:34.979787	2026-10-07 09:12:33.688384			\N	\N
\.


--
-- Data for Name: diversifikasi_produk; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.diversifikasi_produk (id, diversifikasi_rm_id, kode_produk, produk_tgl_kirim_qc, produk_tgl_keluar_hasil, produk_fisik, produk_kimia, produk_mikrobiologi, produk_sensori, produk_cek_karakteristik, stabtest_fisik, stabtest_kimia, stabtest_mikrobiologi, stabtest_sensori_dfct, stabtest_status, keterangan, created_at, updated_at) FROM stdin;
75	3	PEBJ3 - Cikarang	2026-02-03	2026-02-19	MS	MS	MS	MS	MS	MS	MS	MS	MS	Release	Hasil TA dan stresstest lab scale memenuhi syarat, dilanjutkan untuk pilot scale di produk PEBJ3	2026-11-30 04:28:49.154439	2026-11-30 04:28:49.154439
39	1	PEBJ3 - Cikarang	2026-01-09	2026-01-19	MS	MS	MS	MS	MS	MS	MS	MS	MS	Release	Hasil TA dan stresstest lab scale memenuhi syarat, dilanjutkan untuk pilot scale di produk PEBJ3	2026-10-05 03:54:35.873256	2026-10-05 03:54:35.873256
42	17	PEBJ4 - Cikarang	\N	\N												2026-10-05 04:41:10.953491	2026-10-05 04:41:10.953491
43	18	PEBJ4 - Cikarang	\N	\N												2026-10-05 04:41:24.475567	2026-10-05 04:41:24.475567
45	19	PEBJ4 - Cikarang	2026-10-14	\N	OP	OP	OP	OP	OP	OP	OP	OP	OP	On Progress		2026-11-04 01:21:18.766215	2026-11-04 01:21:18.766215
46	16	LEXU1 - Cikarang	2026-03-30	2026-05-01	MS	MS	MS	MS	MS	MS	MS	MS	MS	Release		2026-11-04 01:32:42.881632	2026-11-04 01:32:42.881632
48	4	PEGM1 - Cikarang	2026-03-04	2026-03-04	OP	OP	OP	OP	OP	OP	OP	OP	OP	Release	Hasil TA dan stresstest lab scale memenuhi syarat, dilanjutkan untuk pilot scale di produk PEGM1	2026-11-04 01:37:26.281719	2026-11-04 01:37:26.281719
49	6	LEXU1 - Cikarang	2026-06-26	2026-08-10	MS	OP	MS	MS	MS	MS	MS	MS	MS	Release	Hasil stabtest release, dilanjutkan ke produksi perdana	2026-11-04 01:41:12.473321	2026-11-04 01:41:12.473321
54	9	LEXU1 - Cikarang	2026-07-10	2026-08-06	MS	MS	MS	MS	MS	MS	MS	MS	MS	Release	TMS Vit.B6 pada hari ke-30 	2026-11-04 01:59:55.213359	2026-11-04 01:59:55.213359
55	9	PEMA3 - Cikarang	2026-05-13	2026-07-16	MS	MS	MS	MS	MS	MS	MS	MS	MS	Release	Dilanjutkan pilot scale 	2026-11-04 01:59:55.213359	2026-11-04 01:59:55.213359
58	12	PEGA3 - Cikarang	2026-07-28	2026-08-18	MS	OP	MS	MS	MS	MS	MS	MS	MS	Release	All parameter MS, dilanjutkan pilot scale	2026-11-04 02:10:36.471703	2026-11-04 02:10:36.471703
59	12	PEMA3 - Cikarang	2026-09-11	2026-10-14	MS	MS	MS	MS	MS	MS	MS	MS	MS	Release	All parameter MS, dilanjutkan pilot scale	2026-11-04 02:10:36.471703	2026-11-04 02:10:36.471703
60	13	LEXU1 - Cikarang	2026-06-10	2026-07-13	MS	MS	MS	MS	MS	MS	MS	MS	MS	Release	All parameter MS	2026-11-04 02:17:12.31043	2026-11-04 02:17:12.31043
62	2	PEBJ3 - Cikarang	2026-05-06	2026-06-01	MS	MS	MS	MS	MS	MS	MS	MS	MS	Release	Semua parameter masih MS	2026-11-04 03:42:34.35332	2026-11-04 03:42:34.35332
64	11		\N	\N										N/A	Tidak dilakukan stabtest karena sampel kurang	2026-11-04 03:45:47.215032	2026-11-04 03:45:47.215032
66	7	PBSJ1 - Cikarang	2026-07-21	2026-08-24	MS	MS	MS	MS	MS	MS	MS	MS	MS	Release	All parameter MS	2026-11-04 03:49:44.688345	2026-11-04 03:49:44.688345
69	15	PBSJ1 - Cikarang	2026-02-02	\N	MS	MS	MS	MS	MS	MS	MS	MS	MS	Release		2026-11-04 03:53:33.367508	2026-11-04 03:53:33.367508
72	10	LEXU1 - Cikarang	2026-06-10	2026-08-11	MS	TMS	MS	TMS	MS	MS	TMS	MS	N/A	Reject	Hasil stabtest TMS pada vit.B6 dan brix over dan triangle TMS	2026-11-04 04:29:21.773978	2026-11-04 04:29:21.773978
73	8	PBSJ1 - Cikarang	2026-07-21	2026-08-26	MS	MS	MS	MS	MS	TMS	MS	MS	MS	Release	produk delisting, tidak akan lanjut pilot​	2026-11-04 04:30:02.285123	2026-11-04 04:30:02.285123
74	14	LEXU1 - Cikarang	\N	\N												2026-11-04 04:31:36.791751	2026-11-04 04:31:36.791751
\.


--
-- Data for Name: diversifikasi_produk_pm; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.diversifikasi_produk_pm (id, diversifikasi_pm_id, kode_produk, produk_tgl_kirim_qc, produk_tgl_keluar_hasil, evaluasi_as_kemasan, produk_fisik, produk_kimia, produk_mikrobiologi, produk_sensori, produk_cek_karakteristik, stabtest_fisik, stabtest_kimia, stabtest_mikrobiologi, stabtest_sensori_dfct, stabtest_keterangan, stabtest_status, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: diversifikasi_rm; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.diversifikasi_rm (id, nomor_rm, revision, parent_id, status_project, tgl_kirim_cpro, tgl_terima_ts, kode_item, nama_material, manufacture, no_batch_material, perlu_analisa_andev, andev_kimia, andev_verifikasi_ma, andev_status, rm_tgl_kirim_qc, rm_tgl_keluar_hasil_analisa, rm_fisik, rm_kimia, rm_mikrobiologi, rm_sensori_material, rm_cek_karakteristik, rm_status, scale_up_kode_produk, no_batch_scale_up, scale_up_status, tgl_dilakukan_scale_up, scale_up_tgl_kirim_qc, scale_up_tgl_keluar_hasil_analisa, link_file_diversifikasi, kesimpulan, created_at, updated_at, created_by, updated_by, deleted_at, deleted_by) FROM stdin;
13	RM_07_2026_013	0	\N	On Progress	2026-05-07	2026-05-07	2AS012000	SUCROSE (GULA PASIR)	PT Rejoso Manis Indonesia	PB-1135/RMI/XI/25	No	TMS	TMS	On Progress	2026-05-07	2026-05-20	MS	MS	MS	MS	MS	Release				\N	\N	\N	https://drive.google.com/drive/folders/1jrzR-gZToOgqH5a3OU4GL8w7ASnZsMr1?usp=sharing	All parameter MS, dilanjutkan ke pilot scale	2026-07-02 03:53:46.36902	2026-11-04 02:17:12.31043			\N	\N
7	RM_07_2026_007	0	\N	On Progress	2026-05-11	2026-05-12	1AC012000	CITRUS AURANTIFOLIA FRUCTUS DRY EXTRACT	Natrindo Surya Prima, PT	LB42826-04,LB42826-05, LB42826-03	No				2026-05-12	2026-06-04	MS	MS	MS	MS	MS	Release			N/A	\N	\N	\N	https://drive.google.com/drive/folders/1ANMJrRHpq9Ri3SWbKbs0jnE4AHJFyaDV?usp=sharing	Tidak dilakukan pilot scale krn produk delisting	2026-07-01 07:54:48.912161	2026-11-04 03:49:44.688345			\N	\N
8	RM_07_2026_008	0	\N	On Progress	2026-03-10	2026-03-13	1AC012000	CITRUS AURANTIFOLIA FRUCTUS DRY EXTRACT	Phytochemindo Reksa, PT	T21B06801, T24B06B03, T24B06802	No				2026-03-13	2026-04-07	TMS	MS	MS	TMS	MS	Release			N/A	\N	\N	\N	https://drive.google.com/drive/folders/1rixeIsmJ7ysH4N8V-gIl30s2iGI6v6YU?usp=drive_link	produk delisting, tidak akan lanjut pilot​	2026-07-01 08:08:14.096892	2026-11-04 04:30:02.285123			\N	\N
10	RM_07_2026_010	0	\N	On Progress	2026-05-05	2026-05-06	2AS007000	SODIUM CHLORIDE	Garam Dua Musim	G04005M25, G04004M25, G04006M25	No				2026-05-06	2026-06-04	MS	MS	MS	MS	MS	Release				\N	\N	\N		OP stabtest pada PEMA3	2026-07-01 08:29:56.466783	2026-11-04 04:29:21.773978			\N	\N
1	RM_07_2026_001	0	\N	Done	2025-11-12	2025-11-17	2AS006000J	SODIUM BICARBONATE	Novabay Pte Ltd	1000029462, 1000032751, 1000033565	No	OP	OP	On Progress	2025-11-17	2025-11-24	MS	MS	MS	MS	MS	Release	PEBJ3 - Cikarang	1000034586	Release	2026-06-21	2026-06-21	2026-06-22	https://drive.google.com/drive/folders/1O1Et4OTBULqoF7p-E6sECaz2ll4zbGgO?usp=drive_link	- Pilot scale PEBJ3 memenuhi syarat, dilakukan registrasi active di bulan juni 2026\n- Optimalisasi di produksi	2026-07-01 01:38:21.848479	2026-10-05 03:54:35.873256			\N	\N
20	RM_10_2026_004	0	\N	On Progress	2026-08-26	2026-08-31	2AC006000J	CITRIC ACID ANHYDROUS	TTCA Co., Ltd - TSJ (Custom PSD 10-40 mesh)	A504064	No				2026-09-02	2026-09-26	TMS	MS	N/A	TMS	TMS	Reject			N/A	\N	\N	\N		Bentuk granul kasar dan PSD TMS	2026-10-05 04:21:02.98263	2026-11-13 02:22:30.577194			\N	\N
11	RM_07_2026_011	0	\N	Done	2026-04-20	2026-04-21	2AC006000J	CITRIC ACID ANHYDROUS	TTCA Co., LTD	A504064, A508004, A511002	No				2026-04-22	2026-05-06	MS	MS	MS	MS	MS	Release				\N	\N	\N	https://drive.google.com/drive/folders/1Q4rQhrAQn45zdrPT-wDryObJ1k0SVZ5b?usp=sharing	Sampel tidak cukup untuk stabtest dan RM tdk support Jumbo Bag	2026-07-01 08:39:27.434389	2026-11-04 03:45:47.215032			\N	\N
9	RM_07_2026_009	0	\N	On Progress	2026-04-28	2026-05-04	2AS007000	SODIUM CHLORIDE	Unichem Candi	18D25L1, 19D25L2, 20D25L3	No				2026-05-04	2026-06-04	MS	MS	MS	N/A	MS	Release				\N	\N	\N	https://kalbeconsumerhealth.sharepoint.com/:f:/s/TSCikarang/IgDBTAKpVZgMRJOax3Mjom_qAXNaUsfmo6BhVA2GdQR5H-M?e=GsXjKz	OP produksi perdana pada PEMA3	2026-07-01 08:24:04.565651	2026-11-04 01:59:55.213359			\N	\N
12	RM_07_2026_012	0	\N	On Progress	2026-04-22	0026-04-22	2AC006000J	CITRIC ACID ANHYDROUS	TTCA-GCM	A601010	No				2026-04-22	2026-05-06	MS	MS	MS	OP	MS	Release				\N	\N	\N	https://kalbeconsumerhealth.sharepoint.com/:f:/s/TSCikarang/IgCd_1dhT7IeQ5dT4Gg9z7EtAYAH5P5FvaNnpqcuMTCVAVM?e=rVLedf	OP pilot scale pada perwakilan produk PEBJ4	2026-07-02 03:43:22.330724	2026-11-04 02:10:36.471703			\N	\N
5	RM_07_2026_005	0	\N	On Progress	2025-09-25	2025-10-02	3AM004000	MIXED FRUIT FLAVOUR Q-127339	IFF - Indonesia	0018538022, 0018538024	No				2025-10-02	2025-10-17	OP	OP	OP	TMS	OP	On Progress				\N	\N	\N		Menunggu perbaikan sampel dr flv house\n	2026-07-01 07:16:13.187753	2026-11-04 03:39:05.512122			\N	\N
23	RM_10_2026_007	0	\N	On Progress	2026-09-15	2026-09-18	3AM016000KM	MIXED FRUIT FLV L-465907	PT. Takasago Int. Indonesia	Q2601660, Q2601661	No				2026-10-15	2026-11-11	TMS	MS	MS	MS	MS	Reject				\N	\N	\N		kedua batch TMS pada spec gravity, karena hasilnya melebihi spek B7	2026-10-05 04:39:48.996398	2026-11-30 04:12:45.050665			\N	\N
15	RM_07_2026_015	0	\N	Done	2025-10-27	2025-10-30	2AS012000	SUCROSE (GULA PASIR)	PT ANDALAN FURNINDO	190925	No				2025-10-30	2025-12-02	MS	MS	N/A	MS	MS	Release			N/A	\N	\N	\N			2026-07-06 09:18:36.624268	2026-11-04 03:53:33.367508			\N	\N
17	RM_10_2026_001	0	\N	On Progress	2026-08-26	2026-08-31	2AS006000J	SODIUM BICARBONATE	Qingdao Soda Ash (Custom PSD)	HWDXD732, HWDXD735, HWDXD738	No				2026-10-02	2026-10-16	MS	MS	N/A	MS	MS	Release				\N	\N	\N			2026-10-05 03:31:36.483474	2026-10-05 04:41:10.953491			\N	\N
18	RM_10_2026_002	0	\N	On Progress	2026-08-24	2026-09-04	2AS006000J	SODIUM BICARBONATE	Inner Mongolia Berun Yingen Chemical	20260802, 20260814, 20260824	No				2026-10-07	2026-10-16	MS	MS	N/A	MS	MS	Release				\N	\N	\N			2026-10-05 03:38:04.661213	2026-10-05 04:41:24.475567			\N	\N
4	RM_07_2026_004	0	\N	On Progress	2025-12-15	2026-06-11	3AG010000SA	GRAPE EF 100 FLAVOUR S-167184	Givaudan Indonesia, PT.	I1A0012340	No				2026-06-11	2026-06-19	MS	MS	MS	MS	OP	Release	PEGM1 - Cikarang		Release	\N	\N	\N	https://drive.google.com/drive/folders/1claKMBniQrwIhFKfh3YjV77fdJ6QpijF?usp=sharing		2026-07-01 04:22:51.649699	2026-11-04 01:37:26.281719			\N	\N
19	RM_10_2026_003	0	\N	On Progress	2026-08-31	2026-09-04	2AS006000J	SODIUM BICARBONATE	Shandong Haiti Biokimia Co., LTD	20260813	No				2026-09-07	2026-09-16	MS	MS	N/A	MS	MS	Release				\N	\N	\N			2026-10-05 03:42:46.225592	2026-11-04 01:21:18.766215			\N	\N
16	RM_07_2026_016	0	\N	Done	2026-01-08	2026-01-12	2AS012000	Sucrose (Gula Pasir)	Angels Products	251102	No				2026-01-12	2026-01-20	MS	MS	MS	MS	MS	Release	LEXUA	JB102	Release	2026-02-05	2026-03-09	2026-04-10	https://kalbeconsumerhealth.sharepoint.com/:f:/s/TSCikarang/IgA8ryq5WHMnQasd9c04ExqDAfWWmSFe7XpCAEvSiBH4c8k?e=Cez6uX	Hasil lab scale dan pilot scale MS	2026-07-06 09:49:00.582453	2026-11-04 01:32:42.881632			\N	\N
14	RM_07_2026_014	0	\N	Done	2025-10-02	2025-10-02	2AS012000	SUCROSE (GULA PASIR)	PT SENTRA USAHATAMA JAYA	26-Mar-2025	No				2025-10-02	2025-10-07	MS	MS	MS	MS	MS	Release			N/A	\N	\N	\N			2026-07-06 09:00:52.51727	2026-11-04 04:31:36.791751			\N	\N
6	RM_07_2026_006	0	\N	On Progress	2026-04-28	2026-05-04	1AP008000KM	PANAX GINSENG RADIX DRY EXTRACT (6:1)	Hunan Huacheng Biotech, Inc	GSE251118,GSE260325, GSE260107	No				2026-05-04	2026-05-28	MS	MS	MS	MS	MS	Release				\N	\N	\N			2026-07-01 07:35:29.352208	2026-11-04 01:41:12.473321			\N	\N
21	RM_10_2026_005	0	\N	Drop	2026-08-24	2026-09-02	1AC013000KM	COFFEE ARABICA SEMEN DRY EXTRACT	 Jilin Province Hongjiu Biotech Co.,Ltd.	260401, 260402, 260403	No				2026-09-02	2026-09-24	MS	TMS	MS	N/A	MS	Reject			N/A	\N	\N	\N		Kadar Caffeine TMS, under specification B7	2026-10-05 04:29:28.956012	2026-11-04 03:50:33.24626			\N	\N
2	RM_07_2026_002	0	\N	Done	2026-04-07	2026-04-07	2AS006000J	SODIUM BICARBONATE	Qingdao Soda Ash Ind Dev	HWDDD632, HWDDD832, HWDDD932	No				2026-04-10	2026-04-13	MS	MS	MS	MS	MS	Release	PEBJ3 - Cikarang	HWPTD322	Release	2026-05-07	2026-05-05	2026-05-27	https://drive.google.com/drive/folders/1rDPhC50rILThJBAVbSwxOSIaOIKYPSbr?usp=sharing	Done registrasi Extra Joss Mangga (PEMA3) dan Anggur (PEGA3)	2026-07-01 03:20:20.575803	2026-11-04 03:42:34.35332			\N	\N
22	RM_10_2026_006	0	\N	On Progress	2026-09-15	2026-09-18	3AP004000KM	PINEAPPLE FLAVOUR 76136-33	PT. Takasago Int. Indonesia	Q2601713, Q2601714	No				2026-10-15	2026-11-11	MS	MS	MS	MS	MS	Release				\N	\N	\N		Spec vendor lebih luas dari pada spec B7	2026-10-05 04:37:55.570946	2026-11-30 04:22:42.966858			\N	\N
24	RM_11_2026_001	0	\N	On Progress	2026-11-02	2026-11-03	2AS006000J	SODIUM BICARBONATE	Jiangxi Jianghao Salt Chemical Co., Ltd	SB-20261021-E-01, SB-20261024-E-01, SB-20261028-E-01					2026-11-12	2026-11-26	MS	TMS	N/A	N/A	MS	Reject				\N	\N	\N		Chlorida TMS, larutan sampel lebih keruh dari pada pembanding	2026-11-30 04:27:56.511701	2026-11-30 04:27:56.511701		\N	\N	\N
3	RM_07_2026_003	0	\N	On Progress	2025-12-24	2026-01-08	3AE002000	EVERFRESH	Takasago Internasional Indonesia	W0251010751, W0251010752, W0251010753	No				2026-01-08	2026-01-19	MS	MS	MS	MS	MS	Release	PEBJ3 - Cikarang	JF1	Release	2026-06-04	2026-06-04	2026-06-05	https://drive.google.com/drive/folders/14DrsqyIfryWd6gDKj6ZaQKNGmnXK72wX?usp=drive_link	Pilot scale PEBJ3 memenuhi syarat, dilakukan registrasi active di bulan juni 2026	2026-07-01 03:55:10.508619	2026-11-30 04:28:49.154439			\N	\N
25	RM_11_2026_002	0	\N	On Progress	2026-11-09	2026-11-10	3AE002000	EVERFRESH	PT. Takasago Int. Indonesia	WO251011108, WO251011551, WO251011552					2026-11-12	2026-11-23	MS	MS	MS	TMS	MS	Reject				\N	\N	\N		Rasa berbeda dengan std	2026-11-30 04:37:21.49294	2026-11-30 04:37:21.49294		\N	\N	\N
\.


--
-- Data for Name: master_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.master_items (id, kode_item, nama_material, manufacture, created_at, updated_at) FROM stdin;
1	1AA002000	ALOE VERA FOLIUM DRY EXTRACT	Sari Alam Sukabumi, PT	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
2	1AA007000	ACTINIDIA GLAUCOPHYLLA FRUCTUS DE	Shaanxi Jiahe Phytochem Co Ltd	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
3	1AC001000	CAFFEINE ANHYDROUS	CSPC Innovation Pharm	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
4	1AC001000	CAFFEINE ANHYDROUS	AARTI PHARMALABS LIMITED	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
5	1AC001000SA	CAFFEINE ANHYDROUS	CSPC Innovation Pharm	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
6	1AC002000	CALCIUM CARBONATE (LIGHT)	Konoshima Chemical Co., Ltd.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
7	1AC005000	CURCUMA DOMESTICA RHIZOMA DRY EXTRACT	Phytochemindo Reksa, PT	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
8	1AC010000	CALCIUM CARBONATE GRANULAR	Sudeep Pharma Pvt. Ltd.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
9	1AC012000	CITRUS AURANTIFOLIA FRUCTUS DRY EXTRACT	Phytochemindo Reksa, PT	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
10	1AC012000	CITRUS AURANTIFOLIA FRUCTUS DRY EXTRACT	Natrindo Surya Prima, PT	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
11	1AC013000KM	COFFEE ARABICA SEMEN DRY EXTRACT	ZHEJIANG SKYHERB BIOTECHNOLOGY	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
12	1AE003000	ECHINACEAE PURPUREA HERBA EXTRACT	Dalian Hongjiu Biotech Co.,Ltd	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
13	1AE003000	ECHINACEAE PURPUREA HERBA EXTRACT	Nutrafur, S.A	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
14	1AF003000	FISH COLLAGEN PEPTIDES	Vinh Hoan Collagen	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
15	1AF0030000	FISH COLLAGEN PEPTIDES	\N	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
16	1AG004000	GLUCOSAMINE HYDROCHLORIDE	Wellable Group Marine Bio&Chem	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
17	1AI001000	IMPERATA CYLINDRICA RHIZOMA DRY EXTRACT	Natrindo Surya Prima, PT	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
18	1AM009000	MIXED BERRIES JUICE POWDER	Wen Lan (Legend Nutraceutical)	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
19	1AO002000	OCIMUM BASILICUM B	Natrindo Surya Prima, PT	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
20	1AO003000	OLEA EUROPAEA FRUIT DRY EXTRACT	Nutrafur, S.A	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
21	1AO0030000	OLEA EUROPAEA FRUIT DRY EXTRACT	\N	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
22	1AP008000KM	PANAX GINSENG RADIX DRY EXTRACT (6:1)	XI'AN DAY NATURAL INC.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
23	1AP009000	PANAX GINSENG RADIX DRY EXTRACT (10:1)	Jilin Province Hongjiu Biotech	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
24	1AP009000	PANAX GINSENG RADIX DRY EXTRACT (10:1)	Hunan Huacheng Biotech, Inc	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
25	1AP009000SA	PANAX GINSENG RADIX DRY EXTRACT (10:1)	Jilin Province Hongjiu Biotech	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
26	1AP009000SA	PANAX GINSENG RADIX DRY EXTRACT (10:1)	Hunan Huacheng Biotech, Inc	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
27	1AP013000	PAULLINIA CUPANA SEMEN DE (CAFF 22-26%)	Centroflora (G Nutra Ind)	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
28	1AR001000	ROYAL JELLY POWDER	Dalian Tianshan Industrial	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
29	1AR001000	ROYAL JELLY POWDER	Huisong Pharmaceuticals	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
30	1AR001000SA	ROYAL JELLY POWDER	Dalian Tianshan Industrial	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
31	1AR001000SA	ROYAL JELLY POWDER	Huisong Pharmaceuticals	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
32	1AT001000SA	TAURINE	Hubei Grand Life Science &Tech	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
33	1AT001000SA	TAURINE	Qianjiang Yongan Pharm	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
34	1AT005000	TAMARINDUS INDICA FRUCTUS DRY EXTRACT	Phytochemindo Reksa, PT	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
35	1AV005000	VITAMIN B2 (RIBOFLAVIN) SODIUM PHOSPHATE	Hubei Guangji Pharm. Co., Ltd.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
36	1AV006000	VITAMIN B3 (NICOTINAMIDE)	Lasons India Pvt., Ltd.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
37	1AV006000	VITAMIN B3 (NICOTINAMIDE)	Western Drugs Ltd.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
38	1AV006000SA	VITAMIN B3 (NICOTINAMIDE)	Lasons India Pvt., Ltd.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
39	1AV006000SA	VITAMIN B3 (NICOTINAMIDE)	Western Drugs Ltd.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
40	1AV008000	VITAMIN B5 (CALCIUM PANTOTHENATE)	BASF SE - Germany	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
41	1AV008000	VITAMIN B5 (CALCIUM PANTOTHENATE)	Hangzhou Xinfu Science & Tech.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
42	1AV010000	VITAMIN B6 HCL (PYRIDOXINE HCL)	Jiangxi Tianxin Pharmaceutical	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
43	1AV010000	VITAMIN B6 HCL (PYRIDOXINE HCL)	Huazhong Pharmaceutical Co Ltd	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
44	1AV010000SA	VITAMIN B6 HCL (PYRIDOXINE HCL)	Jiangxi Tianxin Pharmaceutical	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
45	1AV010000SA	VITAMIN B6 HCL (PYRIDOXINE HCL)	Huazhong Pharmaceutical Co Ltd	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
46	1AV012000	VITAMIN B8 (INOSITOL)	Hebei Yuwei Biotechnology	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
47	1AV012000	VITAMIN B8 (INOSITOL)	Zhucheng Haotian Pharm	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
48	1AV013000	VITAMIN B9 (FOLIC ACID)	Hebei Jiheng Pharmaceutical	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
49	1AV015000	VITAMIN B12 (CYANOCOBALAMIN) 0.1% WS	BASF A/S Denmark	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
50	1AV015000	VITAMIN B12 (CYANOCOBALAMIN) 0.1% WS	SUPREEM PHARMACEUTICAL MYSORE	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
51	1AV015000SA	VITAMIN B12 (CYANOCOBALAMIN) 0.1% WS	BASF A/S Denmark	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
52	1AV016000	VITAMIN C (ASCORBIC ACID)	Shandong Luwei Pharmaceutical	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
53	1AV016000	VITAMIN C (ASCORBIC ACID)	CSPC Weisheng (Shijiazhuang )	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
54	1AV016000	VITAMIN C (ASCORBIC ACID)	DSM Jiangshan (Jiangsu)	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
55	1AV018000	VITAMIN E (TOCOPHEROL) 50% POWDER	DSM Nutritional Products Ltd.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
56	1AV020000	VITEX AGNUS CASTUS FRUC DE AGNUSIDE 0.5%	Biosearch Life Exxentia	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
57	1AV022000	VITAMIN D3 (CHOLECALCIFEROL) 100 GFP	BASF A/S Denmark	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
58	1AZ001000	ZINC GLUCONATE	Purac Biochem Bv.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
59	1AZ006000	ZINGIBER OFF.VAR RUBRUM RHIZOME PE 701	Indesso Aroma, PT	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
60	1RM001000	BAHAN BAKU	BASF Hongkong Ltd	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
61	1RM001000	BAHAN BAKU	DFE Pharma GmbH & Co. KG	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
62	1RM002000	RM Musnah Toll	\N	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
63	2AA001000	ACESULFAME-K	Anhui Jinhe Industrial	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
64	2AA001000	ACESULFAME-K	Hebei Huayang Bio. Tech.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
65	2AA001000SA	ACESULFAME-K	Anhui Jinhe Industrial	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
66	2AA001000SA	ACESULFAME-K	Hebei Huayang Bio. Tech.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
67	2AA002000	ASPARTAME	Nantong Changhai Food Additive	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
68	2AA002000	ASPARTAME	Ajinomoto Co., Inc.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
69	2AA002000SA	ASPARTAME	Nantong Changhai Food Additive	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
70	2AA002000SA	ASPARTAME	Ajinomoto Co., Inc.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
71	2AA003000	ALKOHOL	Molindo Raya Industrial, PT	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
72	2AA003000	ALKOHOL	Karsavicta Satya, PT.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
73	2AB002000	BRILLIANT BLUE FCF (FD&C BLUE NO.1)	Sensient Colors LLC	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
74	2AB002000	BRILLIANT BLUE FCF (FD&C BLUE NO.1)	Univar Ltd.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
75	2AC001000	CARMOISINE (E122)	Sensient Colors S.A.DE.C.V	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
76	2AC001000	CARMOISINE (E122)	Univar Ltd.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
77	2AC001000	CARMOISINE (E122)	Ajanta Chemical Industries	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
78	2AC001000SA	CARMOISINE (E122)	Sensient Colors S.A.DE.C.V	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
79	2AC001000SA	CARMOISINE (E122)	Univar Ltd.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
80	2AC001000SA	CARMOISINE (E122)	Ajanta Chemical Industries	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
81	2AC002000	CARAMEL COLOUR (E150)	Sethness Product Co.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
82	2AC006000	CITRIC ACID ANHYDROUS	RZBC (Juxian) Co., Ltd.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
83	2AC006000	CITRIC ACID ANHYDROUS	Shandong Ensign Industry	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
84	2AC006000J	CITRIC ACID ANHYDROUS	RZBC (Juxian) Co., Ltd.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
85	2AC006000J	CITRIC ACID ANHYDROUS	Shandong Ensign Industry	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
86	2AC006000SA	CITRIC ACID ANHYDROUS	Shandong Ensign Industry	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
87	2AC006000SA	CITRIC ACID ANHYDROUS	RZBC (Juxian) Co., Ltd.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
88	2AG002000	GRAPE SHADE R SD (FD&C Red#40 & Blue#1)	Sensient Colors LLC	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
89	2AG002000SA	GRAPE SHADE R SD (FD&C Red#40 & Blue#1)	Sensient Colors LLC	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
90	2AM004000	MALIC ACID	Yongsan Chemicals Inc.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
91	2AM004000	MALIC ACID	Fuso Chemical Co., Ltd.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
92	2AM004000SA	MALIC ACID	Yongsan Chemicals Inc.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
93	2AM004000SA	MALIC ACID	Fuso Chemical Co., Ltd.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
94	2AN002000	NON DAIRY CREAMER LK 32 CA	Lautan Natural Krimerindo, PT	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
95	2AP001000SA	PATENT BLUE V (E131)	Sensient Colors UK Ltd.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
96	2AP001000SA	PATENT BLUE V (E131)	Univar Ltd.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
97	2AP002000	PONCEAU 4R (E124)	Sensient Colors S.A.DE.C.V	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
98	2AP002000	PONCEAU 4R (E124)	Univar Ltd.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
99	2AP011000	POVIDONE K-30	Ashland (ISP Chemical LLC)	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
100	2AS001000	SUNSET YELLOW FCF (E110)	Sensient Colors S.A.DE.C.V	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
101	2AS001000	SUNSET YELLOW FCF (E110)	Univar Ltd.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
102	2AS001000	SUNSET YELLOW FCF (E110)	Ajanta Chemical Industries	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
103	2AS001000SA	SUNSET YELLOW FCF (E110)	Univar Ltd.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
104	2AS001000SA	SUNSET YELLOW FCF (E110)	Sensient Colors S.A.DE.C.V	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
105	2AS001000SA	SUNSET YELLOW FCF (E110)	Ajanta Chemical Industries	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
106	2AS004000	SUCRALOSE	Anhui Jinhe Industrial	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
107	2AS004000	SUCRALOSE	Nantong Changhai Food Additive	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
108	2AS004000	SUCRALOSE	JK Sucralose Inc.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
109	2AS005000	SODIUM BENZOATE	Emerald Kalama Chemical, B.V.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
110	2AS005000	SODIUM BENZOATE	Wuhan Youji Industries	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
111	2AS006000	SODIUM BICARBONATE	Qingdao Soda Ash Ind Dev	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
112	2AS006000	SODIUM BICARBONATE	Guangzhou Nanxian Chemical	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
113	2AS006000J	SODIUM BICARBONATE	Guangzhou Nanxian Chemical	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
114	2AS006000J	SODIUM BICARBONATE	Church & Dwight Co., Inc.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
115	2AS006000SA	SODIUM BICARBONATE	Guangzhou Nanxian Chemical	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
116	2AS007000	SODIUM CHLORIDE	Dominion Salt Limited	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
117	2AS007000	SODIUM CHLORIDE	Karya Daya Syafarmasi, PT	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
118	2AS007000SA	SODIUM CHLORIDE	Dominion Salt Limited	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
119	2AS007000SA	SODIUM CHLORIDE	Karya Daya Syafarmasi, PT	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
120	2AS008000	SODIUM CITRATE	RZBC (Juxian) Co., Ltd.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
121	2AS008000	SODIUM CITRATE	Shandong Ensign Industry	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
122	2AS010000	SODIUM CYCLAMATE	Wihadil, PT	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
123	2AS010000	SODIUM CYCLAMATE	Golden Time Chemical (Jiangsu)	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
124	2AS012000	SUCROSE (GULA PASIR)	Sugar Labinta, PT	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
125	2AS012000	SUCROSE (GULA PASIR)	Jawamanis Rafinasi, PT	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
126	2AS012000	SUCROSE (GULA PASIR)	Permata Dunia Sukses Utama, PT	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
127	2AS012000	SUCROSE (GULA PASIR)	PT. Angels Products	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
128	2AS012000KM	SUCROSE (GULA PASIR)	Jawamanis Rafinasi, PT	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
129	2AS012000KM	SUCROSE (GULA PASIR)	Permata Dunia Sukses Utama, PT	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
130	2AS012000KM	SUCROSE (GULA PASIR)	PT. Angels Products	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
131	2AS018000	SKIM MILK POWDER	Saputo Dairy Australia Pty Ltd	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
132	2AS018000	SKIM MILK POWDER	California Dairies Inc-Visalia	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
133	2AS019000	SODIUM SACCHARIN ANHYDROUS	Kaifeng Xinhua Fine Chemical	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
134	2AT001000	TARTRAZINE (E102)	Sensient Colors S.A.DE.C.V	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
135	2AT001000	TARTRAZINE (E102)	Univar Ltd.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
136	2AX001000	XANTHAN GUM	Deosen Biochemical (Ordos) Ltd	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
137	2AX001000SA	XANTHAN GUM	Deosen Biochemical (Ordos) Ltd	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
138	3AB001000	BEVERAGE CLOUD 862574P	Firmenich - Indonesia	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
139	3AB001000SA	BEVERAGE CLOUD 862574P	Firmenich - Indonesia	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
140	3AB002000	BLACKCURRANT MICRON S1303309	Takasago International(S) Pte.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
141	3AB002000	BLACKCURRANT MICRON S1303309	PT. Takasago Int. Indonesia	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
142	3AB002000SA	BLACKCURRANT MICRON S1303309	Takasago International(S) Pte.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
143	3AB002000SA	BLACKCURRANT MICRON S1303309	PT. Takasago Int. Indonesia	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
144	3AB004000	BLACKCURRANT GRAPE EF100 FLV S-376765	Givaudan Indonesia, PT.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
145	3AB005000	BLACKCURRANT DURAROME 860349 TDB0594	Firmenich - Indonesia	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
146	3AC007000	COLA MICRON S1303312	Takasago International(S) Pte.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
147	3AC007000SA	COLA MICRON S1303312	Takasago International(S) Pte.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
148	3AC008000	CREAMY MOUTHFEEL SC220349	IFF-PT.Essence Indonesia (Kwg)	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
149	3AC009000	COLA FLAVOUR S-376116	Givaudan Indonesia, PT.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
150	3AE002000	EVERFRESH	Givaudan - Indonesia	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
151	3AG009000	GRAPE FLAVOR SC302289	IFF-PT.Essence Indonesia (Kwg)	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
152	3AG009000SA	GRAPE FLAVOR SC302289	IFF-PT.Essence Indonesia (Kwg)	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
153	3AG010000	GRAPE EF 100 FLAVOUR S-167184	Givaudan - Switzerland	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
154	3AG010000SA	GRAPE EF 100 FLAVOUR S-167184	Givaudan - Switzerland	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
155	3AG011000	GINGER FRESHLY GROUND SC764895	IFF-PT.Essence Indonesia (Kwg)	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
156	3AG012000	GINGER SC764916	IFF-PT.Essence Indonesia (Kwg)	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
157	3AG013000	GRAPE FLAVOR 050014 1107TP0954	Firmenich Ind. (Indesso Aroma)	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
158	3AK001000	KEDONDONG SC777429	IFF-PT.Essence Indonesia (Kwg)	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
159	3AL004000	LEMON LIME DURAROME FLAVOR 860467 TD0990	Firmenich - Indonesia	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
160	3AL008000	LIME DURAROME 860234 TD0991	Firmenich - Indonesia	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
161	3AL010000	LYCHEE MICRON S1712459	Takasago International(S) Pte.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
162	3AM003000	MIXED FRUIT DURAROME 858400 TDI 0594	Firmenich - USA	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
163	3AM003000	MIXED FRUIT DURAROME 858400 TDI 0594	Firmenich - Indonesia	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
164	3AM004000	MIXED FRUIT FLAVOUR Q-127339	Givaudan - Indonesia	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
165	3AM009000	MANGO DURAROME 858 252 TD0994	Firmenich - Indonesia	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
166	3AM009000SA	MANGO DURAROME 858 252 TD0994	Firmenich - Indonesia	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
167	3AM010000	MANGO SN 932213	IFF-PT.Essence Indonesia (Kwg)	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
168	3AM010000	MANGO SN 932213	IFF - Indonesia	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
169	3AM010000SA	MANGO SN 932213	IFF-PT.Essence Indonesia (Kwg)	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
170	3AM010000SA	MANGO SN 932213	IFF - Indonesia	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
171	3AM012000	MILK EF 100 S-275223	Givaudan Indonesia, PT.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
172	3AM014000	MANGO DURAROME 861108 TD1022	Firmenich - Indonesia	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
173	3AM015000	MANGO DURAROME 861305 TD1094	Firmenich - Indonesia	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
174	3AM016000KM	MIXED FRUIT FLV L-465907	Givaudan Indonesia, PT.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
175	3AO009000	ORANGE DURAROME FLAVOR 861341 TD 0594	Firmenich - Indonesia	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
176	3AP004000KM	PINEAPPLE FLAVOUR 76136-33	Givaudan Indonesia, PT.	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
177	3AR002000	RASPBERRY DURAROME 861541TD0594	Firmenich - Indonesia	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
178	3AT002000	TAMARIND DURAROME FLAVOR 861448 TD0594	Firmenich - USA	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
179	3AV001000	VANILLA SC298065	IFF-PT.Essence Indonesia (Kwg)	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
180	3AY001000	YOGHURT SC1009872	IFF-PT.Essence Indonesia (Kwg)	2026-06-30 08:03:09.54155	2026-06-30 08:03:09.54155
181	2AS006000J	SODIUM BICARBONATE	Novabay Pte Ltd	2026-07-01 02:42:28.440702	2026-07-01 02:42:28.440702
182	2AS006000J	SODIUM BICARBONATE	Qingdao Soda Ash Ind Dev	2026-07-01 02:48:01.403704	2026-07-01 02:48:01.403704
183	3AE002000	EVERFRESH	Takasago Indonesia	2026-07-01 03:36:57.928211	2026-07-01 03:36:57.928211
184	3AE002000	EVERFRESH	Takasago International Indonesia	2026-07-01 03:38:35.770824	2026-07-01 03:38:35.770824
185	3AE002000	EVERFRESH	Takasago Internasional Indonesia	2026-07-01 03:40:08.042204	2026-07-01 03:40:08.042204
186	3AG010000	I1A0012340	Givaudan - Indonesia	2026-07-01 04:21:09.102364	2026-07-01 04:21:09.102364
187	3AG010000	GRAPE EF 100 FLAVOUR S-167184	Givaudan Indonesia, PT.	2026-07-01 04:21:56.606366	2026-07-01 04:21:56.606366
188	3AG010000SA	GRAPE EF 100 FLAVOUR S-167184	Givaudan Indonesia, PT.	2026-07-01 06:03:06.709258	2026-07-01 06:03:06.709258
189	3AM004000	MIXED FRUIT FLAVOUR Q-127339	IFF - Indonesia	2026-07-01 07:14:08.839121	2026-07-01 07:14:08.839121
190	3AM004000	MIXED FRUIT FLAVOUR Q-127339		2026-07-01 07:16:02.274205	2026-07-01 07:16:02.274205
191	1AP008000KM	PANAX GINSENG RADIX DRY EXTRACT (6:1)	Hunan Huacheng Biotech, Inc	2026-07-01 07:32:15.781156	2026-07-01 07:32:15.781156
192	2AS007000	SODIUM CHLORIDE	Unichem Candi	2026-07-01 08:16:03.837401	2026-07-01 08:16:03.837401
193	2AS007000	SODIUM CHLORIDE	Garam Dua Musim	2026-07-01 08:27:59.645	2026-07-01 08:27:59.645
194	2AC006000J	CITRIC ACID ANHYDROUS	TTCA Co., LTD	2026-07-01 08:36:29.835067	2026-07-01 08:36:29.835067
195	2AC006000J	CITRIC ACID ANHYDROUS	TTCA-GCM	2026-07-02 03:41:04.531694	2026-07-02 03:41:04.531694
196	2AS012000	SUCROSE (GULA PASIR)	PT Rejoso Manis Indonesia	2026-07-02 03:50:01.554375	2026-07-02 03:50:01.554375
197	2AS012000	SUCROSE (GULA PASIR)	PT ANDALAN FURNINDO	2026-07-06 09:11:13.108508	2026-07-06 09:11:13.108508
198	2AS012000	Sucrose (Gula Pasir)	Angels Products	2026-07-06 09:43:28.788831	2026-07-06 09:43:28.788831
199	2AS006000J	SODIUM BICARBONATE	Qingdao Soda Ash (Custom PSD)	2026-10-05 03:18:55.428819	2026-10-05 03:18:55.428819
200	2AS006000J	SODIUM BICARBONATE	Inner Mongolia Berun Yingen Chemical	2026-10-05 03:36:01.769873	2026-10-05 03:36:01.769873
201	2AS006000J	SODIUM BICARBONATE	Shandong Haiti Biokimia Co., LTD	2026-10-05 03:40:13.484277	2026-10-05 03:40:13.484277
202	2AC006000J	CITRIC ACID ANHYDROUS	TTCA Co., Ltd - TSJ (Custom PSD 10-40 mesh)	2026-10-05 04:16:43.562297	2026-10-05 04:16:43.562297
203	1AC013000KM	COFFEE ARABICA SEMEN DRY EXTRACT	 Jilin Province Hongjiu Biotech Co.,Ltd.	2026-10-05 04:26:35.487432	2026-10-05 04:26:35.487432
204	3AP004000KM	PINEAPPLE FLAVOUR 76136-33	PT. Takasago Int. Indonesia	2026-10-05 04:37:06.786457	2026-10-05 04:37:06.786457
205	3AM016000KM	MIXED FRUIT FLV L-465907	PT. Takasago Int. Indonesia	2026-10-05 04:39:24.91076	2026-10-05 04:39:24.91076
206	2AS006000J	SODIUM BICARBONATE	Jiangxi Jianghao Salt Chemical Co., Ltd	2026-11-30 04:24:40.025397	2026-11-30 04:24:40.025397
207	3AE002000	EVERFRESH	PT. Takasago Int. Indonesia	2026-11-30 04:35:16.084803	2026-11-30 04:35:16.084803
\.


--
-- Data for Name: master_items_pm; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.master_items_pm (id, kode_item, nama_material, manufacture, created_at, updated_at) FROM stdin;
1	1FE001010	FOIL EXTRA JOSS ACTIVE B7 EXP/720x750	SUPERNOVA FLEXIBLE PACK, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
2	1FE002010	FOIL EXTRA JOSS MANGGA MAL/160x1000	INDOGRAVURE, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
3	1FE002010	FOIL EXTRA JOSS MANGGA MAL/160x1000	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
4	1FE002020	FOIL EXTRA JOSS MANGGA MAL/160x1000	INDOGRAVURE, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
5	1FE003010	FOIL EXTRA JOSS ANGGUR MAL/160x1000	INDOGRAVURE, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
6	1FE003020	FOIL EXTRA JOSS ANGGUR MAL/160x1000	INDOGRAVURE, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
7	1FE006020	FOIL EXTRA JOSS FRONT/624x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
8	1FE006030	FOIL EXTRA JOSS FRONT/624x750		2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
9	1FE007020	FOIL EXTRA JOSS BACK/624x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
10	1FE007030	FOIL EXTRA JOSS BACK/624x750		2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
11	1FE008010	FOIL EXTRA JOSS ACTIVE B7/720x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
12	1FE008010	FOIL EXTRA JOSS ACTIVE B7/720x750	AVESTA CONTINENTAL PACK, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
13	1FE008010	FOIL EXTRA JOSS ACTIVE B7/720x750	SUPERNOVA FLEXIBLE PACK, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
14	1FE008020	FOIL EXTRA JOSS ACTIVE B7/720x750	SUPERNOVA FLEXIBLE PACK, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
15	1FE008040	FOIL EXTRA JOSS ACTIVE B7/720x750		2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
16	1FE013000	FOIL EXTRA JOSS MANGO MYN/160x1000	INDOGRAVURE, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
17	1FE016000	FOIL EXTRA JOSS MANGGA MAL/720x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
18	1FE016000	FOIL EXTRA JOSS MANGGA MAL/720x750	INDOGRAVURE, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
19	1FE018000	FOIL EXTRA JOSS GRAPE PH/160x1000	INDOGRAVURE, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
20	1FE018000	FOIL EXTRA JOSS GRAPE PH/160x1000	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
21	1FE018010	FOIL EXTRA JOSS GRAPE PH/160x1000	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
22	1FE019000	FOIL EXTRA JOSS ACTIVE B7 EXP/720x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
23	1FE020000	FOIL EXTRA JOSS GO RASA ANGGUR/720x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
24	1FE021000	FOIL EXTRA JOSS GO RASA MANGGA/720x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
25	1FE022000	FOIL EXTRA JOSS ANGGUR MAL /720x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
26	1FE022000	FOIL EXTRA JOSS ANGGUR MAL /720x750	INDOGRAVURE, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
27	1FE023010	FOIL EXTRA JOSS ACTIVE KOR/720x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
28	1FE024000	FOIL EXTRA JOSS ACTIVE TAW/720x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
29	1FE025000	FOIL EXTRA JOSS MANGO PH/160x1000	INDOGRAVURE, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
30	1FE026000	FOIL EXTRA JOSS GO RASA MANGGA/160x1000	INDOGRAVURE, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
31	1FE027000	FOIL EXTRA JOSS ANGGUR MAL/720x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
32	1FE028000	FOIL EXTRA JOSS MANGGA MAL/720x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
33	1FE029000	FOIL EXTRA JOSS ACTIVE B7 EXP/720x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
34	1FE029010	FOIL EXTRA JOSS ACTIVE B7 EXP/720x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
35	1FE030000	FOIL EXTRA JOSS MANGGA MAL/720x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
36	1FE030000	FOIL EXTRA JOSS MANGGA MAL/720x750	INDOGRAVURE, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
37	1FE030010	FOIL EXTRA JOSS MANGGA MAL/720x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
38	1FE031000	FOIL EXTRA JOSS ANGGUR MAL /720x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
39	1FE031010	FOIL EXTRA JOSS ANGGUR MAL /720x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
40	1FE033000	FOIL EXTRA JOSS ANGGUR MAL/160x1000	INDOGRAVURE, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
41	1FE033000	FOIL EXTRA JOSS ANGGUR MAL/160x1000	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
42	1FE033010	FOIL EXTRA JOSS ANGGUR MAL/160x1000	INDOGRAVURE, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
43	1FE033010	FOIL EXTRA JOSS ANGGUR MAL/160x1000	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
44	1FE034000	FOIL EXTRA JOSS MANGGA MAL/160x1000	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
45	1FE034010	FOIL EXTRA JOSS MANGGA MAL/160x1000	INDOGRAVURE, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
46	1FE034010	FOIL EXTRA JOSS MANGGA MAL/160x1000	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
47	1FE036000	FOIL EXTRA JOSS ACTIVE B7/720x750	SUPERNOVA FLEXIBLE PACK, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
48	1FE036000	FOIL EXTRA JOSS ACTIVE B7/720x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
49	1FE036010	FOIL EXTRA JOSS ACTIVE B7/720x750	SUPERNOVA FLEXIBLE PACK, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
50	1FE036010	FOIL EXTRA JOSS ACTIVE B7/720x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
51	1FE037000	FOIL EXTRA JOSS FRONT/624x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
52	1FE037010	FOIL EXTRA JOSS FRONT/624x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
53	1FE038000	FOIL EXTRA JOSS BACK/624x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
54	1FE038010	FOIL EXTRA JOSS BACK/624x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
55	1FE039000	FOIL EXTRA JOSS ORANGE MAL/720x750	SUPERNOVA FLEXIBLE PACK, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
56	1FE043000	FOIL EXTRA JOSS GO RASA ANGGUR/720x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
57	1FE046030	FOIL EXTRA JOSS ACTIVE MAL/720x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
58	1FE046030	FOIL EXTRA JOSS ACTIVE MAL/720x750	INDOGRAVURE, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
59	1FE046040	FOIL EXTRA JOSS ACTIVE MAL/720x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
60	1FE046040	FOIL EXTRA JOSS ACTIVE MAL/720x750	INDOGRAVURE, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
61	1FE046050	FOIL EXTRA JOSS ACTIVE MAL/720x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
62	1FE049000	FOIL EXTRA JOSS GO RASA MANGGA/720x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
63	1FE057070	FOIL EXTRA JOSS ACTIVE B7 MYN/720x750	INDOGRAVURE, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
64	1FE065030	FOIL EXTRA JOSS GRAPE EXP/160x1000	INDOGRAVURE, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
65	1FF002000	FOIL FEMMY SKIN/792x1000	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
66	1FF003000	FOIL FEMMY ACTIVE/792x1000	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
67	1FF005000	FOIL FEMMY MENSANA/792x1000	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
68	1FF006000	FOIL FEMMY ESTROCAL/792x1000	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
69	1FF008000	FOIL FEMMY ESTROCAL/792x1000		2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
70	1FJ001020	FOIL BEJO SUJAMER/888x1000	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
71	1FS001000	FOIL B7 SLA-SI JERUK NIPIS/720x750	SUPERNOVA FLEXIBLE PACK, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
72	1FS001000	FOIL B7 SLA-SI JERUK NIPIS/720x750	AVESTA CONTINENTAL PACK, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
73	1FS001000	FOIL B7 SLA-SI JERUK NIPIS/720x750	PANVERTA CAKRAKENCANA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
74	1FS001010	FOIL B7 SLA-SI JERUK NIPIS/720x750	SUPERNOVA FLEXIBLE PACK, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
75	1FS001020	FOIL B7 SLA-SI JERUK NIPIS/720x750	SUPERNOVA FLEXIBLE PACK, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
76	1FS001030	FOIL B7 SLA-SI JERUK NIPIS/720x750		2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
77	1PM001000	PM MUSNAH TOLL		2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
78	1WE005000	CAN EXTRA JOSS ULTIMATE/167.3x124.7		2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
79	1WE006000	LID EXTRA JOSS ULTIMATE		2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
80	1WE007000	CAN LID EXTRA JOSS ULTIMATE/167.3x124.7	UNITED CAN COMPANY, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
81	1WE008000	CAN LID EXTRA JOSS ULTIMATE/167.3x129	UNITED CAN COMPANY, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
82	1WE008010	CAN LID EXTRA JOSS ULTIMATE/167.3x129	UNITED CAN COMPANY, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
83	1WE009000	CAN LID EXTRA JOSS ULTIMATE MAL/167.3x129	UNITED CAN COMPANY, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
84	2DE001010	PACK EXTRA JOSS ACTIVE B7 EXP/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
85	2DE001010	PACK EXTRA JOSS ACTIVE B7 EXP/62x24x82	CITRA SASTRA GRAFIKA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
86	2DE002010	PACK EXTRA JOSS MANGGA MAL/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
87	2DE002010	PACK EXTRA JOSS MANGGA MAL/62x24x82	CITRA SASTRA GRAFIKA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
88	2DE003010	PACK EXTRA JOSS ANGGUR MAL/62x24x82	CITRA SASTRA GRAFIKA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
89	2DE003010	PACK EXTRA JOSS ANGGUR MAL/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
90	2DE003010	PACK EXTRA JOSS ANGGUR MAL/62x24x82	CAHAYA ABADI GRAFIKA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
91	2DE008010	PACK EXTRA JOSS ACTIVE (ISI 6)/62x24x82	CITRA SASTRA GRAFIKA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
92	2DE008010	PACK EXTRA JOSS ACTIVE (ISI 6)/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
93	2DE008020	PACK EXTRA JOSS ACTIVE (ISI 6)/62x24x82		2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
94	2DE008030	PACK EXTRA JOSS ACTIVE (ISI 6)/62x24x82		2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
95	2DE009010	PACK EXTRA JOSS ACTIVE (ISI 12)/82x42x62	CITRA SASTRA GRAFIKA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
96	2DE009010	PACK EXTRA JOSS ACTIVE (ISI 12)/82x42x62	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
97	2DE009010	PACK EXTRA JOSS ACTIVE (ISI 12)/82x42x62	CAHAYA ABADI GRAFIKA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
98	2DE009020	PACK EXTRA JOSS ACTIVE (ISI 12)/82x42x62		2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
99	2DE009030	PACK EXTRA JOSS ACTIVE (ISI 12)/82x42x62		2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
100	2DE018000	PACK EXTRA JOSS GRAPE PH/62x24x82	CITRA SASTRA GRAFIKA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
101	2DE018000	PACK EXTRA JOSS GRAPE PH/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
102	2DE018000	PACK EXTRA JOSS GRAPE PH/62x24x82	CAHAYA ABADI GRAFIKA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
103	2DE018010	PACK EXTRA JOSS GRAPE PH/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
104	2DE018020	PACK EXTRA JOSS GRAPE PH/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
105	2DE019000	PACK EXTRA JOSS MANGGA MAL/62x24x82	CITRA SASTRA GRAFIKA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
106	2DE020000	PACK EXTRA JOSS ACTIVE B7 EXP/62x24x82	CITRA SASTRA GRAFIKA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
107	2DE020000	PACK EXTRA JOSS ACTIVE B7 EXP/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
108	2DE021000	PACK EXTRA JOSS GO RASA ANGGUR/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
109	2DE021000	PACK EXTRA JOSS GO RASA ANGGUR/62x24x82	CAHAYA ABADI GRAFIKA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
110	2DE021000	PACK EXTRA JOSS GO RASA ANGGUR/62x24x82	CITRA SASTRA GRAFIKA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
111	2DE022000	PACK EXTRA JOSS GO RASA MANGGA/62x24x82	CAHAYA ABADI GRAFIKA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
112	2DE022000	PACK EXTRA JOSS GO RASA MANGGA/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
113	2DE023000	PACK EXTRA JOSS ANGGUR MAL/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
114	2DE023000	PACK EXTRA JOSS ANGGUR MAL/62x24x82	CITRA SASTRA GRAFIKA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
115	2DE024010	PACK EXTRA JOSS ACTIVE KOR /62x24x82	CITRA SASTRA GRAFIKA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
116	2DE024010	PACK EXTRA JOSS ACTIVE KOR /62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
117	2DE027000	PACK EXTRA JOSS ACTIVE TAW/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
118	2DE028000	PACK EXTRA JOSS MANGO PH/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
119	2DE031000	PACK EXTRA JOSS GO RASA MANGGA/62x24x82	CAHAYA ABADI GRAFIKA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
120	2DE031000	PACK EXTRA JOSS GO RASA MANGGA/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
121	2DE034000	PACK EXTRA JOSS ANGGUR MAL/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
122	2DE035000	PACK EXTRA JOSS MANGGA MAL/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
123	2DE036000	PACK EXTRA JOSS MANGGA MAL/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
124	2DE036010	PACK EXTRA JOSS MANGGA MAL/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
125	2DE037000	PACK EXTRA JOSS ANGGUR MAL/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
126	2DE037010	PACK EXTRA JOSS ANGGUR MAL/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
127	2DE038000	PACK EXTRA JOSS ACTIVE B7 EXP/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
128	2DE038010	PACK EXTRA JOSS ACTIVE B7 EXP/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
129	2DE041000	PACK EXTRA JOSS MANGGA MAL/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
130	2DE041010	PACK EXTRA JOSS MANGGA MAL/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
131	2DE042000	PACK EXTRA JOSS ANGGUR MAL/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
132	2DE042010	PACK EXTRA JOSS ANGGUR MAL/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
133	2DE044000	PACK EXTRA JOSS ACTIVE (ISI 6)/62x24x82	PENJALINDO NUSANTARA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
134	2DE044000	PACK EXTRA JOSS ACTIVE (ISI 6)/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
135	2DE044010	PACK EXTRA JOSS ACTIVE (ISI 6)/62x24x82	PENJALINDO NUSANTARA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
136	2DE044010	PACK EXTRA JOSS ACTIVE (ISI 6)/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
137	2DE045000	PACK EXTRA JOSS ACTIVE (ISI 12)/82x42x62	PENJALINDO NUSANTARA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
138	2DE045000	PACK EXTRA JOSS ACTIVE (ISI 12)/82x42x62	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
139	2DE045010	PACK EXTRA JOSS ACTIVE (ISI 12)/82x42x62	PENJALINDO NUSANTARA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
140	2DE045010	PACK EXTRA JOSS ACTIVE (ISI 12)/82x42x62	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
141	2DE045010	PACK EXTRA JOSS ACTIVE (ISI 12)/82x42x62	MEDIATAMA PERKASA, CV	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
142	2DE047050	PACK EXTRA JOSS ACTIVE B7 MAL/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
143	2DE047050	PACK EXTRA JOSS ACTIVE B7 MAL/62x24x82	CITRA SASTRA GRAFIKA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
144	2DE047060	PACK EXTRA JOSS ACTIVE B7 MAL/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
145	2DE047070	PACK EXTRA JOSS ACTIVE B7 MAL/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
146	2DE049000	PACK EXTRA JOSS ORANGE MAL/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
147	2DE052000	PACK EXTRA JOSS EXP NETHERLAND/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
148	2DE053000	PACK EXTRA JOSS MANGO ND/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
149	2DE054000	PACK EXTRA JOSS GRAPE ND/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
150	2DE056000	PACK EXTRA JOSS GO RASA ANGGUR/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
151	2DE058070	PACK EXTRA JOSS ACTIVE B7 MYN/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
152	2DE058070	PACK EXTRA JOSS ACTIVE B7 MYN/62x24x82	CITRA SASTRA GRAFIKA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
153	2DE058070	PACK EXTRA JOSS ACTIVE B7 MYN/62x24x82	CAHAYA ABADI GRAFIKA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
154	2DE067040	PACK EXTRA JOSS GRAPE EXP/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
155	2DE067040	PACK EXTRA JOSS GRAPE EXP/62x24x82	CITRA SASTRA GRAFIKA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
156	2DE068020	PACK EXTRA JOSS MANGO MYN/62x24x82	CITRA SASTRA GRAFIKA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
157	2DE068020	PACK EXTRA JOSS MANGO MYN/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
158	2DE070000	PACK EXTRA JOSS GO RASA MANGGA/62x24x82	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
159	2DE071000	PACK EXTRA JOSS ACTIVE (ISI 6)/62x24x82		2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
160	2DF004000	PACK FEMMY SKIN/60x55x125	PENJALINDO NUSANTARA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
161	2DF004000	PACK FEMMY SKIN/60x55x125	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
162	2DF005000	PACK FEMMY ACTIVE/55x30x125	PENJALINDO NUSANTARA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
163	2DF007000	PACK FEMMY MENSANA/55x30x125	PENJALINDO NUSANTARA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
164	2DF008000	PACK FEMMY ESTROCAL/60x55x125	PENJALINDO NUSANTARA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
165	2DF008000	PACK FEMMY ESTROCAL/60x55x125	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
166	2DJ001020	PACK BEJO SUJAMER/60x45x130	CAHAYA ABADI GRAFIKA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
167	2DJ001020	PACK BEJO SUJAMER/60x45x130	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
168	2DJ002010	PACK BEJO SUJAMER/90x70x130	CAHAYA ABADI GRAFIKA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
169	2DS002000	PACK B7 SLA-SI JERUK NIPIS/65x30x95	PENJALINDO NUSANTARA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
170	2DS002010	PACK B7 SLA-SI JERUK NIPIS/65x30x95	PENJALINDO NUSANTARA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
171	2DS002020	PACK B7 SLA-SI JERUK NIPIS/65x30x95	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
172	2DS002020	PACK B7 SLA-SI JERUK NIPIS/65x30x95	PENJALINDO NUSANTARA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
173	2DS002030	PACK B7 SLA-SI JERUK NIPIS/65x30x95	PENJALINDO NUSANTARA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
174	2DS002030	PACK B7 SLA-SI JERUK NIPIS/65x30x95	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
175	3ME002160	KARTON EXTRA JOSS ACTIVE B7/374x256x169	KEDAWUNG SETIA CORRUGATED, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
176	3ME002160	KARTON EXTRA JOSS ACTIVE B7/374x256x169	RAPIPACK ASRITAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
177	3ME002160	KARTON EXTRA JOSS ACTIVE B7/374x256x169	TRISTAR MAKMUR KARTONINDO, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
178	3ME002160	KARTON EXTRA JOSS ACTIVE B7/374x256x169	OJI SINAR MAS PACKAGING, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
179	3ME006000	KARTON JOSS 3BOOST/374x256x169	DAYA CIPTA KEMASINDO, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
180	3ME007000	KARTON JOSS 3BOOST/420x250x122	DAYA CIPTA KEMASINDO, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
181	3ME008000	KARTON JOSS 3BOOST/433x259x129	DAYA CIPTA KEMASINDO, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
182	3ME009000	KARTON JOSS C-500 MYN/433x259x129	DAYA CIPTA KEMASINDO, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
183	3ME010050	KARTON EXTRA JOSS B7 EXP/374x256x333	KEDAWUNG SETIA CORRUGATED, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
184	3ME010050	KARTON EXTRA JOSS B7 EXP/374x256x333	TRISTAR MAKMUR KARTONINDO, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
185	3ME010050	KARTON EXTRA JOSS B7 EXP/374x256x333	RAPIPACK ASRITAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
186	3ME010050	KARTON EXTRA JOSS B7 EXP/374x256x333	OJI SINAR MAS PACKAGING, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
187	3ME010060	KARTON EXTRA JOSS B7 EXP/374x256x333		2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
188	3ME019000	KARTON EXTRA JOSS ULTIMATE/466x743	INDAH KIAT, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
189	3ME020000	KARTON EXTRA JOSS ACTIVE B7/433x259x129	OJI SINAR MAS PACKAGING, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
190	3ME020000	KARTON EXTRA JOSS ACTIVE B7/433x259x129	RAPIPACK ASRITAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
191	3ME021000	KARTON EXTRA JOSS ACTIVE B7/374x256x169		2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
192	3ME022040	KARTON EXTRA JOSS EXP/420x248x127	KEDAWUNG SETIA CORRUGATED, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
193	3ME022040	KARTON EXTRA JOSS EXP/420x248x127	TRISTAR MAKMUR KARTONINDO, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
194	3ME022040	KARTON EXTRA JOSS EXP/420x248x127	RAPIPACK ASRITAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
195	3ME022040	KARTON EXTRA JOSS EXP/420x248x127	OJI SINAR MAS PACKAGING, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
196	3ME023000	KARTON EXTRA JOSS ACTIVE B7/374x256x169	OJI SINAR MAS PACKAGING, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
197	3ME023000	KARTON EXTRA JOSS ACTIVE B7/374x256x169	RAPIPACK ASRITAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
198	3ME024000	KARTON EXTRA JOSS 3 IN 1 EXP/374x256x169	OJI SINAR MAS PACKAGING, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
199	3ME024000SF	KARTON EXTRA JOSS 3 IN 1 EXP/374x256x169	OJI SINAR MAS PACKAGING, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
200	3ME025000	KARTON PREMIX/389x277x505	OJI SINAR MAS PACKAGING, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
201	3ME026000	KARTON POLOS ULTIMATE/500x450x400	RAPIPACK ASRITAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
202	3ME027000	KARTON EXTRA JOSS GO/380x257x170	OJI SINAR MAS PACKAGING, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
203	3ME029040	KARTON EXTRA JOSS ACTIVE B7/433x259x129	DAYA CIPTA KEMASINDO, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
204	3ME029040	KARTON EXTRA JOSS ACTIVE B7/433x259x129	KEDAWUNG SETIA CORRUGATED, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
205	3ME029040	KARTON EXTRA JOSS ACTIVE B7/433x259x129	RAPIPACK ASRITAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
206	3ME029040	KARTON EXTRA JOSS ACTIVE B7/433x259x129	TRISTAR MAKMUR KARTONINDO, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
207	3ME029040	KARTON EXTRA JOSS ACTIVE B7/433x259x129	OJI SINAR MAS PACKAGING, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
208	3ME032000	KARTON EXTRA JOSS GO/380x257x170	RAPIPACK ASRITAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
209	3ME032000	KARTON EXTRA JOSS GO/380x257x170	OJI SINAR MAS PACKAGING, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
210	3ME032000	KARTON EXTRA JOSS GO/380x257x170	MULTIBOX INDAH, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
211	3ME032000	KARTON EXTRA JOSS GO/380x257x170	KEDAWUNG SETIA CORRUGATED, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
212	3ME032000	KARTON EXTRA JOSS GO/380x257x170	TRISTAR MAKMUR KARTONINDO, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
213	3ME032000SF	KARTON EXTRA JOSS GO/380x257x170	KEDAWUNG SETIA CORRUGATED, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
214	3ME032000SF	KARTON EXTRA JOSS GO/380x257x170	TRISTAR MAKMUR KARTONINDO, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
215	3ME032000SF	KARTON EXTRA JOSS GO/380x257x170	OJI SINAR MAS PACKAGING, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
216	3ME032000SF	KARTON EXTRA JOSS GO/380x257x170	RAPIPACK ASRITAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
217	3ME032000SF	KARTON EXTRA JOSS GO/380x257x170	MULTIBOX INDAH, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
218	3ME037000SF	KARTON EXTRA JOSS 2 IN 1 EXP/380x257x170	KEDAWUNG SETIA CORRUGATED, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
219	3ME037000SF	KARTON EXTRA JOSS 2 IN 1 EXP/380x257x170	TRISTAR MAKMUR KARTONINDO, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
220	3ME037000SF	KARTON EXTRA JOSS 2 IN 1 EXP/380x257x170	RAPIPACK ASRITAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
221	3ME037010	KARTON EXTRA JOSS 2 IN 1 EXP/374x256x169	RAPIPACK ASRITAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
222	3ME037010SF	KARTON EXTRA JOSS 2 IN 1 EXP/374x256x169	RAPIPACK ASRITAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
223	3ME037020	KARTON EXTRA JOSS 2 IN 1 EXP/374x256x169	RAPIPACK ASRITAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
224	3ME037020	KARTON EXTRA JOSS 2 IN 1 EXP/374x256x169	OJI SINAR MAS PACKAGING, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
225	3ME037020	KARTON EXTRA JOSS 2 IN 1 EXP/374x256x169	MULTIBOX INDAH, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
226	3ME037020SF	KARTON EXTRA JOSS 2 IN 1 EXP/374x256x169	RAPIPACK ASRITAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
227	3ME037020SF	KARTON EXTRA JOSS 2 IN 1 EXP/374x256x169	MULTIBOX INDAH, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
228	3ME037020SF	KARTON EXTRA JOSS 2 IN 1 EXP/374x256x169	OJI SINAR MAS PACKAGING, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
229	3ME037030	KARTON EXTRA JOSS 3 IN 1 EXP/374x256x169	OJI SINAR MAS PACKAGING, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
230	3ME037030SF	KARTON EXTRA JOSS 3 IN 1 EXP/374x256x169	OJI SINAR MAS PACKAGING, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
231	3ME041000	KARTON EXTRA JOSS ULTIMATE MAL/466x743	INDAH KIAT, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
232	3MF002000	KARTON FEMMY TRIMUNE/169x248x132	RAPIPACK ASRITAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
233	3MF003000	KARTON FEMMY VARIAN/313x173x135	RAPIPACK ASRITAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
234	3MJ001010	KARTON BEJO SUJAMER/372x190x133	RAPIPACK ASRITAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
235	3MJ002020	KARTON BEJO SUJAMER/367x265x150	RAPIPACK ASRITAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
236	3MJ003000	KARTON BEJO SUJAMER/372x220x135	RAPIPACK ASRITAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
237	3MJ006000	KARTON BEJO SUJAMER MAL/372x190x133	RAPIPACK ASRITAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
238	3MS001000	KARTON B7 SLA-SI 3IN1 /410x200x160	RAPIPACK ASRITAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
239	3MS001010	KARTON B7 SLA-SI 3IN1 /410x200x160		2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
240	3MS002000	KARTON B7 SLA-SI JERUK NIPIS/340x202x135	RAPIPACK ASRITAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
241	3MS002000	KARTON B7 SLA-SI JERUK NIPIS/340x202x135	OJI SINAR MAS PACKAGING, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
242	3MS002010	KARTON B7 SLA-SI JERUK NIPIS/340x202x135	OJI SINAR MAS PACKAGING, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
243	3MS002020	KARTON B7 SLA-SI JERUK NIPIS/340x202x135	OJI SINAR MAS PACKAGING, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
244	3MS002030	KARTON B7 SLA-SI JERUK NIPIS/340x202x135		2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
245	4HS001000	HANGER SLASI/205x135	GUNUNG KELUD WISESA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
246	4KB001010	PLAKBAND BERLOGO (LEBAR 48 MM)	EKADHARMA INTERNATIONAL, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
247	4KB001010	PLAKBAND BERLOGO (LEBAR 48 MM)	TUNAS MITRA SUKSES, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
248	4KB001010	PLAKBAND BERLOGO (LEBAR 48 MM)	HASRI ANEKATAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
249	4KB001010SF	PLAKBAND BERLOGO (LEBAR 48 MM)	EKADHARMA INTERNATIONAL, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
250	4KB001010SF	PLAKBAND BERLOGO (LEBAR 48 MM)	HASRI ANEKATAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
251	4KB002000	CELLOTAPE LOGO KALBE (LEBAR 12 MM)	EKADHARMA INTERNATIONAL, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
252	4KB002000	CELLOTAPE LOGO KALBE (LEBAR 12 MM)	HASRI ANEKATAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
253	4KB004000	PLAKBAND POLOS	NACHINDO TAPE INDUSTRY, PT.	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
254	4KB006000	DESSICANT	SIGMACO SAKSAMA INDONESIA, PT.	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
255	4KB006000	DESSICANT	SIGMACO SAKSAMA IMAGE, PT.	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
256	4KD001000	PLASTIK/470x720	SINAR PLASTIK MULJONO INDRA,PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
257	4KD001000	PLASTIK/470x720	ELFRIDA PLASTIK INDUSTRI, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
258	4KD002000	PLASTIK/750x1300	SINAR PLASTIK MULJONO INDRA,PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
259	4KD002000	PLASTIK/750x1300	ELFRIDA PLASTIK INDUSTRI, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
260	4KD003000	PLASTIK/160X240+40	INTAN POLYNDO PERKASA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
261	4KD003010	PLASTIK/160X240+40	INTAN POLYNDO PERKASA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
262	4KD005000	PLASTIK/170x250	SINAR PLASTIK MULJONO INDRA,PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
263	4KD005000	PLASTIK/170x250	ELFRIDA PLASTIK INDUSTRI, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
264	4KD006000	PLASTIK/300x400	SINAR PLASTIK MULJONO INDRA,PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
265	4KD006000	PLASTIK/300x400	ELFRIDA PLASTIK INDUSTRI, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
266	4KD007000	PLASTIK/650X1100	DANKOS FARMA, PT.	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
267	4KD007000	PLASTIK/650X1100	SINAR PLASTIK MULJONO INDRA,PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
268	4KD007000	PLASTIK/650X1100	ELFRIDA PLASTIK INDUSTRI, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
269	4KD008000	PLASTIK BIRU/(700/400)X1000		2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
270	4KD008010	PLASTIK BIRU/(700/400)X1000	COSMO MAKMUR INDONESIA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
271	4KD009000	BUBBLE WRAP/1200x50	PAMOS JAYA MANDIRI, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
272	4KD010000	PLASTIK/230X380	SINAR PLASTIK MULJONO INDRA,PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
273	4KD010000	PLASTIK/230X380	ELFRIDA PLASTIK INDUSTRI, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
274	4KD011000	BUBBLE WRAP/1200x50	PAMOS JAYA MANDIRI, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
275	4KL003010	HOT MELT WHITE	TECHBOND MANUFACTURING SDN,BHD	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
276	4KL003010	HOT MELT WHITE	HENKEL INDONESIA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
277	4KL003010SF	HOT MELT WHITE	HENKEL INDONESIA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
278	4KS001000	ISI STAPLER KARTON SEALER BEST PACK	MITRA MAJU, PD.	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
279	4KS002010	STICKER LABEL PENIMBANGAN RM 10X9	SURYA SAMUDRA TEKNIKTAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
280	4KS004030	STICKER LABEL PENIMBANGAN FG 8X8	SURYA SAMUDRA TEKNIKTAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
281	4KS004050	STICKER LABEL PENIMBANGAN PRIME FG 8X8	SURYA SAMUDRA TEKNIKTAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
282	4KS004060	STICKER LABEL PENIMBANGAN PRIME FG 8X8 WAX RESIN	SURYA SAMUDRA TEKNIKTAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
283	4KS005000	RIBBON PENIMBANGAN RM 10X9	SURYA SAMUDRA TEKNIKTAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
284	4KS006000	RIBBON PENIMBANGAN FG 8x8	SURYA SAMUDRA TEKNIKTAMA, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
285	4VE009020	OPP HEATSEALABLE 18 MIKRON/220x2000	ARGHA KARYA PRIMA INDUSTRY, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
286	4VE011010	OPP HEATSEALABLE 18 MIKRON/175x2000	ARGHA KARYA PRIMA INDUSTRY, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
287	4VE013000	OPP HEATSEALABLE 18 MIKRON/290x2000	ARGHA KARYA PRIMA INDUSTRY, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
288	4VE014000	OPP HEATSEALABLE 18 MIKRON/200x2000	ARGHA KARYA PRIMA INDUSTRY, PT	2026-06-30 08:02:17.757584	2026-06-30 08:02:17.757584
289	3ME019000	KARTON EXTRA JOSS ULTIMATE/466x743	PT DAYA CIPTA KEMASINDO	2026-07-06 07:30:03.583722	2026-07-06 07:30:03.583722
290	2DE009010	PACK EXTRA JOSS ACTIVE (ISI 12)/82x42x62	PT PENJALINDO NUSANTARA	2026-08-11 02:32:24.211594	2026-08-11 02:32:24.211594
291	3ME020000	KARTON EXTRA JOSS ACTIVE B7/433x259x129	DAYA CIPTA KEMASINDO, PT	2026-08-11 08:28:23.998487	2026-08-11 08:28:23.998487
292	2DE044010	PACK EXTRA JOSS ACTIVE (ISI 6)/62x24x82	MEDIATAMA PERKASA, CV	2026-08-12 03:20:24.715634	2026-08-12 03:20:24.715634
293	3ME019000	KARTON EXTRA JOSS ULTIMATE/466x743	TRISTAR MAKMUR KARTONINDO, PT	2026-10-05 01:29:04.726899	2026-10-05 01:29:04.726899
\.


--
-- Data for Name: master_products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.master_products (id, kode_produk, created_at, updated_at) FROM stdin;
1	PEBJ3 - Cikarang	2026-06-30 08:01:33.688943	2026-06-30 08:01:33.688943
2	PENT1 - Cikarang	2026-06-30 08:01:33.688943	2026-06-30 08:01:33.688943
3	PEBK1 - Cikarang	2026-06-30 08:01:33.688943	2026-06-30 08:01:33.688943
4	PEMA2 - Cikarang	2026-06-30 08:01:33.688943	2026-06-30 08:01:33.688943
5	PEGA2 - Cikarang	2026-06-30 08:01:33.688943	2026-06-30 08:01:33.688943
6	PEGM1 - Cikarang	2026-06-30 08:01:33.688943	2026-06-30 08:01:33.688943
7	PEOM1 - Cikarang	2026-06-30 08:01:33.688943	2026-06-30 08:01:33.688943
8	PFSK1 - Cikarang	2026-06-30 08:01:33.688943	2026-06-30 08:01:33.688943
9	PBSJ1 - Cikarang	2026-06-30 08:01:33.688943	2026-06-30 08:01:33.688943
10	LEXU1 - Cikarang	2026-06-30 08:01:33.688943	2026-06-30 08:01:33.688943
11	WEGM1 - Cikarang	2026-06-30 08:01:33.688943	2026-06-30 08:01:33.688943
12	WEMA2 - Cikarang	2026-06-30 08:01:33.688943	2026-06-30 08:01:33.688943
13	WEBJ3 - Cikarang	2026-06-30 08:01:33.688943	2026-06-30 08:01:33.688943
14	PEGM1 - SAF	2026-06-30 08:01:33.688943	2026-06-30 08:01:33.688943
15	PEMA2 - SAF	2026-06-30 08:01:33.688943	2026-06-30 08:01:33.688943
16	LEXUA	2026-07-31 07:49:16.260487	2026-07-31 07:49:16.260487
17	PEGMC	2026-08-11 02:14:53.491484	2026-08-11 02:14:53.491484
18	PEBJ4 - Cikarang	2026-10-05 03:30:56.296388	2026-10-05 03:30:56.296388
19	PEGA3 - Cikarang	2026-11-04 02:01:52.106693	2026-11-04 02:01:52.106693
20	PEMA3 - Cikarang	2026-11-04 02:05:27.121909	2026-11-04 02:05:27.121909
\.


--
-- Data for Name: nomor_pm_counter; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.nomor_pm_counter (prefix, last_counter) FROM stdin;
PM_07_2026_	1
PM_08_2026_	7
PM_10_2026_	2
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, name, email, password, division, created_at, updated_at, password_encoded, refresh_token, refresh_token_expiry, last_activity) FROM stdin;
3	OT B7-CKR	ferdinand.natanael@kalbeconsumerhealth.co.id	$2a$10$z6GjOnrt3dUxNIRqt4Mw4OgOJbn6s.lZzZ.9nj4s0gm75Ru1DfD.q	Admin	2026-07-09 02:48:18.205602	2026-07-09 03:01:54.562718	MTExLDExNiw2Niw1NSw1MCw1NCw2NCw2NA==	\N	\N	\N
1	Administrator	admin@gmail.com	$2a$10$kXW0blRytz.Q2C/tKWLWNuhfGeIqVq4Rr/ljJ/7AhFCPMVN8lgu7K	Admin	2026-06-30 07:55:48.38718	2026-07-20 03:45:03.53383	NjUsMTAwLDEwOSwxMDUsMTEwLDUwLDU0LDY0LDMz	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoxLCJleHAiOjE3ODUxMjM5MDIsImlhdCI6MTc4NDUxOTEwMn0.DoBns_yJbub_kjmU5DwqJs3w43qh7DI3GO--yQbdnlo	2026-07-27 03:45:02.136045	2026-07-20 03:45:03.53383
2	TS B7	tsb7.cikarang@gmail.com	$2a$10$sc28KxFdpOSuoCDUg3kvXepUuV3doYK/PyCSH33ZeYDmmeFlYCLYC	Admin	2026-07-01 01:24:43.327326	2026-12-04 07:35:57.921212	ODQsODMsOTgsNTUsNTAsNTMsNjQsNjQ=	eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoyLCJleHAiOjE3OTY5NzQ0ODUsImlhdCI6MTc5NjM2OTY4NX0._qxvhY_AP8konoQun23UD4UF31lWKnsKnfdTRGKJNOs	2026-12-11 07:34:45.755726	2026-12-04 07:35:57.921212
\.


--
-- Name: activity_logs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.activity_logs_id_seq', 155, true);


--
-- Name: diversifikasi_pm_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.diversifikasi_pm_id_seq', 10, true);


--
-- Name: diversifikasi_produk_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.diversifikasi_produk_id_seq', 75, true);


--
-- Name: diversifikasi_produk_pm_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.diversifikasi_produk_pm_id_seq', 1, false);


--
-- Name: diversifikasi_rm_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.diversifikasi_rm_id_seq', 25, true);


--
-- Name: master_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.master_items_id_seq', 207, true);


--
-- Name: master_items_pm_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.master_items_pm_id_seq', 293, true);


--
-- Name: master_products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.master_products_id_seq', 20, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 3, true);


--
-- Name: activity_logs activity_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.activity_logs
    ADD CONSTRAINT activity_logs_pkey PRIMARY KEY (id);


--
-- Name: diversifikasi_pm diversifikasi_pm_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diversifikasi_pm
    ADD CONSTRAINT diversifikasi_pm_pkey PRIMARY KEY (id);


--
-- Name: diversifikasi_produk diversifikasi_produk_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diversifikasi_produk
    ADD CONSTRAINT diversifikasi_produk_pkey PRIMARY KEY (id);


--
-- Name: diversifikasi_produk_pm diversifikasi_produk_pm_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diversifikasi_produk_pm
    ADD CONSTRAINT diversifikasi_produk_pm_pkey PRIMARY KEY (id);


--
-- Name: diversifikasi_rm diversifikasi_rm_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diversifikasi_rm
    ADD CONSTRAINT diversifikasi_rm_pkey PRIMARY KEY (id);


--
-- Name: master_items master_items_kode_item_manufacture_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.master_items
    ADD CONSTRAINT master_items_kode_item_manufacture_key UNIQUE (kode_item, manufacture);


--
-- Name: master_items master_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.master_items
    ADD CONSTRAINT master_items_pkey PRIMARY KEY (id);


--
-- Name: master_items_pm master_items_pm_kode_item_manufacture_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.master_items_pm
    ADD CONSTRAINT master_items_pm_kode_item_manufacture_key UNIQUE (kode_item, manufacture);


--
-- Name: master_items_pm master_items_pm_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.master_items_pm
    ADD CONSTRAINT master_items_pm_pkey PRIMARY KEY (id);


--
-- Name: master_products master_products_kode_item_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.master_products
    ADD CONSTRAINT master_products_kode_item_key UNIQUE (kode_produk);


--
-- Name: master_products master_products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.master_products
    ADD CONSTRAINT master_products_pkey PRIMARY KEY (id);


--
-- Name: nomor_pm_counter nomor_pm_counter_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nomor_pm_counter
    ADD CONSTRAINT nomor_pm_counter_pkey PRIMARY KEY (prefix);


--
-- Name: diversifikasi_pm uq_pm_nomor_revision; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diversifikasi_pm
    ADD CONSTRAINT uq_pm_nomor_revision UNIQUE (nomor_pm, revision);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: idx_activity_logs_action; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_activity_logs_action ON public.activity_logs USING btree (action);


--
-- Name: idx_activity_logs_detail_trgm; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_activity_logs_detail_trgm ON public.activity_logs USING gin (detail public.gin_trgm_ops);


--
-- Name: idx_activity_logs_division_trgm; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_activity_logs_division_trgm ON public.activity_logs USING gin (division public.gin_trgm_ops);


--
-- Name: idx_activity_logs_name_trgm; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_activity_logs_name_trgm ON public.activity_logs USING gin (name public.gin_trgm_ops);


--
-- Name: idx_activity_logs_no_data_trgm; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_activity_logs_no_data_trgm ON public.activity_logs USING gin (no_data public.gin_trgm_ops);


--
-- Name: idx_activity_logs_table_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_activity_logs_table_name ON public.activity_logs USING btree (table_name);


--
-- Name: idx_activity_logs_time; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_activity_logs_time ON public.activity_logs USING btree ("time" DESC);


--
-- Name: idx_div_pm_created; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_div_pm_created ON public.diversifikasi_pm USING btree (created_at DESC);


--
-- Name: idx_div_pm_material; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_div_pm_material ON public.diversifikasi_pm USING btree (nama_material);


--
-- Name: idx_div_pm_nomor; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_div_pm_nomor ON public.diversifikasi_pm USING btree (nomor_pm);


--
-- Name: idx_div_pm_parent; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_div_pm_parent ON public.diversifikasi_pm USING btree (parent_id);


--
-- Name: idx_div_produk_pm_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_div_produk_pm_id ON public.diversifikasi_produk_pm USING btree (diversifikasi_pm_id);


--
-- Name: idx_diversifikasi_pm_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_diversifikasi_pm_deleted_at ON public.diversifikasi_pm USING btree (deleted_at) WHERE (deleted_at IS NOT NULL);


--
-- Name: idx_diversifikasi_pm_list; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_diversifikasi_pm_list ON public.diversifikasi_pm USING btree (id DESC) WHERE ((deleted_at IS NULL) AND (parent_id IS NULL));


--
-- Name: idx_diversifikasi_pm_search; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_diversifikasi_pm_search ON public.diversifikasi_pm USING gin (nomor_pm public.gin_trgm_ops, kode_item public.gin_trgm_ops, nama_material public.gin_trgm_ops, manufacture public.gin_trgm_ops);


--
-- Name: idx_diversifikasi_rm_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_diversifikasi_rm_deleted_at ON public.diversifikasi_rm USING btree (deleted_at) WHERE (deleted_at IS NOT NULL);


--
-- Name: idx_master_items_kode; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_master_items_kode ON public.master_items USING btree (kode_item);


--
-- Name: idx_master_items_pm_kode; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_master_items_pm_kode ON public.master_items_pm USING btree (kode_item);


--
-- Name: idx_master_items_pm_nama; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_master_items_pm_nama ON public.master_items_pm USING btree (nama_material);


--
-- Name: idx_master_products_kode; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_master_products_kode ON public.master_products USING btree (kode_produk);


--
-- Name: idx_pm_created_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_pm_created_at ON public.diversifikasi_pm USING btree (created_at DESC);


--
-- Name: idx_pm_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_pm_deleted_at ON public.diversifikasi_pm USING btree (deleted_at DESC) WHERE (deleted_at IS NOT NULL);


--
-- Name: idx_pm_deleted_by_trgm; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_pm_deleted_by_trgm ON public.diversifikasi_pm USING gin (deleted_by public.gin_trgm_ops) WHERE (deleted_at IS NOT NULL);


--
-- Name: idx_pm_kode_item_trgm; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_pm_kode_item_trgm ON public.diversifikasi_pm USING gin (kode_item public.gin_trgm_ops) WHERE (deleted_at IS NOT NULL);


--
-- Name: idx_pm_manufacture_trgm; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_pm_manufacture_trgm ON public.diversifikasi_pm USING gin (manufacture public.gin_trgm_ops) WHERE (deleted_at IS NOT NULL);


--
-- Name: idx_pm_nama_material_trgm; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_pm_nama_material_trgm ON public.diversifikasi_pm USING gin (nama_material public.gin_trgm_ops) WHERE (deleted_at IS NOT NULL);


--
-- Name: idx_pm_nomor_pm_trgm; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_pm_nomor_pm_trgm ON public.diversifikasi_pm USING gin (nomor_pm public.gin_trgm_ops) WHERE (deleted_at IS NOT NULL);


--
-- Name: idx_pm_search_kode; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_pm_search_kode ON public.diversifikasi_pm USING btree (kode_item);


--
-- Name: idx_pm_search_nomor; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_pm_search_nomor ON public.diversifikasi_pm USING btree (nomor_pm);


--
-- Name: idx_pm_status; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_pm_status ON public.diversifikasi_pm USING btree (status_project);


--
-- Name: idx_produk_pm_parent; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_produk_pm_parent ON public.diversifikasi_produk_pm USING btree (diversifikasi_pm_id);


--
-- Name: idx_rm_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_rm_deleted_at ON public.diversifikasi_rm USING btree (deleted_at DESC) WHERE (deleted_at IS NOT NULL);


--
-- Name: idx_rm_deleted_by_trgm; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_rm_deleted_by_trgm ON public.diversifikasi_rm USING gin (deleted_by public.gin_trgm_ops) WHERE (deleted_at IS NOT NULL);


--
-- Name: idx_rm_kode_item_trgm; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_rm_kode_item_trgm ON public.diversifikasi_rm USING gin (kode_item public.gin_trgm_ops) WHERE (deleted_at IS NOT NULL);


--
-- Name: idx_rm_manufacture_trgm; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_rm_manufacture_trgm ON public.diversifikasi_rm USING gin (manufacture public.gin_trgm_ops) WHERE (deleted_at IS NOT NULL);


--
-- Name: idx_rm_nama_material_trgm; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_rm_nama_material_trgm ON public.diversifikasi_rm USING gin (nama_material public.gin_trgm_ops) WHERE (deleted_at IS NOT NULL);


--
-- Name: idx_rm_nomor_rm_trgm; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_rm_nomor_rm_trgm ON public.diversifikasi_rm USING gin (nomor_rm public.gin_trgm_ops) WHERE (deleted_at IS NOT NULL);


--
-- Name: idx_users_division; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_users_division ON public.users USING btree (division);


--
-- Name: idx_users_division_trgm; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_users_division_trgm ON public.users USING gin (division public.gin_trgm_ops);


--
-- Name: idx_users_email_trgm; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_users_email_trgm ON public.users USING gin (email public.gin_trgm_ops);


--
-- Name: idx_users_name_trgm; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_users_name_trgm ON public.users USING gin (name public.gin_trgm_ops);


--
-- Name: idx_users_refresh_token; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_users_refresh_token ON public.users USING btree (refresh_token) WHERE (refresh_token IS NOT NULL);


--
-- Name: diversifikasi_pm update_diversifikasi_pm_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_diversifikasi_pm_updated_at BEFORE UPDATE ON public.diversifikasi_pm FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: diversifikasi_produk_pm update_diversifikasi_produk_pm_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_diversifikasi_produk_pm_updated_at BEFORE UPDATE ON public.diversifikasi_produk_pm FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: master_items_pm update_master_items_pm_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_master_items_pm_updated_at BEFORE UPDATE ON public.master_items_pm FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: master_items update_master_items_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_master_items_updated_at BEFORE UPDATE ON public.master_items FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: master_products update_master_products_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_master_products_updated_at BEFORE UPDATE ON public.master_products FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: users update_users_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON public.users FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: diversifikasi_pm diversifikasi_pm_parent_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diversifikasi_pm
    ADD CONSTRAINT diversifikasi_pm_parent_id_fkey FOREIGN KEY (parent_id) REFERENCES public.diversifikasi_pm(id) ON DELETE SET NULL;


--
-- Name: diversifikasi_produk diversifikasi_produk_diversifikasi_rm_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diversifikasi_produk
    ADD CONSTRAINT diversifikasi_produk_diversifikasi_rm_id_fkey FOREIGN KEY (diversifikasi_rm_id) REFERENCES public.diversifikasi_rm(id) ON DELETE CASCADE;


--
-- Name: diversifikasi_produk_pm diversifikasi_produk_pm_diversifikasi_pm_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diversifikasi_produk_pm
    ADD CONSTRAINT diversifikasi_produk_pm_diversifikasi_pm_id_fkey FOREIGN KEY (diversifikasi_pm_id) REFERENCES public.diversifikasi_pm(id) ON DELETE CASCADE;


--
-- Name: diversifikasi_rm diversifikasi_rm_parent_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.diversifikasi_rm
    ADD CONSTRAINT diversifikasi_rm_parent_id_fkey FOREIGN KEY (parent_id) REFERENCES public.diversifikasi_rm(id) ON DELETE SET NULL;


--
-- PostgreSQL database dump complete
--

\unrestrict Jhia4ELtaE3MS3b7SdK7WzBd3o4q0vhfG8HLK7GlVcpKeJzOWNTdmg2vN0vEdvZ

