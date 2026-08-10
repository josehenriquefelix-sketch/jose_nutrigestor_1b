--
-- PostgreSQL database dump
--

\restrict AB7weR6roAtRxJE6mzu6G88Z2BjuN2lzUmgHKPa9P0Ig6dwpqUiYoFAeC1Dgy1B

-- Dumped from database version 16.13 (Ubuntu 16.13-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.13 (Ubuntu 16.13-0ubuntu0.24.04.1)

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: alunos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.alunos (
    id integer NOT NULL,
    nome character varying(100) NOT NULL,
    serie character varying(10) NOT NULL
);


ALTER TABLE public.alunos OWNER TO postgres;

--
-- Name: alunos_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.alunos_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.alunos_id_seq OWNER TO postgres;

--
-- Name: alunos_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.alunos_id_seq OWNED BY public.alunos.id;


--
-- Name: cardapio; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cardapio (
    id integer NOT NULL,
    data date NOT NULL,
    descricao character varying(200) NOT NULL,
    itens_utilizados text
);


ALTER TABLE public.cardapio OWNER TO postgres;

--
-- Name: cardapio_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cardapio_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cardapio_id_seq OWNER TO postgres;

--
-- Name: cardapio_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cardapio_id_seq OWNED BY public.cardapio.id;


--
-- Name: desperdicio; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.desperdicio (
    id_cardapio integer NOT NULL,
    dt_merenda date NOT NULL
);


ALTER TABLE public.desperdicio OWNER TO postgres;

--
-- Name: estoque; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.estoque (
    id integer NOT NULL,
    item character varying(100) NOT NULL,
    quantidade numeric(8,2) NOT NULL,
    validade date NOT NULL
);


ALTER TABLE public.estoque OWNER TO postgres;

--
-- Name: estoque_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.estoque_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.estoque_id_seq OWNER TO postgres;

--
-- Name: estoque_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.estoque_id_seq OWNED BY public.estoque.id;


--
-- Name: item_restricao; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.item_restricao (
    id_restricao integer NOT NULL,
    id_estoque integer NOT NULL
);


ALTER TABLE public.item_restricao OWNER TO postgres;

--
-- Name: merenda; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.merenda (
    id_cardapio integer NOT NULL,
    dt_merenda date NOT NULL
);


ALTER TABLE public.merenda OWNER TO postgres;

--
-- Name: participacao; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.participacao (
    id_aluno integer NOT NULL,
    id_cardapio integer NOT NULL,
    dt_merenda date NOT NULL
);


ALTER TABLE public.participacao OWNER TO postgres;

--
-- Name: restricao; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.restricao (
    id integer NOT NULL
);


ALTER TABLE public.restricao OWNER TO postgres;

--
-- Name: restricao_aluno; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.restricao_aluno (
    id_aluno integer NOT NULL,
    id_restricao integer NOT NULL
);


ALTER TABLE public.restricao_aluno OWNER TO postgres;

--
-- Name: restricao_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.restricao_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.restricao_id_seq OWNER TO postgres;

--
-- Name: restricao_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.restricao_id_seq OWNED BY public.restricao.id;


--
-- Name: alunos id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alunos ALTER COLUMN id SET DEFAULT nextval('public.alunos_id_seq'::regclass);


--
-- Name: cardapio id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cardapio ALTER COLUMN id SET DEFAULT nextval('public.cardapio_id_seq'::regclass);


--
-- Name: estoque id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estoque ALTER COLUMN id SET DEFAULT nextval('public.estoque_id_seq'::regclass);


--
-- Name: restricao id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.restricao ALTER COLUMN id SET DEFAULT nextval('public.restricao_id_seq'::regclass);


--
-- Data for Name: alunos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.alunos (id, nome, serie) FROM stdin;
1	Aluno A	1°B
2	Aluno B	2°A
3	Aluno C	1°A
4	Ana Clara Silva	6 ano A
5	Bruno Henrique Santos	6 ano A
6	Carla Mendes Oliveira	6 ano B
7	Daniel Costa Ribeiro	6 ano B
8	Eduarda Lima Martins	7 ano A
9	Felipe Gabriel Souza	7 ano A
10	Gabriela Fernandes Lima	7 ano B
11	Heitor Alves Pereira	7 ano B
12	Isabela Rocha Nascimento	8 ano A
13	Joao Pedro Carvalho	8 ano A
14	Kauan Dias Barbosa	8 ano B
15	Lara Beatriz Castro	8 ano B
16	Lucas Gabriel Araujo	9 ano A
17	Mariana Cardoso Freitas	9 ano A
18	Nicolas Moreira Machado	9 ano B
19	Olivia Monteiro Ramos	9 ano B
20	Paulo Roberto Teixeira	1 EM A
21	Rafaela Gomes Vieira	1 EM A
22	Samuel Victor Correia	1 EM B
23	Sofia Helena Duarte	1 EM B
24	Thiago Augusto Nunes	2 EM A
25	Valentina Soares Campos	2 EM A
26	Vinicius Eduardo Marques	2 EM B
27	Yasmin Alessandra Lopes	2 EM B
28	Arthur Guilherme Santana	3 EM A
29	Beatriz Vitoria Medeiros	3 EM A
30	Caio Felipe Andrade	3 EM B
31	David Lucca Silveira	3 EM B
32	Emma Carolina Farias	6 ano A
33	Enzo Gabriel Guimaraes	6 ano A
34	Fernanda Luisa Peixoto	6 ano B
35	Gabriel Vinicius Franco	6 ano B
36	Giovanna Maria Aguiar	7 ano A
37	Guilherme Henrique Fonseca	7 ano A
38	Igor Matheus Prado	7 ano B
39	Julia Eduarda Xavier	7 ano B
40	Leonardo Augusto Resende	8 ano A
41	Livia Maria Borges	8 ano A
42	Luiz Felipe Monteiro	8 ano B
43	Manuela Vitoria Assis	8 ano B
44	Matheus Henrique Bueno	9 ano A
45	Natalia Cristina Antunes	9 ano A
46	Pedro Henrique Camargo	9 ano B
47	Rebeca Sofia Sales	9 ano B
48	Rodrigo Emanuel Nogueira	1 EM A
49	Sarah Regina Pires	1 EM B
50	Vitor Hugo Barreto	2 EM A
\.


--
-- Data for Name: cardapio; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cardapio (id, data, descricao, itens_utilizados) FROM stdin;
1	2026-06-29	Almoco Grelhado	Frango, arroz, batata
2	2026-06-30	Jantar Sopa	Lentilha, cebola, alho
3	2026-07-01	Cafe Panqueca	Aveia, banana, ovos
4	2026-08-03	Arroz integral, feijao carioca, peito de frango grelhado e salada de alface com tomate.	Arroz Integral, Feijao Carioca, Peito de Frango Congelado, Alface Crespa, Tomate, Oleo de Soja, Sal Refinado
5	2026-08-04	Macarrao espaguete ao molho bolonhesa e banana de sobremesa.	Macarrao Espaguete, Carne Moida (Patinho), Extrato de Tomate, Cebola, Alho Descascado, Banana Prata
6	2026-08-05	Arroz, feijao preto, omelete com queijo e salada de repolho.	Arroz Integral, Feijao Preto, Ovos Brancos (Duzias), Queijo Mussarela, Repolho Verde, Azeite de Oliva Extra Virgem
7	2026-08-06	Sopa de legumes com frango desfiado e pao de forma integral.	Batata Inglesa, Cenoura Fresca, Chuchu, Peito de Frango Congelado, Pao de Forma Integral, Sal Refinado
8	2026-08-07	Galinhada caipira, salada de beterraba e suco de acerola.	Arroz Integral, Peito de Frango Congelado, Cebola, Alho Descascado, Beterraba, Polpa de Acerola, Acucar Refinado
9	2026-08-10	Arroz, feijao carioca, carne moida ensopada com batata e maca.	Arroz Integral, Feijao Carioca, Carne Moida (Patinho), Batata Inglesa, Maca Gala
10	2026-08-11	Macarrao penne integral ao molho de tomate com atum e salada.	Macarrao Penne Integral, Atum em Conserva, Extrato de Tomate, Alface Crespa, Tomate
11	2026-08-12	Arroz, feijao preto, frango assado ao forno e pure de mandioca.	Arroz Integral, Feijao Preto, Peito de Frango Congelado, Farinha de Mandioca, Manteiga com Sal
12	2026-08-13	Risoto de frango com milho e ervilha e suco de caju.	Arroz Integral, Peito de Frango Congelado, Milho Verde em Conserva, Ervilha em Conserva, Suco de Caju Concentrado
13	2026-08-14	Cachorro quente escolar com suco de maracuja e melancia.	Pao Frances (kg), Salsicha para Cachorro Quente, Extrato de Tomate, Polpa de Maracuja, Melancia (kg)
14	2026-08-17	Arroz, feijao carioca, iscas de frango acebolado e salada de cenoura.	Arroz Integral, Feijao Carioca, Peito de Frango Congelado, Cebola, Cenoura Fresca
15	2026-08-18	Carne moida com milho, arroz, feijao e laranja pera.	Carne Moida (Patinho), Milho Verde em Conserva, Arroz Integral, Feijao Carioca, Laranja Pera
16	2026-08-19	Sopa de feijao com macarrao e legumes.	Feijao Carioca, Macarrao Espaguete, Batata Inglesa, Cenoura Fresca, Cebola
17	2026-08-20	Arroz, feijao preto, fricasse de frango e salada de alface.	Arroz Integral, Feijao Preto, Peito de Frango Congelado, Milho Verde em Conserva, Alface Crespa
18	2026-08-21	Mingau de aveia com banana e biscoito maria no lanche da manha.	Leite Desnatado (Litros), Aveia em Flocos, Banana Prata, Biscoito Maria, Acucar Refinado
19	2026-08-24	Arroz integral, feijao, ovos cozidos ao molho e salada de tomate.	Arroz Integral, Feijao Carioca, Ovos Brancos (Duzias), Extrato de Tomate, Tomate
20	2026-08-25	Macarrao ao alho e oleo com frango em cubos e salada de repolho.	Macarrao Espaguete, Alho Descascado, Azeite de Oliva Extra Virgem, Peito de Frango Congelado, Repolho Verde
21	2026-08-26	Escondidinho de carne moida com pure de batata e melao.	Carne Moida (Patinho), Batata Inglesa, Manteiga com Sal, Leite Desnatado (Litros), Melao Amarelo
22	2026-08-27	Arroz, feijao preto, peito de frango grelhado e abobora refogada.	Arroz Integral, Feijao Preto, Peito de Frango Congelado, Abobora Caboti, Alho Descascado
23	2026-08-28	Pao com pate de atum, iogurte natural e maca.	Pao de Forma Integral, Atum em Conserva, Iogurte Natural, Maca Gala
24	2026-08-31	Arroz, feijao, estrogonofe de frango leve e salada verde.	Arroz Integral, Feijao Carioca, Peito de Frango Congelado, Extrato de Tomate, Alface Crespa
25	2026-09-01	Sopa de fuba com carne moida e couve refogada.	Farinha de Mandioca, Carne Moida (Patinho), Alho Descascado, Sal Refinado
26	2026-09-02	Arroz, feijao preto, omelete de vegetais e salada de beterraba.	Arroz Integral, Feijao Preto, Ovos Brancos (Duzias), Cenoura Fresca, Beterraba
27	2026-09-03	Macarrao penne com molho branco e frango desfiado.	Macarrao Penne Integral, Leite Desnatado (Litros), Farinha de Trigo, Manteiga com Sal, Peito de Frango Congelado
28	2026-09-04	Vitamina de banana com aveia e biscoito cream cracker.	Leite Desnatado (Litros), Banana Prata, Aveia em Flocos, Biscoito Cream Cracker
29	2026-09-08	Arroz, feijao carioca, frango xadrez escolar e salada de pepino.	Arroz Integral, Feijao Carioca, Peito de Frango Congelado, Cebola, Tomate
30	2026-09-09	Arroz de forno com legumes, frango e queijo mussarela.	Arroz Integral, Peito de Frango Congelado, Milho Verde em Conserva, Ervilha em Conserva, Queijo Mussarela
31	2026-09-10	Sopa de mandioca com carne moida e cheiro verde.	Farinha de Mandioca, Carne Moida (Patinho), Cebola, Alho Descascado
32	2026-09-11	Lanche especial: pao frances com queijo quente e suco de acerola.	Pao Frances (kg), Queijo Mussarela, Manteiga com Sal, Polpa de Acerola, Acucar Refinado
33	2026-09-14	Arroz, feijao preto, carne moida refogada e salada de chuchu.	Arroz Integral, Feijao Preto, Carne Moida (Patinho), Chuchu, Azeite de Oliva Extra Virgem
34	2026-09-15	Macarrao espaguete ao molho de tomate com sardinha e salada.	Macarrao Espaguete, Sardinha em Conserva, Extrato de Tomate, Alface Crespa
35	2026-09-16	Arroz, feijao, frango ensopado com batata e maca.	Arroz Integral, Feijao Carioca, Peito de Frango Congelado, Batata Inglesa, Maca Gala
36	2026-09-17	Canja de galinha com arroz e legumes cortados em cubos.	Peito de Frango Congelado, Arroz Integral, Cenoura Fresca, Batata Inglesa, Cebola
37	2026-09-18	Iogurte natural com banana picada e biscoito maria.	Iogurte Natural, Banana Prata, Biscoito Maria
38	2026-09-21	Arroz, feijao preto, peito de frango grelhado e pure de abobora.	Arroz Integral, Feijao Preto, Peito de Frango Congelado, Abobora Caboti, Manteiga com Sal
39	2026-09-22	Arroz colorido com legumes, ovos cozidos e salada de tomate.	Arroz Integral, Cenoura Fresca, Ervilha em Conserva, Ovos Brancos (Duzias), Tomate
40	2026-09-23	Sopa de legumes com carne moida e torradas de pao frances.	Batata Inglesa, Cenoura Fresca, Chuchu, Carne Moida (Patinho), Pao Frances (kg)
41	2026-09-24	Macarrao penne integral ao molho sugo com frango.	Macarrao Penne Integral, Leite Desnatado (Litros), Peito de Frango Congelado, Queijo Mussarela
42	2026-09-25	Bolo caseiro simples com suco de maracuja no lanche.	Farinha de Trigo, Ovos Brancos (Duzias), Acucar Refinado, Polpa de Maracuja
43	2026-09-28	Arroz, feijao carioca, carne moida acebolada e salada de repolho com cenoura.	Arroz Integral, Feijao Carioca, Carne Moida (Patinho), Cebola, Repolho Verde, Cenoura Fresca
44	2026-09-29	Arroz, feijao preto, frango xadrez leve e banana de sobremesa.	Arroz Integral, Feijao Preto, Peito de Frango Congelado, Cebola, Banana Prata
45	2026-09-30	Sopa de canjiquinha com frango desfiado e legumes.	Peito de Frango Congelado, Cenoura Fresca, Batata Inglesa, Sal Refinado
46	2026-10-01	Arroz integral, feijao, omelete de queijo e salada de alface.	Arroz Integral, Feijao Carioca, Ovos Brancos (Duzias), Queijo Mussarela, Alface Crespa
47	2026-10-02	Pao de forma integral com pate de frango e suco de caju.	Pao de Forma Integral, Peito de Frango Congelado, Suco de Caju Concentrado
48	2026-10-05	Arroz, feijao preto, iscas de peito de frango e abobora cozida.	Arroz Integral, Feijao Preto, Peito de Frango Congelado, Abobora Caboti
49	2026-10-06	Macarrao espaguete bolonhesa e melancia cortada.	Macarrao Espaguete, Carne Moida (Patinho), Extrato de Tomate, Melancia (kg)
50	2026-10-07	Arroz, feijao carioca, picadinho de carne com legumes e maca.	Arroz Integral, Feijao Carioca, Carne Moida (Patinho), Cenoura Fresca, Batata Inglesa, Maca Gala
\.


--
-- Data for Name: desperdicio; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.desperdicio (id_cardapio, dt_merenda) FROM stdin;
\.


--
-- Data for Name: estoque; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.estoque (id, item, quantidade, validade) FROM stdin;
1	Arroz Integral 5kg	15.00	2027-05-20
2	Feijão Preto 1kg	30.50	2026-11-14
3	Azeite de Oliva 500ml	8.00	2028-01-10
4	Arroz Integral	150.00	2026-10-15
5	Feijao Carioca	120.50	2026-09-30
6	Feijao Preto	80.00	2026-11-05
7	Peito de Frango Congelado	95.00	2026-08-20
8	Carne Moida (Patinho)	60.00	2026-08-15
9	Oleo de Soja	45.00	2027-02-10
10	Acucar Refinado	70.00	2027-05-01
11	Sal Refinado	30.00	2028-01-01
12	Macarrao Espaguete	110.00	2026-12-18
13	Macarrao Penne Integral	50.00	2026-11-22
14	Leite Desnatado (Litros)	200.00	2026-09-10
15	Farinha de Trigo	65.00	2026-10-01
16	Farinha de Mandioca	40.00	2026-12-01
17	Polpa de Acerola	35.00	2026-11-15
18	Polpa de Maracuja	30.00	2026-11-20
19	Banana Prata	85.50	2026-08-05
20	Maca Gala	90.00	2026-08-10
21	Laranja Pera	120.00	2026-08-12
22	Cenoura Fresca	45.00	2026-08-08
23	Batata Inglesa	130.00	2026-08-18
24	Cebola	55.00	2026-08-25
25	Alho Descascado	15.00	2026-09-01
26	Tomate	65.00	2026-08-06
27	Alface Crespa	25.00	2026-08-02
28	Repolho Verde	30.00	2026-08-10
29	Ovos Brancos (Duzias)	40.00	2026-08-28
30	Queijo Mussarela	25.50	2026-08-30
31	Manteiga com Sal	18.00	2026-10-10
32	Iogurte Natural	80.00	2026-08-22
33	Aveia em Flocos	35.00	2027-01-15
34	Pao Frances (kg)	40.00	2026-07-28
35	Pao de Forma Integral	30.00	2026-08-04
36	Extrato de Tomate	50.00	2027-03-30
37	Milho Verde em Conserva	40.00	2027-06-15
38	Ervilha em Conserva	35.00	2027-06-15
39	Salsicha para Cachorro Quente	40.00	2026-09-05
40	Biscoito Cream Cracker	60.00	2026-12-01
41	Biscoito Maria	55.00	2026-12-05
42	Suco de Caju Concentrado	40.00	2027-01-20
43	Azeite de Oliva Extra Virgem	12.00	2027-08-10
44	Abobora Caboti	35.00	2026-08-20
45	Chuchu	25.00	2026-08-08
46	Beterraba	40.00	2026-08-15
47	Melancia (kg)	75.00	2026-08-03
48	Melao Amarelo	40.00	2026-08-07
49	Atum em Conserva	45.00	2027-10-10
50	Sardinha em Conserva	50.00	2027-11-01
\.


--
-- Data for Name: item_restricao; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.item_restricao (id_restricao, id_estoque) FROM stdin;
\.


--
-- Data for Name: merenda; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.merenda (id_cardapio, dt_merenda) FROM stdin;
\.


--
-- Data for Name: participacao; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.participacao (id_aluno, id_cardapio, dt_merenda) FROM stdin;
\.


--
-- Data for Name: restricao; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.restricao (id) FROM stdin;
\.


--
-- Data for Name: restricao_aluno; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.restricao_aluno (id_aluno, id_restricao) FROM stdin;
1	2
2	3
3	4
1	1
1	4
2	2
3	3
\.


--
-- Name: alunos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.alunos_id_seq', 50, true);


--
-- Name: cardapio_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cardapio_id_seq', 50, true);


--
-- Name: estoque_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.estoque_id_seq', 50, true);


--
-- Name: restricao_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.restricao_id_seq', 1, false);


--
-- Name: alunos alunos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alunos
    ADD CONSTRAINT alunos_pkey PRIMARY KEY (id);


--
-- Name: cardapio cardapio_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cardapio
    ADD CONSTRAINT cardapio_pkey PRIMARY KEY (id);


--
-- Name: desperdicio desperdicio_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.desperdicio
    ADD CONSTRAINT desperdicio_pkey PRIMARY KEY (id_cardapio, dt_merenda);


--
-- Name: estoque estoque_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estoque
    ADD CONSTRAINT estoque_pkey PRIMARY KEY (id);


--
-- Name: item_restricao item_restricao_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.item_restricao
    ADD CONSTRAINT item_restricao_pkey PRIMARY KEY (id_restricao, id_estoque);


--
-- Name: merenda merenda_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.merenda
    ADD CONSTRAINT merenda_pkey PRIMARY KEY (id_cardapio, dt_merenda);


--
-- Name: participacao participacao_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.participacao
    ADD CONSTRAINT participacao_pkey PRIMARY KEY (id_aluno, id_cardapio, dt_merenda);


--
-- Name: restricao_aluno restricao_aluno_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.restricao_aluno
    ADD CONSTRAINT restricao_aluno_pkey PRIMARY KEY (id_aluno, id_restricao);


--
-- Name: restricao restricao_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.restricao
    ADD CONSTRAINT restricao_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

\unrestrict AB7weR6roAtRxJE6mzu6G88Z2BjuN2lzUmgHKPa9P0Ig6dwpqUiYoFAeC1Dgy1B

