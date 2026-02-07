--
-- PostgreSQL database dump
--

-- Dumped from database version 15.8
-- Dumped by pg_dump version 15.8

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

DROP DATABASE m_dubinina;
--
-- Name: m_dubinina; Type: DATABASE; Schema: -; Owner: postgres
--

CREATE DATABASE m_dubinina ENCODING = 'UTF8';


ALTER DATABASE m_dubinina OWNER TO postgres;

\connect m_dubinina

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
-- Name: btree_gist; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS btree_gist WITH SCHEMA public;


--
-- Name: EXTENSION btree_gist; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION btree_gist IS 'support for indexing common datatypes in GiST';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: bookings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bookings (
    id integer NOT NULL,
    customer_id integer NOT NULL,
    table_id integer NOT NULL,
    restaurant_id integer NOT NULL,
    start_time timestamp without time zone NOT NULL,
    end_time timestamp without time zone NOT NULL
);


ALTER TABLE public.bookings OWNER TO postgres;

--
-- Name: TABLE bookings; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.bookings IS 'Бронирования';


--
-- Name: COLUMN bookings.id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.bookings.id IS 'Идентификатор бронирования';


--
-- Name: COLUMN bookings.customer_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.bookings.customer_id IS 'Идентификатор клиента';


--
-- Name: COLUMN bookings.table_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.bookings.table_id IS 'Идентификатор стола';


--
-- Name: COLUMN bookings.restaurant_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.bookings.restaurant_id IS 'Идентификатор ресторана';


--
-- Name: COLUMN bookings.start_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.bookings.start_time IS 'Начало бронирования';


--
-- Name: COLUMN bookings.end_time; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.bookings.end_time IS 'Конец бронирования';


--
-- Name: bookings_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.bookings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.bookings_id_seq OWNER TO postgres;

--
-- Name: bookings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.bookings_id_seq OWNED BY public.bookings.id;


--
-- Name: customers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customers (
    customer_id integer NOT NULL,
    name character varying(100) NOT NULL,
    email character varying(100) NOT NULL,
    phone character varying(20) NOT NULL,
    registration_date date DEFAULT CURRENT_DATE NOT NULL
);


ALTER TABLE public.customers OWNER TO postgres;

--
-- Name: TABLE customers; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.customers IS 'Клиенты';


--
-- Name: COLUMN customers.customer_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.customers.customer_id IS 'Идентификатор клиента';


--
-- Name: COLUMN customers.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.customers.name IS 'Имя клиента';


--
-- Name: COLUMN customers.email; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.customers.email IS 'Почта клиента';


--
-- Name: COLUMN customers.phone; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.customers.phone IS 'Телефон клиента';


--
-- Name: COLUMN customers.registration_date; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.customers.registration_date IS 'Дата регистрации клиента';


--
-- Name: customers_customer_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.customers_customer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.customers_customer_id_seq OWNER TO postgres;

--
-- Name: customers_customer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.customers_customer_id_seq OWNED BY public.customers.customer_id;


--
-- Name: dishes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dishes (
    dish_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    price numeric(10,2) NOT NULL,
    category character varying(50) NOT NULL,
    CONSTRAINT dishes_price_check CHECK ((price >= (0)::numeric))
);


ALTER TABLE public.dishes OWNER TO postgres;

--
-- Name: TABLE dishes; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.dishes IS 'Блюда';


--
-- Name: COLUMN dishes.dish_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.dishes.dish_id IS 'Идентификатор блюда';


--
-- Name: COLUMN dishes.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.dishes.name IS 'Название блюда';


--
-- Name: COLUMN dishes.description; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.dishes.description IS 'Описание блюда';


--
-- Name: COLUMN dishes.price; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.dishes.price IS 'Стоимость блюда';


--
-- Name: COLUMN dishes.category; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.dishes.category IS 'Категория';


--
-- Name: dishes_dish_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dishes_dish_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.dishes_dish_id_seq OWNER TO postgres;

--
-- Name: dishes_dish_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dishes_dish_id_seq OWNED BY public.dishes.dish_id;


--
-- Name: order_details; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_details (
    order_detail_id integer NOT NULL,
    order_id integer NOT NULL,
    dish_id integer NOT NULL,
    quantity integer NOT NULL,
    CONSTRAINT order_details_quantity_check CHECK ((quantity > 0))
);


ALTER TABLE public.order_details OWNER TO postgres;

--
-- Name: TABLE order_details; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.order_details IS 'Детали заказа';


--
-- Name: COLUMN order_details.order_detail_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.order_details.order_detail_id IS 'Идентификатор деталей заказа';


--
-- Name: COLUMN order_details.order_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.order_details.order_id IS 'Идентификатор заказа';


--
-- Name: COLUMN order_details.dish_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.order_details.dish_id IS 'Идентификатор блюда';


--
-- Name: COLUMN order_details.quantity; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.order_details.quantity IS 'Идентификатор количества данного блюда в заказе';


--
-- Name: order_details_order_detail_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.order_details_order_detail_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.order_details_order_detail_id_seq OWNER TO postgres;

--
-- Name: order_details_order_detail_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.order_details_order_detail_id_seq OWNED BY public.order_details.order_detail_id;


--
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    order_id integer NOT NULL,
    customer_id integer NOT NULL,
    restaurant_id integer NOT NULL,
    order_date timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    total_amount numeric(10,2),
    CONSTRAINT orders_total_amount_check CHECK ((total_amount >= (0)::numeric))
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- Name: TABLE orders; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.orders IS 'Заказы';


--
-- Name: COLUMN orders.order_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.orders.order_id IS 'Идентификатор заказа';


--
-- Name: COLUMN orders.customer_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.orders.customer_id IS 'Идентификатор клиента';


--
-- Name: COLUMN orders.restaurant_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.orders.restaurant_id IS 'Идентификатор ресторана';


--
-- Name: COLUMN orders.order_date; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.orders.order_date IS 'Дата заказа';


--
-- Name: COLUMN orders.total_amount; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.orders.total_amount IS 'Общая стоимость заказа';


--
-- Name: orders_order_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.orders_order_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.orders_order_id_seq OWNER TO postgres;

--
-- Name: orders_order_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.orders_order_id_seq OWNED BY public.orders.order_id;


--
-- Name: restaurant_tables; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.restaurant_tables (
    id integer NOT NULL,
    restaurant_id integer NOT NULL,
    table_id integer NOT NULL,
    seats integer NOT NULL,
    is_available boolean DEFAULT true,
    CONSTRAINT restaurant_tables_seats_check CHECK ((seats > 0))
);


ALTER TABLE public.restaurant_tables OWNER TO postgres;

--
-- Name: TABLE restaurant_tables; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.restaurant_tables IS 'Столы ресторана';


--
-- Name: COLUMN restaurant_tables.restaurant_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.restaurant_tables.restaurant_id IS 'Идентификатор ресторана, к которому принадлежит стол';


--
-- Name: COLUMN restaurant_tables.table_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.restaurant_tables.table_id IS 'Идентификатор стола';


--
-- Name: COLUMN restaurant_tables.seats; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.restaurant_tables.seats IS 'Количество мест за столом';


--
-- Name: COLUMN restaurant_tables.is_available; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.restaurant_tables.is_available IS 'Статус доступности стола';


--
-- Name: restaurant_tables_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.restaurant_tables_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.restaurant_tables_id_seq OWNER TO postgres;

--
-- Name: restaurant_tables_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.restaurant_tables_id_seq OWNED BY public.restaurant_tables.id;


--
-- Name: restaurants; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.restaurants (
    restaurant_id integer NOT NULL,
    name character varying(100) NOT NULL,
    address character varying(255) NOT NULL,
    phone character varying(20) NOT NULL,
    capacity integer,
    CONSTRAINT restaurants_capacity_check CHECK ((capacity > 0))
);


ALTER TABLE public.restaurants OWNER TO postgres;

--
-- Name: TABLE restaurants; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON TABLE public.restaurants IS 'Рестораны';


--
-- Name: COLUMN restaurants.restaurant_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.restaurants.restaurant_id IS 'Идентификатор ресторана';


--
-- Name: COLUMN restaurants.name; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.restaurants.name IS 'Название ресторана';


--
-- Name: COLUMN restaurants.address; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.restaurants.address IS 'Адрес ресторана';


--
-- Name: COLUMN restaurants.phone; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.restaurants.phone IS 'Телефон ресторана';


--
-- Name: COLUMN restaurants.capacity; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.restaurants.capacity IS 'Вместимость ресторана';


--
-- Name: restaurants_restaurant_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.restaurants_restaurant_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.restaurants_restaurant_id_seq OWNER TO postgres;

--
-- Name: restaurants_restaurant_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.restaurants_restaurant_id_seq OWNED BY public.restaurants.restaurant_id;


--
-- Name: bookings id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bookings ALTER COLUMN id SET DEFAULT nextval('public.bookings_id_seq'::regclass);


--
-- Name: customers customer_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers ALTER COLUMN customer_id SET DEFAULT nextval('public.customers_customer_id_seq'::regclass);


--
-- Name: dishes dish_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dishes ALTER COLUMN dish_id SET DEFAULT nextval('public.dishes_dish_id_seq'::regclass);


--
-- Name: order_details order_detail_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_details ALTER COLUMN order_detail_id SET DEFAULT nextval('public.order_details_order_detail_id_seq'::regclass);


--
-- Name: orders order_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders ALTER COLUMN order_id SET DEFAULT nextval('public.orders_order_id_seq'::regclass);


--
-- Name: restaurant_tables id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.restaurant_tables ALTER COLUMN id SET DEFAULT nextval('public.restaurant_tables_id_seq'::regclass);


--
-- Name: restaurants restaurant_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.restaurants ALTER COLUMN restaurant_id SET DEFAULT nextval('public.restaurants_restaurant_id_seq'::regclass);


--
-- Data for Name: bookings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.bookings (id, customer_id, table_id, restaurant_id, start_time, end_time) FROM stdin;
1	1	1	1	2023-01-05 18:00:00	2023-01-05 20:00:00
2	2	2	1	2023-01-06 19:00:00	2023-01-06 21:00:00
3	3	3	2	2023-01-07 20:00:00	2023-01-07 22:00:00
4	4	4	1	2023-01-08 18:30:00	2023-01-08 20:30:00
5	5	1	3	2023-01-09 19:30:00	2023-01-09 21:30:00
6	6	2	4	2023-01-10 18:00:00	2023-01-10 20:00:00
7	7	3	1	2023-01-11 17:00:00	2023-01-11 19:00:00
8	8	1	2	2023-01-12 16:30:00	2023-01-12 18:30:00
9	9	1	4	2023-01-13 20:00:00	2023-01-13 22:00:00
10	10	2	4	2023-01-14 19:00:00	2023-01-14 21:00:00
11	11	3	2	2023-01-15 18:30:00	2023-01-15 20:30:00
12	12	4	1	2023-01-16 19:30:00	2023-01-16 21:30:00
13	13	2	3	2023-01-17 18:00:00	2023-01-17 20:00:00
14	14	1	4	2023-01-18 17:00:00	2023-01-18 19:00:00
15	15	1	2	2023-01-19 16:30:00	2023-01-19 18:30:00
16	16	2	3	2023-01-20 20:00:00	2023-01-20 22:00:00
\.


--
-- Data for Name: customers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customers (customer_id, name, email, phone, registration_date) FROM stdin;
1	Nino Gelashvili	nino.gelashvili@gmail.com	+995 599 123 45 67	2023-01-01
2	David Kapanadze	david.kapanadze@gmail.com	+995 599 234 56 78	2023-01-15
3	Mzia Chkhartishvili	mzia.chkhartishvili@gmail.com	+995 599 345 67 89	2023-01-20
4	Giorgi Bagrationi	giorgi.bagrationi@gmail.com	+995 599 456 78 90	2023-01-25
5	Tamar Mrevlishvili	tamar.mrevlishvili@gmail.com	+995 599 567 89 01	2023-02-01
6	Levan Beridze	levan.beridze@gmail.com	+995 599 678 90 12	2023-02-10
7	Irakli Jgharkava	irakli.jgharkava@gmail.com	+995 599 789 01 23	2023-02-15
8	Ana Bibilashvili	ana.bibilashvili@gmail.com	+995 599 890 12 34	2023-03-01
9	Tato Gogava	tato.gogava@gmail.com	+995 599 901 23 45	2023-03-05
10	Natia Kakhidze	natia.kakhidze@gmail.com	+995 599 012 34 56	2023-03-10
11	Maka Mgaloblishvili	makamg@mail.com	+995 599 123 45 67	2023-04-01
12	Keti Tsnobiladze	keti.tsnobiladze@gmail.com	+995 599 234 56 78	2023-04-05
13	Goga Shalvashvili	goga.shalvashvili@gmail.com	+995 599 345 67 89	2023-04-10
14	Lika Chkhaidze	lika.chkhaidze@gmail.com	+995 599 456 78 90	2023-04-15
15	Sandro Likadze	sandro.likadze@gmail.com	+995 599 567 89 01	2023-05-01
16	Rati Gabrichidze	rati.gabrichidze@gmail.com	+995 599 678 90 12	2023-05-10
\.


--
-- Data for Name: dishes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dishes (dish_id, name, description, price, category) FROM stdin;
1	Khinkali	Traditional Georgian dumplings filled with meat	2.50	Main Dish
2	Khachapuri	Georgian cheese bread, served hot	4.00	Main Dish
3	Pkhali	Vegetable pâté made from spinach or eggplant	3.00	Appetizer
4	Lobio	Bean stew with herbs and spices	4.50	Main Dish
5	Mtsvadi	Grilled pork skewers marinated in spices	6.00	Main Dish
6	Chakapuli	Stewed lamb with herbs and plums	7.50	Main Dish
7	Achma	Cheese-filled pastry, similar to lasagna	5.00	Main Dish
8	Saczvi	Chicken or pork stew with vegetables	8.00	Main Dish
9	Elarji	Cornmeal dish, served with cheese	3.50	Side Dish
10	Ostri	Spicy beef stew with peppers	9.00	Main Dish
11	Badrijani	Eggplant rolls filled with walnut paste	4.00	Appetizer
12	Ajapsandali	Vegetable stew with eggplant and bell peppers	5.50	Main Dish
13	Tatara	Fried potato pancakes	3.00	Side Dish
14	Badridzhani	Stuffed eggplant with spices	4.50	Appetizer
15	Tklapi	Fruit leather made from plums or peaches	2.00	Dessert
16	Gozinaki	Georgian caramelized nuts	2.50	Dessert
17	Khinkali	Traditional Georgian dumplings filled with meat	2.50	Main Dish
18	Khachapuri	Georgian cheese bread, served hot	4.00	Main Dish
19	Pkhali	Vegetable pate made from spinach or eggplant	3.00	Appetizer
20	Lobio	Bean stew with herbs and spices	4.50	Main Dish
21	Mtsvadi	Grilled pork skewers marinated in spices	6.00	Main Dish
22	Chakapuli	Stewed lamb with herbs and plums	7.50	Main Dish
23	Achma	Cheese-filled pastry, similar to lasagna	5.00	Main Dish
24	Saczvi	Chicken or pork stew with vegetables	8.00	Main Dish
25	Elarji	Cornmeal dish, served with cheese	3.50	Side Dish
26	Ostri	Spicy beef stew with peppers	9.00	Main Dish
27	Badrijani	Eggplant rolls filled with walnut paste	4.00	Appetizer
28	Ajapsandali	Vegetable stew with eggplant and bell peppers	5.50	Main Dish
29	Tatara	Fried potato pancakes	3.00	Side Dish
30	Badridzhani	Stuffed eggplant with spices	4.50	Appetizer
31	Tklapi	Fruit leather made from plums or peaches	2.00	Dessert
32	Gozinaki	Georgian caramelized nuts	2.50	Dessert
\.


--
-- Data for Name: order_details; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_details (order_detail_id, order_id, dish_id, quantity) FROM stdin;
1	1	1	4
2	1	3	1
3	2	2	2
4	2	4	1
5	3	3	2
6	3	1	1
7	4	2	1
8	4	5	3
9	5	2	1
10	5	4	2
11	6	1	1
12	6	3	1
13	7	2	2
14	7	4	1
15	8	3	2
16	8	5	1
17	9	1	1
18	9	2	3
19	10	3	2
20	10	4	2
21	11	1	1
22	11	3	1
23	12	2	2
24	12	5	1
25	13	4	1
26	13	3	1
27	14	1	2
28	14	5	1
29	15	4	2
30	15	2	1
31	16	3	1
32	16	4	1
\.


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders (order_id, customer_id, restaurant_id, order_date, total_amount) FROM stdin;
1	1	1	2023-01-05 12:30:00	25.00
2	2	1	2023-01-06 13:00:00	32.50
3	3	2	2023-01-07 14:30:00	45.00
4	4	1	2023-01-08 15:00:00	50.00
5	5	3	2023-01-09 16:30:00	60.00
6	6	2	2023-01-10 18:00:00	40.00
7	7	1	2023-01-11 19:30:00	30.00
8	8	2	2023-01-12 20:00:00	55.00
9	9	3	2023-01-13 21:30:00	70.00
10	10	4	2023-01-14 22:00:00	48.00
11	11	4	2023-02-01 23:00:00	28.50
12	12	2	2023-02-02 11:00:00	36.00
13	13	1	2023-02-03 12:00:00	22.00
14	14	3	2023-02-04 13:00:00	33.00
15	15	5	2023-02-05 14:00:00	75.00
16	16	1	2023-02-06 15:00:00	38.00
17	1	1	2023-01-05 12:30:00	25.00
18	2	1	2023-01-06 13:00:00	32.50
19	3	2	2023-01-07 14:30:00	45.00
20	4	1	2023-01-08 15:00:00	50.00
21	5	3	2023-01-09 16:30:00	60.00
22	6	2	2023-01-10 18:00:00	40.00
23	7	1	2023-01-11 19:30:00	30.00
24	8	2	2023-01-12 20:00:00	55.00
25	9	3	2023-01-13 21:30:00	70.00
26	10	4	2023-01-14 22:00:00	48.00
27	11	4	2023-02-01 23:00:00	28.50
28	12	2	2023-02-02 11:00:00	36.00
29	13	1	2023-02-03 12:00:00	22.00
30	14	3	2023-02-04 13:00:00	33.00
31	15	5	2023-02-05 14:00:00	75.00
32	16	1	2023-02-06 15:00:00	38.00
\.


--
-- Data for Name: restaurant_tables; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.restaurant_tables (id, restaurant_id, table_id, seats, is_available) FROM stdin;
1	1	1	4	t
2	1	2	6	t
3	1	3	2	t
4	1	4	4	t
5	2	5	8	t
6	2	6	4	f
7	2	7	6	t
8	2	8	10	t
9	3	9	5	t
10	3	10	4	t
11	3	11	8	t
12	3	12	12	t
13	4	13	6	t
14	4	14	4	t
15	4	15	2	f
16	5	16	10	t
\.


--
-- Data for Name: restaurants; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.restaurants (restaurant_id, name, address, phone, capacity) FROM stdin;
1	Sakhli	Tbilisi, Chavchavadze ave, 8	+995 32 123 45 67	80
2	Tbilisi Mze	Tbilisi, Rustaveli ave, 12	+995 32 234 56 78	100
3	Georgian House	Batumi, Lech Kaczynski St, 11	+995 41 345 67 89	60
4	Old Tbilisi	Tbilisi, Gamrekeli St, 5	+995 32 456 78 90	70
5	Khinkali & Khachapuri	Kutaisi, Sharabidze St, 20	+995 41 567 89 01	90
6	Kota	Zugdidi, Meskhishvili St, 14	+995 42 678 90 12	50
7	Retro	Rustavi, Shota Rustaveli St, 3	+995 37 789 01 23	30
8	Sabaduri	Telavi, I. Chavchavadze St, 6	+995 35 890 12 34	100
9	Ajara	Batumi, Ninoshvili St, 9	+995 41 901 23 45	80
10	Kukhmi	Mtskheta, Arsukidze St, 4	+995 32 012 34 56	40
11	Puri Gogo	Gori, Rioni St, 18	+995 36 123 45 67	75
12	Chacha Lab	Tbilisi, Abuseridze St, 2	+995 32 234 56 78	55
13	Sakhli 11	Tbilisi, Agmashenebeli ave, 15	+995 32 345 67 89	110
14	Mtkvari	Tbilisi, Mtkvari bank, 7	+995 32 456 78 90	90
15	Alubali	Batumi, Gorgasali St, 22	+995 41 567 89 01	120
16	Kavkasioni	Zugdidi, Tsinandali St, 31	+995 42 678 90 12	65
\.


--
-- Name: bookings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.bookings_id_seq', 17, true);


--
-- Name: customers_customer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.customers_customer_id_seq', 17, true);


--
-- Name: dishes_dish_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.dishes_dish_id_seq', 32, true);


--
-- Name: order_details_order_detail_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_details_order_detail_id_seq', 33, true);


--
-- Name: orders_order_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.orders_order_id_seq', 32, true);


--
-- Name: restaurant_tables_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.restaurant_tables_id_seq', 17, true);


--
-- Name: restaurants_restaurant_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.restaurants_restaurant_id_seq', 24, true);


--
-- Name: bookings bookings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT bookings_pkey PRIMARY KEY (id);


--
-- Name: customers customers_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT customers_email_key UNIQUE (email);


--
-- Name: customers customers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT customers_pkey PRIMARY KEY (customer_id);


--
-- Name: dishes dishes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dishes
    ADD CONSTRAINT dishes_pkey PRIMARY KEY (dish_id);


--
-- Name: bookings no_double_bookings; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT no_double_bookings EXCLUDE USING gist (table_id WITH =, tsrange(start_time, end_time) WITH &&);


--
-- Name: order_details order_details_order_id_dish_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_details
    ADD CONSTRAINT order_details_order_id_dish_id_key UNIQUE (order_id, dish_id);


--
-- Name: order_details order_details_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_details
    ADD CONSTRAINT order_details_pkey PRIMARY KEY (order_detail_id);


--
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (order_id);


--
-- Name: restaurant_tables restaurant_tables_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.restaurant_tables
    ADD CONSTRAINT restaurant_tables_pkey PRIMARY KEY (id);


--
-- Name: restaurant_tables restaurant_tables_table_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.restaurant_tables
    ADD CONSTRAINT restaurant_tables_table_id_key UNIQUE (table_id);


--
-- Name: restaurants restaurants_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.restaurants
    ADD CONSTRAINT restaurants_name_key UNIQUE (name);


--
-- Name: restaurants restaurants_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.restaurants
    ADD CONSTRAINT restaurants_pkey PRIMARY KEY (restaurant_id);


--
-- Name: idx_customer_email; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_customer_email ON public.customers USING btree (email);


--
-- Name: idx_customer_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_customer_id ON public.customers USING btree (customer_id);


--
-- Name: idx_order_customer_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_order_customer_id ON public.orders USING btree (customer_id);


--
-- Name: idx_order_date; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_order_date ON public.orders USING btree (order_date);


--
-- Name: idx_restaurant_address; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_restaurant_address ON public.restaurants USING btree (address);


--
-- Name: idx_restaurant_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_restaurant_name ON public.restaurants USING btree (name);


--
-- Name: idx_table_availability; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_table_availability ON public.restaurant_tables USING btree (is_available);


--
-- Name: idx_table_restaurant_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_table_restaurant_id ON public.restaurant_tables USING btree (restaurant_id);


--
-- Name: bookings bookings_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT bookings_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(customer_id);


--
-- Name: bookings bookings_restaurant_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT bookings_restaurant_id_fkey FOREIGN KEY (restaurant_id) REFERENCES public.restaurants(restaurant_id);


--
-- Name: bookings bookings_table_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT bookings_table_id_fkey FOREIGN KEY (table_id) REFERENCES public.restaurant_tables(table_id);


--
-- Name: order_details order_details_dish_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_details
    ADD CONSTRAINT order_details_dish_id_fkey FOREIGN KEY (dish_id) REFERENCES public.dishes(dish_id) ON DELETE CASCADE;


--
-- Name: order_details order_details_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_details
    ADD CONSTRAINT order_details_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(order_id) ON DELETE CASCADE;


--
-- Name: orders orders_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(customer_id) ON DELETE CASCADE;


--
-- Name: orders orders_restaurant_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_restaurant_id_fkey FOREIGN KEY (restaurant_id) REFERENCES public.restaurants(restaurant_id) ON DELETE CASCADE;


--
-- Name: restaurant_tables restaurant_tables_restaurant_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.restaurant_tables
    ADD CONSTRAINT restaurant_tables_restaurant_id_fkey FOREIGN KEY (restaurant_id) REFERENCES public.restaurants(restaurant_id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

