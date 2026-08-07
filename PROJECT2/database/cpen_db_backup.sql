--
-- PostgreSQL database dump
--

\restrict hlTQFNYT37Pc1Q4KlRocKsrB1ODjoYkdZeb50NZQteacGb30MzAF2XelvmIjXTc

-- Dumped from database version 18.1
-- Dumped by pg_dump version 18.1

-- Started on 2026-08-07 07:16:54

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
-- TOC entry 867 (class 1247 OID 74285)
-- Name: gender_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.gender_enum AS ENUM (
    'M',
    'F'
);


ALTER TYPE public.gender_enum OWNER TO postgres;

--
-- TOC entry 882 (class 1247 OID 74436)
-- Name: payment_type_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.payment_type_enum AS ENUM (
    'Facility',
    'Departmental Dues',
    'Other'
);


ALTER TYPE public.payment_type_enum OWNER TO postgres;

--
-- TOC entry 897 (class 1247 OID 82479)
-- Name: user_role_enum; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.user_role_enum AS ENUM (
    'STUDENT',
    'LECTURER',
    'TA',
    'HOD'
);


ALTER TYPE public.user_role_enum OWNER TO postgres;

--
-- TOC entry 245 (class 1255 OID 74539)
-- Name: get_outstanding_fees_json(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.get_outstanding_fees_json() RETURNS json
    LANGUAGE plpgsql
    AS $$
DECLARE
    result_json JSON;
BEGIN
    WITH student_fee_due AS (
        SELECT 
            student_id,
            surname,
            other_names,
            level,
            -- Required fee schedule per level (Facility + Dues)
            CASE level
                WHEN 100 THEN 1650.00
                WHEN 200 THEN 1950.00
                WHEN 300 THEN 2250.00
                WHEN 400 THEN 2650.00
                ELSE 2000.00
            END AS total_fee_required
        FROM students
    ),
    student_total_paid AS (
        SELECT 
            student_id,
            COALESCE(SUM(amount_paid), 0.00) AS total_paid
        FROM payments
        GROUP BY student_id
    )
    SELECT json_agg(
        json_build_object(
            'student_id', fd.student_id,
            'student_name', TRIM(CONCAT(fd.other_names, ' ', fd.surname)),
            'level', fd.level,
            'total_fee_required', fd.total_fee_required,
            'total_paid', COALESCE(tp.total_paid, 0.00),
            'outstanding_balance', fd.total_fee_required - COALESCE(tp.total_paid, 0.00)
        )
        ORDER BY fd.student_id
    )
    INTO result_json
    FROM student_fee_due fd
    LEFT JOIN student_total_paid tp ON fd.student_id = tp.student_id;

    RETURN COALESCE(result_json, '[]'::json);
END;
$$;


ALTER FUNCTION public.get_outstanding_fees_json() OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 229 (class 1259 OID 74492)
-- Name: course_assignments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.course_assignments (
    assignment_id integer NOT NULL,
    course_code character varying(15) NOT NULL,
    staff_id character varying(20) NOT NULL,
    academic_year character varying(9) NOT NULL,
    semester integer NOT NULL,
    CONSTRAINT course_assignments_semester_check CHECK ((semester = ANY (ARRAY[1, 2])))
);


ALTER TABLE public.course_assignments OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 74491)
-- Name: course_assignments_assignment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.course_assignments_assignment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.course_assignments_assignment_id_seq OWNER TO postgres;

--
-- TOC entry 5140 (class 0 OID 0)
-- Dependencies: 228
-- Name: course_assignments_assignment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.course_assignments_assignment_id_seq OWNED BY public.course_assignments.assignment_id;


--
-- TOC entry 223 (class 1259 OID 74421)
-- Name: courses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.courses (
    course_code character varying(15) NOT NULL,
    course_name character varying(150) NOT NULL,
    credits integer NOT NULL,
    level integer NOT NULL,
    is_graduation_requirement boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT courses_credits_check CHECK ((credits > 0)),
    CONSTRAINT courses_level_check CHECK ((level = ANY (ARRAY[100, 200, 300, 400, 500, 600])))
);


ALTER TABLE public.courses OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 74465)
-- Name: enrollments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.enrollments (
    enrollment_id integer NOT NULL,
    student_id character varying(20) NOT NULL,
    course_code character varying(15) NOT NULL,
    academic_year character varying(9) NOT NULL,
    semester integer NOT NULL,
    grade character varying(2),
    enrolled_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT enrollments_grade_check CHECK (((grade)::text = ANY ((ARRAY['A'::character varying, 'B+'::character varying, 'B'::character varying, 'C+'::character varying, 'C'::character varying, 'D+'::character varying, 'D'::character varying, 'E'::character varying, 'F'::character varying])::text[]))),
    CONSTRAINT enrollments_semester_check CHECK ((semester = ANY (ARRAY[1, 2])))
);


ALTER TABLE public.enrollments OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 74464)
-- Name: enrollments_enrollment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.enrollments_enrollment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.enrollments_enrollment_id_seq OWNER TO postgres;

--
-- TOC entry 5141 (class 0 OID 0)
-- Dependencies: 226
-- Name: enrollments_enrollment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.enrollments_enrollment_id_seq OWNED BY public.enrollments.enrollment_id;


--
-- TOC entry 219 (class 1259 OID 74362)
-- Name: lecturers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.lecturers (
    staff_id character varying(20) NOT NULL,
    title_status character varying(50) NOT NULL,
    surname character varying(100) NOT NULL,
    other_names character varying(100),
    sex public.gender_enum NOT NULL,
    date_of_birth date NOT NULL,
    email character varying(255) NOT NULL,
    phone_number character varying(20) NOT NULL,
    citizenship character varying(100) NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    is_hod boolean DEFAULT false NOT NULL
);


ALTER TABLE public.lecturers OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 74444)
-- Name: payments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payments (
    payment_id integer NOT NULL,
    student_id character varying(20) NOT NULL,
    payment_reference character varying(100) NOT NULL,
    amount_paid numeric(10,2) NOT NULL,
    payment_type public.payment_type_enum NOT NULL,
    payment_date timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payments_amount_paid_check CHECK ((amount_paid > (0)::numeric))
);


ALTER TABLE public.payments OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 74443)
-- Name: payments_payment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payments_payment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payments_payment_id_seq OWNER TO postgres;

--
-- TOC entry 5142 (class 0 OID 0)
-- Dependencies: 224
-- Name: payments_payment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payments_payment_id_seq OWNED BY public.payments.payment_id;


--
-- TOC entry 222 (class 1259 OID 74402)
-- Name: students; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.students (
    student_id character varying(20) NOT NULL,
    surname character varying(100) NOT NULL,
    other_names character varying(100),
    sex public.gender_enum NOT NULL,
    date_of_birth date NOT NULL,
    level integer NOT NULL,
    email character varying(255) NOT NULL,
    phone_number character varying(20) NOT NULL,
    citizenship character varying(100) NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT students_level_check CHECK ((level = ANY (ARRAY[100, 200, 300, 400, 500, 600])))
);


ALTER TABLE public.students OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 74517)
-- Name: ta_assignments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ta_assignments (
    ta_assignment_id integer NOT NULL,
    assignment_id integer NOT NULL,
    ta_id integer NOT NULL,
    assigned_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.ta_assignments OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 74516)
-- Name: ta_assignments_ta_assignment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ta_assignments_ta_assignment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ta_assignments_ta_assignment_id_seq OWNER TO postgres;

--
-- TOC entry 5143 (class 0 OID 0)
-- Dependencies: 230
-- Name: ta_assignments_ta_assignment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ta_assignments_ta_assignment_id_seq OWNED BY public.ta_assignments.ta_assignment_id;


--
-- TOC entry 221 (class 1259 OID 74381)
-- Name: teaching_assistants; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.teaching_assistants (
    ta_id integer NOT NULL,
    nss_id character varying(50) NOT NULL,
    surname character varying(100) NOT NULL,
    other_names character varying(100),
    sex public.gender_enum NOT NULL,
    date_of_birth date NOT NULL,
    email character varying(255) NOT NULL,
    phone_number character varying(20) NOT NULL,
    citizenship character varying(100) NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.teaching_assistants OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 74380)
-- Name: teaching_assistants_ta_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.teaching_assistants_ta_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.teaching_assistants_ta_id_seq OWNER TO postgres;

--
-- TOC entry 5144 (class 0 OID 0)
-- Dependencies: 220
-- Name: teaching_assistants_ta_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.teaching_assistants_ta_id_seq OWNED BY public.teaching_assistants.ta_id;


--
-- TOC entry 233 (class 1259 OID 82488)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    email character varying(255) NOT NULL,
    password_hash character varying(255) NOT NULL,
    role public.user_role_enum NOT NULL,
    student_id character varying(20),
    staff_id character varying(20),
    ta_id integer,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 82487)
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_user_id_seq OWNER TO postgres;

--
-- TOC entry 5145 (class 0 OID 0)
-- Dependencies: 232
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- TOC entry 4914 (class 2604 OID 74495)
-- Name: course_assignments assignment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course_assignments ALTER COLUMN assignment_id SET DEFAULT nextval('public.course_assignments_assignment_id_seq'::regclass);


--
-- TOC entry 4912 (class 2604 OID 74468)
-- Name: enrollments enrollment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollments ALTER COLUMN enrollment_id SET DEFAULT nextval('public.enrollments_enrollment_id_seq'::regclass);


--
-- TOC entry 4910 (class 2604 OID 74447)
-- Name: payments payment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments ALTER COLUMN payment_id SET DEFAULT nextval('public.payments_payment_id_seq'::regclass);


--
-- TOC entry 4915 (class 2604 OID 74520)
-- Name: ta_assignments ta_assignment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ta_assignments ALTER COLUMN ta_assignment_id SET DEFAULT nextval('public.ta_assignments_ta_assignment_id_seq'::regclass);


--
-- TOC entry 4905 (class 2604 OID 74384)
-- Name: teaching_assistants ta_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teaching_assistants ALTER COLUMN ta_id SET DEFAULT nextval('public.teaching_assistants_ta_id_seq'::regclass);


--
-- TOC entry 4917 (class 2604 OID 82491)
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- TOC entry 5130 (class 0 OID 74492)
-- Dependencies: 229
-- Data for Name: course_assignments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.course_assignments (assignment_id, course_code, staff_id, academic_year, semester) FROM stdin;
1	CPEN 101	UG830142	2025/2026	1
2	CPEN 102	UG194823	2025/2026	2
3	CPEN 201	UG502914	2025/2026	1
4	CPEN 202	UG371058	2025/2026	2
5	CPEN 203	UG629481	2025/2026	1
6	CPEN 204	UG418305	2025/2026	2
7	CPEN 206	UG904127	2025/2026	1
8	CPEN 301	UG157392	2025/2026	1
9	CPEN 302	UG830142	2025/2026	2
10	CPEN 303	UG194823	2025/2026	1
11	CPEN 304	UG502914	2025/2026	2
12	CPEN 305	UG371058	2025/2026	1
13	CPEN 306	UG629481	2025/2026	2
14	CPEN 308	UG418305	2025/2026	2
15	CPEN 312	UG904127	2025/2026	1
16	CPEN 400	UG157392	2025/2026	1
17	CPEN 401	UG830142	2025/2026	1
18	CPEN 402	UG194823	2025/2026	2
19	CPEN 404	UG502914	2025/2026	1
20	CPEN 422	UG371058	2025/2026	2
\.


--
-- TOC entry 5124 (class 0 OID 74421)
-- Dependencies: 223
-- Data for Name: courses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.courses (course_code, course_name, credits, level, is_graduation_requirement, created_at) FROM stdin;
CPEN 101	Engineering Progress	1	100	t	2026-07-22 21:00:50.227487+00
CPEN 102	Introduction to Software Engineering	3	100	t	2026-07-22 21:00:50.227487+00
CPEN 201	C++ Programming	3	200	t	2026-07-22 21:00:50.227487+00
CPEN 202	Digital Circuits Design	3	200	t	2026-07-22 21:00:50.227487+00
CPEN 203	Digital Computer Fundamentals	3	200	t	2026-07-22 21:00:50.227487+00
CPEN 204	Data Structures and Algorithms	3	200	t	2026-07-22 21:00:50.227487+00
CPEN 206	Linear Circuits	3	200	t	2026-07-22 21:00:50.227487+00
CPEN 301	Object Oriented Data Structures	3	300	t	2026-07-22 21:00:50.227487+00
CPEN 302	Computer Architecture	3	300	t	2026-07-22 21:00:50.227487+00
CPEN 303	Embedded Systems	3	300	t	2026-07-22 21:00:50.227487+00
CPEN 304	Digital Signal Processing	3	300	t	2026-07-22 21:00:50.227487+00
CPEN 305	Artificial Intelligence	3	300	t	2026-07-22 21:00:50.227487+00
CPEN 306	Operating Systems	3	300	t	2026-07-22 21:00:50.227487+00
CPEN 307	System Programming	3	300	t	2026-07-22 21:00:50.227487+00
CPEN 308	Software Engineering	3	300	t	2026-07-22 21:00:50.227487+00
CPEN 309	Programming Language Fundamentals	3	300	f	2026-07-22 21:00:50.227487+00
CPEN 312	Web Engineering	3	300	t	2026-07-22 21:00:50.227487+00
CPEN 314	Industrial Internship	1	300	t	2026-07-22 21:00:50.227487+00
CPEN 400	Project	3	400	t	2026-07-22 21:00:50.227487+00
CPEN 401	Control Systems Analysis and Design	3	400	t	2026-07-22 21:00:50.227487+00
CPEN 402	Advanced Computer Architecture	3	400	t	2026-07-22 21:00:50.227487+00
CPEN 403	Computer Graphics	3	400	f	2026-07-22 21:00:50.227487+00
CPEN 404	Computer Networks and Security	3	400	t	2026-07-22 21:00:50.227487+00
CPEN 405	VLSI Design	3	400	f	2026-07-22 21:00:50.227487+00
CPEN 406	Neural Networks and Fuzzy Logic	3	400	f	2026-07-22 21:00:50.227487+00
CPEN 407	Software Engineering II	3	400	f	2026-07-22 21:00:50.227487+00
CPEN 408	Human-Computer Interface	3	400	f	2026-07-22 21:00:50.227487+00
CPEN 409	Computer Systems Security	3	400	f	2026-07-22 21:00:50.227487+00
CPEN 411	Distributed Systems	3	400	f	2026-07-22 21:00:50.227487+00
CPEN 412	Wireless Communication and Systems	3	400	f	2026-07-22 21:00:50.227487+00
CPEN 413	Microprocessor Systems	3	400	f	2026-07-22 21:00:50.227487+00
CPEN 414	DSP Systems Design	3	400	f	2026-07-22 21:00:50.227487+00
CPEN 422	Mobile Computing	3	400	t	2026-07-22 21:00:50.227487+00
\.


--
-- TOC entry 5128 (class 0 OID 74465)
-- Dependencies: 227
-- Data for Name: enrollments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.enrollments (enrollment_id, student_id, course_code, academic_year, semester, grade, enrolled_at) FROM stdin;
1	24809570	CPEN 101	2025/2026	1	A	2026-01-10 09:00:00+00
2	24717889	CPEN 101	2025/2026	1	B+	2026-01-10 09:15:00+00
3	24865179	CPEN 102	2025/2026	2	A	2026-01-11 10:00:00+00
4	24205907	CPEN 102	2025/2026	2	B	2026-01-11 10:30:00+00
5	24271339	CPEN 101	2025/2026	1	C+	2026-01-12 11:00:00+00
6	22375367	CPEN 201	2025/2026	1	A	2026-01-12 11:30:00+00
7	22397756	CPEN 202	2025/2026	2	B+	2026-01-13 08:30:00+00
8	22369321	CPEN 203	2025/2026	1	A	2026-01-13 09:00:00+00
9	22339520	CPEN 204	2025/2026	2	B	2026-01-14 14:00:00+00
10	22333597	CPEN 206	2025/2026	1	C	2026-01-14 14:30:00+00
11	22310922	CPEN 301	2025/2026	1	A	2026-01-15 10:00:00+00
12	22161733	CPEN 302	2025/2026	2	B+	2026-01-15 10:30:00+00
13	22551989	CPEN 303	2025/2026	1	A	2026-01-16 12:00:00+00
14	22585100	CPEN 304	2025/2026	2	B	2026-01-16 12:30:00+00
15	22102260	CPEN 308	2025/2026	2	A	2026-01-17 09:15:00+00
16	21678478	CPEN 400	2025/2026	1	A	2026-01-17 09:45:00+00
17	21141832	CPEN 401	2025/2026	1	B+	2026-01-18 11:10:00+00
18	21448321	CPEN 402	2025/2026	2	A	2026-01-18 11:40:00+00
19	21517821	CPEN 404	2025/2026	1	B	2026-01-19 15:00:00+00
20	21462479	CPEN 422	2025/2026	2	A	2026-01-19 15:30:00+00
\.


--
-- TOC entry 5120 (class 0 OID 74362)
-- Dependencies: 219
-- Data for Name: lecturers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.lecturers (staff_id, title_status, surname, other_names, sex, date_of_birth, email, phone_number, citizenship, created_at, is_hod) FROM stdin;
UG194823	Professor	Mills	Godfrey Augustus	M	1965-11-27	gmills@ug.edu.gh	+233278196001	Ghanaian	2026-07-22 21:00:50.227487+00	f
UG502914	Dr	Osei	Gifty Buah	F	1988-06-21	gbuah@ug.edu.gh	+233548908386	Ghanaian	2026-07-22 21:00:50.227487+00	f
UG371058	Dr	Assiamah	John	M	1964-06-27	jassiamah@ug.edu.gh	+233209402654	Ghanaian	2026-07-22 21:00:50.227487+00	f
UG629481	Dr	Sowah	Nii Longdon	M	1974-07-17	nlsowah@ug.edu.gh	+233545116155	Ghanaian	2026-07-22 21:00:50.227487+00	f
UG418305	Dr	Aboagye	Isaac Adjaye	M	1967-07-30	iaaboagye@ug.edu.gh	+233550781618	Ghanaian	2026-07-22 21:00:50.227487+00	f
UG904127	Dr	Ansah	Margaret Richardson	F	1994-09-02	marichardson@ug.edu.gh	+233579593103	Ghanaian	2026-07-22 21:00:50.227487+00	f
UG157392	Dr	Okae	Percy	M	1964-08-25	pokae@ug.edu.gh	+233551316475	Ghanaian	2026-07-22 21:00:50.227487+00	f
UG830142	Professor	Sowah	Robert Adjetey	M	1976-03-06	rasowah@ug.edu.gh	+233271043321	Ghanaian	2026-07-22 21:00:50.227487+00	t
\.


--
-- TOC entry 5126 (class 0 OID 74444)
-- Dependencies: 225
-- Data for Name: payments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payments (payment_id, student_id, payment_reference, amount_paid, payment_type, payment_date) FROM stdin;
1	24809570	PAY-2026-0001-UG	1500.00	Facility	2026-01-10 09:15:00+00
2	24717889	PAY-2026-0002-UG	150.00	Departmental Dues	2026-01-11 10:30:00+00
3	24865179	PAY-2026-0003-UG	200.00	Other	2026-01-12 14:20:00+00
4	24205907	PAY-2026-0004-UG	1500.00	Facility	2026-01-15 11:05:00+00
5	24271339	PAY-2026-0005-UG	150.00	Departmental Dues	2026-01-16 16:45:00+00
6	22375367	PAY-2026-0006-UG	1800.00	Facility	2026-01-18 08:30:00+00
7	22397756	PAY-2026-0007-UG	150.00	Departmental Dues	2026-01-20 12:10:00+00
8	22369321	PAY-2026-0008-UG	350.00	Other	2026-01-22 13:50:00+00
9	22339520	PAY-2026-0009-UG	1800.00	Facility	2026-01-25 09:00:00+00
10	22333597	PAY-2026-0010-UG	150.00	Departmental Dues	2026-01-28 15:25:00+00
11	22310922	PAY-2026-0011-UG	2100.00	Facility	2026-02-01 10:15:00+00
12	22161733	PAY-2026-0012-UG	150.00	Departmental Dues	2026-02-03 11:40:00+00
13	22551989	PAY-2026-0013-UG	500.00	Other	2026-02-05 14:05:00+00
14	22585100	PAY-2026-0014-UG	2100.00	Facility	2026-02-07 08:50:00+00
15	22102260	PAY-2026-0015-UG	150.00	Departmental Dues	2026-02-10 16:10:00+00
16	21678478	PAY-2026-0016-UG	2500.00	Facility	2026-02-12 09:30:00+00
17	21141832	PAY-2026-0017-UG	150.00	Departmental Dues	2026-02-14 13:20:00+00
18	21448321	PAY-2026-0018-UG	400.00	Other	2026-02-15 15:00:00+00
19	21517821	PAY-2026-0019-UG	2500.00	Facility	2026-02-18 10:45:00+00
20	21462479	PAY-2026-0020-UG	150.00	Departmental Dues	2026-02-20 12:00:00+00
\.


--
-- TOC entry 5123 (class 0 OID 74402)
-- Dependencies: 222
-- Data for Name: students; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.students (student_id, surname, other_names, sex, date_of_birth, level, email, phone_number, citizenship, created_at) FROM stdin;
24809570	Osei Asante	Emmanuel Nana Kwame	M	2010-10-01	100	enkoseiasante@st.ug.edu.gh	+233819600133	Ghanaian	2026-07-22 21:00:50.227487+00
24717889	Antwi	Fiifi	M	2008-02-13	100	fantwi@st.ug.edu.gh	+233402654235	Ghanaian	2026-07-22 21:00:50.227487+00
24865179	Adjei	Isaac Nathaniel	M	2010-04-23	100	inadjei@st.ug.edu.gh	+233781618495	Ghanaian	2026-07-22 21:00:50.227487+00
24205907	Boateng	Nana Kwame Samuel	M	2010-11-21	100	nksboateng@st.ug.edu.gh	+233647525534	Ghanaian	2026-07-22 21:00:50.227487+00
24271339	Tetteh	Kwesi	M	2009-07-09	100	ktetteh@st.ug.edu.gh	+233764835030	Ghanaian	2026-07-22 21:00:50.227487+00
24514850	Darko	Nii Ayi Michael	M	2009-10-13	100	namdarko@st.ug.edu.gh	+233724238849	Ghanaian	2026-07-22 21:00:50.227487+00
24214975	Acheampong Mensah	Yaa Rachel	F	2010-05-18	100	yracheampongmensah@st.ug.edu.gh	+233226916697	Ghanaian	2026-07-22 21:00:50.227487+00
24887352	Ankrah	Kwabena	M	2010-03-17	100	kankrah@st.ug.edu.gh	+233451462704	Ghanaian	2026-07-22 21:00:50.227487+00
24738551	Ntim	Samuel	M	2009-01-04	100	sntim@st.ug.edu.gh	+233325288095	Ghanaian	2026-07-22 21:00:50.227487+00
24694916	Osei Kufuor	Grace	F	2008-05-17	100	goseikufuor@st.ug.edu.gh	+233117182278	Ghanaian	2026-07-22 21:00:50.227487+00
22375367	Osei-Safo	Afia Beaa	F	2008-01-10	200	aboseisafo@st.ug.edu.gh	+233794026542	Ghanaian	2026-07-22 21:00:50.227487+00
22397756	Agbemavi	Ryan	M	2006-04-22	200	ragbemavi@st.ug.edu.gh	+233116155940	Ghanaian	2026-07-22 21:00:50.227487+00
22369321	Agormeda	Nathaniel Tetteh	M	2008-08-14	200	ntagormeda@st.ug.edu.gh	+233161849593	Ghanaian	2026-07-22 21:00:50.227487+00
22339520	Amprofi	Yaa Obeng	F	2006-02-01	200	yoamprofi@st.ug.edu.gh	+233534192832	Ghanaian	2026-07-22 21:00:50.227487+00
22333597	Asante	Esme Lilian	F	2006-08-24	200	elasante@st.ug.edu.gh	+233483503056	Ghanaian	2026-07-22 21:00:50.227487+00
22268986	Asante	Gabriel Kwaku	M	2007-11-25	200	gkasante@st.ug.edu.gh	+233395376724	Ghanaian	2026-07-22 21:00:50.227487+00
22381577	Botchway	Daniel	M	2008-04-07	200	dbotchway@st.ug.edu.gh	+233884969653	Ghanaian	2026-07-22 21:00:50.227487+00
22315830	Assibey-Yeboah	Brian	M	2006-02-02	200	bassibeyyeboah@st.ug.edu.gh	+233710122691	Ghanaian	2026-07-22 21:00:50.227487+00
22388189	Mensah	Caleb	M	2006-09-17	200	cmensah@st.ug.edu.gh	+233978480184	Ghanaian	2026-07-22 21:00:50.227487+00
22300896	Doe	Collins Kweku	M	2008-09-03	200	ckdoe@st.ug.edu.gh	+233570154303	Ghanaian	2026-07-22 21:00:50.227487+00
22382302	Ankrah	Edward Kakra	M	2009-07-19	200	ekankrah@st.ug.edu.gh	+233150983930	Ghanaian	2026-07-22 21:00:50.227487+00
22370498	Nartey	Ethan Edric Kweku	M	2006-09-15	200	eeknartey@st.ug.edu.gh	+233656670106	Ghanaian	2026-07-22 21:00:50.227487+00
22382425	Sarkodie Yeboah	Gilbert Akwasi	M	2005-11-26	200	gasarkodieyeboah@st.ug.edu.gh	+233333872624	Ghanaian	2026-07-22 21:00:50.227487+00
22398562	Amankwah	Joseph	M	2007-03-11	200	jamankwah@st.ug.edu.gh	+233773602606	Ghanaian	2026-07-22 21:00:50.227487+00
22385323	Addo	Jude Gyampoh	M	2008-10-25	200	jgaddo@st.ug.edu.gh	+233009788208	Ghanaian	2026-07-22 21:00:50.227487+00
22407837	Quartey	Kingsley Caldicock	M	2006-10-10	200	kcquartey@st.ug.edu.gh	+233838425135	Ghanaian	2026-07-22 21:00:50.227487+00
22412615	Boateng Oware-Tano	Kofi	M	2007-12-04	200	kboatengowaretano@st.ug.edu.gh	+233784980841	Ghanaian	2026-07-22 21:00:50.227487+00
22411009	Aninkorah Barimah	Kwaku	M	2008-07-07	200	kaninkorahbarimah@st.ug.edu.gh	+233118244935	Ghanaian	2026-07-22 21:00:50.227487+00
22310922	Baffour	Comfort	F	2004-06-01	300	cbaffour@st.ug.edu.gh	+233465787133	Ghanaian	2026-07-22 21:00:50.227487+00
22161733	Boateng	Kwame	M	2004-09-05	300	kboateng@st.ug.edu.gh	+233310518347	Ghanaian	2026-07-22 21:00:50.227487+00
22551989	Darko Ankrah	Elorm Naa Dede	F	2004-04-07	300	enddarkoankrah@st.ug.edu.gh	+233566701065	Ghanaian	2026-07-22 21:00:50.227487+00
22585100	Antwi	Kwaku	M	2004-03-14	300	kantwi@st.ug.edu.gh	+233317810801	Ghanaian	2026-07-22 21:00:50.227487+00
22102260	Kufuor Amoah	Naa Adjeley	F	2005-04-02	300	nakufuoramoah@st.ug.edu.gh	+233647468723	Ghanaian	2026-07-22 21:00:50.227487+00
22627276	Mensah	Yaw	M	2006-04-13	300	ymensah@st.ug.edu.gh	+233820812191	Ghanaian	2026-07-22 21:00:50.227487+00
22141672	Osei	Nii Ayi	M	2006-12-11	300	naosei@st.ug.edu.gh	+233916998543	Ghanaian	2026-07-22 21:00:50.227487+00
22888387	Sarpong	Kwaku Samuel	M	2006-05-05	300	kssarpong@st.ug.edu.gh	+233107991183	Ghanaian	2026-07-22 21:00:50.227487+00
22559469	Yeboah	Afia	F	2005-02-04	300	ayeboah@st.ug.edu.gh	+233849808412	Ghanaian	2026-07-22 21:00:50.227487+00
22820892	Ofori	Nathaniel Nana Yaw	M	2004-06-25	300	nnyofori@st.ug.edu.gh	+233487401640	Ghanaian	2026-07-22 21:00:50.227487+00
21678478	Appiah	Emmanuel	M	2005-09-05	400	eappiah@st.ug.edu.gh	+233680112805	Ghanaian	2026-07-22 21:00:50.227487+00
21141832	Kufuor	Grace Priscilla	F	2003-03-26	400	gpkufuor@st.ug.edu.gh	+233533158692	Ghanaian	2026-07-22 21:00:50.227487+00
21448321	Appiah	Kwame	M	2003-08-12	400	kappiah@st.ug.edu.gh	+233634216073	Ghanaian	2026-07-22 21:00:50.227487+00
21517821	Osei Darko	Afia	F	2003-02-09	400	aoseidarko@st.ug.edu.gh	+233541458685	Ghanaian	2026-07-22 21:00:50.227487+00
21462479	Mensah Antwi	Emmanuel	M	2003-12-14	400	emensahantwi@st.ug.edu.gh	+233569816934	Ghanaian	2026-07-22 21:00:50.227487+00
21877991	Ankrah	Fiifi	M	2005-05-22	400	fankrah@st.ug.edu.gh	+233356159514	Ghanaian	2026-07-22 21:00:50.227487+00
21797229	Agyeman	Grace Comfort	F	2004-04-14	400	gcagyeman@st.ug.edu.gh	+233629946804	Ghanaian	2026-07-22 21:00:50.227487+00
21596171	Ankrah	Sedinam	F	2003-04-05	400	sankrah@st.ug.edu.gh	+233214895134	Ghanaian	2026-07-22 21:00:50.227487+00
21577538	Sackey	Selorm Nathaniel	M	2003-07-08	400	snsackey@st.ug.edu.gh	+233693676320	Ghanaian	2026-07-22 21:00:50.227487+00
21989545	Sarpong Osei	Elikem	M	2005-12-17	400	esarpongosei@st.ug.edu.gh	+233172788957	Ghanaian	2026-07-22 21:00:50.227487+00
\.


--
-- TOC entry 5132 (class 0 OID 74517)
-- Dependencies: 231
-- Data for Name: ta_assignments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ta_assignments (ta_assignment_id, assignment_id, ta_id, assigned_at) FROM stdin;
1	1	1	2026-01-15 08:00:00+00
2	2	2	2026-01-15 08:30:00+00
3	3	3	2026-01-15 09:00:00+00
4	4	4	2026-01-15 09:30:00+00
5	5	5	2026-01-16 10:00:00+00
6	6	6	2026-01-16 10:30:00+00
7	7	7	2026-01-16 11:00:00+00
8	8	8	2026-01-16 11:30:00+00
9	9	1	2026-01-17 08:00:00+00
10	10	2	2026-01-17 08:30:00+00
11	11	3	2026-01-17 09:00:00+00
12	12	4	2026-01-17 09:30:00+00
13	13	5	2026-01-18 10:00:00+00
14	14	6	2026-01-18 10:30:00+00
15	15	7	2026-01-18 11:00:00+00
16	16	8	2026-01-18 11:30:00+00
17	17	1	2026-01-19 08:00:00+00
18	18	2	2026-01-19 08:30:00+00
19	19	3	2026-01-19 09:00:00+00
20	20	4	2026-01-19 09:30:00+00
\.


--
-- TOC entry 5122 (class 0 OID 74381)
-- Dependencies: 221
-- Data for Name: teaching_assistants; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.teaching_assistants (ta_id, nss_id, surname, other_names, sex, date_of_birth, email, phone_number, citizenship, created_at) FROM stdin;
1	NSSEEE38570826	Mensah	Yaw Aboagye	M	2003-09-09	yaw.mensah38@ug.edu.gh	+233557357143	Ghanaian	2026-07-22 21:00:50.227487+00
2	NSSGCC17853724	Addo	Akosua Boakye	F	2002-09-02	akosua.addo91@ug.edu.gh	+233576631674	Ghanaian	2026-07-22 21:00:50.227487+00
3	NSSGCC19546626	Oppong	Kwame Asare	M	2003-03-10	kwame.oppong19@ug.edu.gh	+233206073815	Ghanaian	2026-07-22 21:00:50.227487+00
4	NSSCPN55049225	Frimpong	Abena Osei	F	2003-03-19	abena.frimpong33@ug.edu.gh	+233551265972	Ghanaian	2026-07-22 21:00:50.227487+00
5	NSSCSC84280125	Darko	Emmanuel Aboagye	M	2002-02-02	emmanuel.darko83@ug.edu.gh	+233558719972	Ghanaian	2026-07-22 21:00:50.227487+00
6	NSSGCC38721224	Asante	Jessica Boakye	F	2002-12-12	jessica.asante58@ug.edu.gh	+233240885703	Ghanaian	2026-07-22 21:00:50.227487+00
7	NSSENG51424726	Osei	Samuel Asare	M	2003-03-12	samuel.osei24@ug.edu.gh	+233505314200	Ghanaian	2026-07-22 21:00:50.227487+00
8	NSSCSC97905324	Amankwah	Akorfa Osei	F	2003-04-28	akorfa.amankwah94@ug.edu.gh	+233548985502	Ghanaian	2026-07-22 21:00:50.227487+00
\.


--
-- TOC entry 5134 (class 0 OID 82488)
-- Dependencies: 233
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (user_id, email, password_hash, role, student_id, staff_id, ta_id, created_at) FROM stdin;
12	esarpongosei@st.ug.edu.gh	12345	STUDENT	21989545	\N	\N	2026-08-04 12:49:25.843487+00
13	snsackey@st.ug.edu.gh	67890	STUDENT	21577538	\N	\N	2026-08-04 13:50:30.767079+00
14	cbaffour@st.ug.edu.gh	54321	STUDENT	22310922	\N	\N	2026-08-04 23:43:14.274084+00
15	rasowah@ug.edu.gh	hod1	HOD	\N	UG830142	\N	2026-08-05 00:50:31.563415+00
16	gmills@ug.edu.gh	2222	LECTURER	\N	UG194823	\N	2026-08-05 00:52:13.306222+00
17	kwame.oppong19@ug.edu.gh	4444	TA	\N	\N	3	2026-08-07 03:19:23.695845+00
18	akosua.addo91@ug.edu.gh	3333	TA	\N	\N	2	2026-08-07 03:24:59.533836+00
\.


--
-- TOC entry 5146 (class 0 OID 0)
-- Dependencies: 228
-- Name: course_assignments_assignment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.course_assignments_assignment_id_seq', 20, true);


--
-- TOC entry 5147 (class 0 OID 0)
-- Dependencies: 226
-- Name: enrollments_enrollment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.enrollments_enrollment_id_seq', 20, true);


--
-- TOC entry 5148 (class 0 OID 0)
-- Dependencies: 224
-- Name: payments_payment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payments_payment_id_seq', 20, true);


--
-- TOC entry 5149 (class 0 OID 0)
-- Dependencies: 230
-- Name: ta_assignments_ta_assignment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ta_assignments_ta_assignment_id_seq', 20, true);


--
-- TOC entry 5150 (class 0 OID 0)
-- Dependencies: 220
-- Name: teaching_assistants_ta_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.teaching_assistants_ta_id_seq', 8, true);


--
-- TOC entry 5151 (class 0 OID 0)
-- Dependencies: 232
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_user_id_seq', 18, true);


--
-- TOC entry 4952 (class 2606 OID 74503)
-- Name: course_assignments course_assignments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course_assignments
    ADD CONSTRAINT course_assignments_pkey PRIMARY KEY (assignment_id);


--
-- TOC entry 4942 (class 2606 OID 74434)
-- Name: courses courses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.courses
    ADD CONSTRAINT courses_pkey PRIMARY KEY (course_code);


--
-- TOC entry 4948 (class 2606 OID 74478)
-- Name: enrollments enrollments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollments
    ADD CONSTRAINT enrollments_pkey PRIMARY KEY (enrollment_id);


--
-- TOC entry 4927 (class 2606 OID 74379)
-- Name: lecturers lecturers_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.lecturers
    ADD CONSTRAINT lecturers_email_key UNIQUE (email);


--
-- TOC entry 4929 (class 2606 OID 74377)
-- Name: lecturers lecturers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.lecturers
    ADD CONSTRAINT lecturers_pkey PRIMARY KEY (staff_id);


--
-- TOC entry 4944 (class 2606 OID 74458)
-- Name: payments payments_payment_reference_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_payment_reference_key UNIQUE (payment_reference);


--
-- TOC entry 4946 (class 2606 OID 74456)
-- Name: payments payments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_pkey PRIMARY KEY (payment_id);


--
-- TOC entry 4938 (class 2606 OID 74420)
-- Name: students students_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.students
    ADD CONSTRAINT students_email_key UNIQUE (email);


--
-- TOC entry 4940 (class 2606 OID 74418)
-- Name: students students_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.students
    ADD CONSTRAINT students_pkey PRIMARY KEY (student_id);


--
-- TOC entry 4956 (class 2606 OID 74526)
-- Name: ta_assignments ta_assignments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ta_assignments
    ADD CONSTRAINT ta_assignments_pkey PRIMARY KEY (ta_assignment_id);


--
-- TOC entry 4932 (class 2606 OID 74401)
-- Name: teaching_assistants teaching_assistants_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teaching_assistants
    ADD CONSTRAINT teaching_assistants_email_key UNIQUE (email);


--
-- TOC entry 4934 (class 2606 OID 74399)
-- Name: teaching_assistants teaching_assistants_nss_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teaching_assistants
    ADD CONSTRAINT teaching_assistants_nss_id_key UNIQUE (nss_id);


--
-- TOC entry 4936 (class 2606 OID 74397)
-- Name: teaching_assistants teaching_assistants_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teaching_assistants
    ADD CONSTRAINT teaching_assistants_pkey PRIMARY KEY (ta_id);


--
-- TOC entry 4954 (class 2606 OID 74505)
-- Name: course_assignments unique_course_lecturer_term; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course_assignments
    ADD CONSTRAINT unique_course_lecturer_term UNIQUE (course_code, staff_id, academic_year, semester);


--
-- TOC entry 4950 (class 2606 OID 74480)
-- Name: enrollments unique_student_course_term; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollments
    ADD CONSTRAINT unique_student_course_term UNIQUE (student_id, course_code, academic_year, semester);


--
-- TOC entry 4958 (class 2606 OID 74528)
-- Name: ta_assignments unique_ta_per_course_lecturer; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ta_assignments
    ADD CONSTRAINT unique_ta_per_course_lecturer UNIQUE (assignment_id, ta_id);


--
-- TOC entry 4960 (class 2606 OID 82502)
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- TOC entry 4962 (class 2606 OID 82500)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- TOC entry 4930 (class 1259 OID 82477)
-- Name: single_hod_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX single_hod_idx ON public.lecturers USING btree (is_hod) WHERE (is_hod = true);


--
-- TOC entry 4966 (class 2606 OID 74506)
-- Name: course_assignments fk_assignment_course; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course_assignments
    ADD CONSTRAINT fk_assignment_course FOREIGN KEY (course_code) REFERENCES public.courses(course_code) ON DELETE CASCADE;


--
-- TOC entry 4967 (class 2606 OID 74511)
-- Name: course_assignments fk_assignment_lecturer; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course_assignments
    ADD CONSTRAINT fk_assignment_lecturer FOREIGN KEY (staff_id) REFERENCES public.lecturers(staff_id) ON DELETE CASCADE;


--
-- TOC entry 4964 (class 2606 OID 74486)
-- Name: enrollments fk_enrollment_course; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollments
    ADD CONSTRAINT fk_enrollment_course FOREIGN KEY (course_code) REFERENCES public.courses(course_code) ON DELETE RESTRICT;


--
-- TOC entry 4965 (class 2606 OID 74481)
-- Name: enrollments fk_enrollment_student; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollments
    ADD CONSTRAINT fk_enrollment_student FOREIGN KEY (student_id) REFERENCES public.students(student_id) ON DELETE CASCADE;


--
-- TOC entry 4963 (class 2606 OID 74459)
-- Name: payments fk_student_payment; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT fk_student_payment FOREIGN KEY (student_id) REFERENCES public.students(student_id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- TOC entry 4968 (class 2606 OID 74529)
-- Name: ta_assignments fk_ta_assignment_course_lecturer; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ta_assignments
    ADD CONSTRAINT fk_ta_assignment_course_lecturer FOREIGN KEY (assignment_id) REFERENCES public.course_assignments(assignment_id) ON DELETE CASCADE;


--
-- TOC entry 4969 (class 2606 OID 74534)
-- Name: ta_assignments fk_ta_assignment_ta; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ta_assignments
    ADD CONSTRAINT fk_ta_assignment_ta FOREIGN KEY (ta_id) REFERENCES public.teaching_assistants(ta_id) ON DELETE CASCADE;


--
-- TOC entry 4970 (class 2606 OID 82508)
-- Name: users users_staff_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_staff_id_fkey FOREIGN KEY (staff_id) REFERENCES public.lecturers(staff_id) ON DELETE CASCADE;


--
-- TOC entry 4971 (class 2606 OID 82503)
-- Name: users users_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.students(student_id) ON DELETE CASCADE;


--
-- TOC entry 4972 (class 2606 OID 82513)
-- Name: users users_ta_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_ta_id_fkey FOREIGN KEY (ta_id) REFERENCES public.teaching_assistants(ta_id) ON DELETE CASCADE;


-- Completed on 2026-08-07 07:16:54

--
-- PostgreSQL database dump complete
--

\unrestrict hlTQFNYT37Pc1Q4KlRocKsrB1ODjoYkdZeb50NZQteacGb30MzAF2XelvmIjXTc

