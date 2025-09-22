CREATE EXTENSION IF NOT EXISTS "pgcrypto";

CREATE TABLE public.clientes (
    id_cliente uuid NOT NULL,
    nombres character varying(100) NOT NULL,
    apellidos character varying(100) NOT NULL,
    email character varying(150) NOT NULL,
    salario_base numeric(15,2) NOT NULL
);

CREATE TABLE public.estados (
    id_estado smallint NOT NULL,
    nombre character varying(100) NOT NULL,
    descripcion text
);

CREATE SEQUENCE public.estados_id_estado_seq
    AS smallint
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE public.estados_id_estado_seq OWNED BY public.estados.id_estado;

CREATE TABLE public.solicitudes (
    id_solicitud uuid DEFAULT gen_random_uuid() NOT NULL,
    id_cliente uuid NOT NULL,
    id_estado smallint NOT NULL,
    monto numeric(15,2) NOT NULL,
    plazo_en_meses integer NOT NULL,
    id_tipo_prestamo uuid NOT NULL,
    codigo character varying(100) NOT NULL,
    notificado boolean,
    tasa_interes numeric(5,2) NOT NULL
);

CREATE TABLE public.tipo_prestamos (
    id_tipo_prestamo uuid DEFAULT gen_random_uuid() NOT NULL,
    nombre character varying(150) NOT NULL,
    monto_minimo numeric(15,2) NOT NULL,
    monto_maximo numeric(15,2) NOT NULL,
    tasa_interes numeric(5,2) NOT NULL,
    validacion_automatica boolean DEFAULT false NOT NULL
);

ALTER TABLE ONLY public.estados ALTER COLUMN id_estado SET DEFAULT nextval('public.estados_id_estado_seq'::regclass);

INSERT INTO public.clientes VALUES ('66b4a6e1-1d4e-4126-8e92-0ad9bbbc7121', 'Diego', 'Arias Lopez', 'diego.arias@mail.co', 3850000.00);
INSERT INTO public.clientes VALUES ('ab677858-6ba6-4d9c-ade6-57a00357191a', 'Luis', 'Correa Bautista', 'luis.correa@mailto.co', 1950000.00);

INSERT INTO public.estados VALUES (5, 'RECHAZADA', 'Solicitud denegada');
INSERT INTO public.estados VALUES (4, 'APROBADA', 'Solicitud aprobada');
INSERT INTO public.estados VALUES (1, 'PENDIENTE_REVISION', 'Aún no es revisada por un asesor');
INSERT INTO public.estados VALUES (2, 'PENDIENTE_VALIDACION_AUTOMATICA', 'Aún no es procesada por el sistema');
INSERT INTO public.estados VALUES (3, 'REVISION_MANUAL', 'Revisión por asesor pendiente');

INSERT INTO public.solicitudes VALUES ('dcbb737c-2004-4281-bb22-4c4b03d214d2', 'ab677858-6ba6-4d9c-ade6-57a00357191a', 4, 1250000.00, 36, '06b65645-d989-4a22-b474-a57e28aec1ac', 'SP-20250917-25DAF082', true, 15.50);
INSERT INTO public.solicitudes VALUES ('603ff904-8497-48c9-bbfb-ee4952c22fb5', 'ab677858-6ba6-4d9c-ade6-57a00357191a', 4, 11250000.00, 36, '06b65645-d989-4a22-b474-a57e28aec1ac', 'SP-20250917-E8199568', true, 15.50);
INSERT INTO public.solicitudes VALUES ('0ba676b9-497d-4298-a243-dcbda884f3ef', 'ab677858-6ba6-4d9c-ade6-57a00357191a', 5, 10250000.00, 36, '06b65645-d989-4a22-b474-a57e28aec1ac', 'SP-20250917-ECB00208', true, 15.50);

INSERT INTO public.tipo_prestamos VALUES ('06b65645-d989-4a22-b474-a57e28aec1ac', 'LIBRE_INVERSION', 1000000.00, 80000000.00, 15.50, true);
INSERT INTO public.tipo_prestamos VALUES ('defa8c68-d223-4282-9be4-f072be4613a6', 'HIPOTECARIO', 20000000.00, 500000000.00, 10.20, false);
INSERT INTO public.tipo_prestamos VALUES ('1c5a0c6e-500e-42da-bae0-e51e44f49590', 'VEHICULO', 5000000.00, 150000000.00, 12.80, true);
INSERT INTO public.tipo_prestamos VALUES ('b6f46273-0ea5-42cf-b286-6ede3a3a9a3c', 'EDUCACION', 2000000.00, 50000000.00, 8.50, true);
INSERT INTO public.tipo_prestamos VALUES ('28194020-8f60-4609-b0ac-cbf3331b8a1c', 'NOMINA', 500000.00, 60000000.00, 14.00, true);
INSERT INTO public.tipo_prestamos VALUES ('483bb393-ea4c-45c8-a83b-48d68a5d8e0c', 'ROTATIVO', 1000000.00, 40000000.00, 18.00, true);
INSERT INTO public.tipo_prestamos VALUES ('8ee407ff-898e-4375-9f3a-e5f57e6662b8', 'MICROCREDITO', 500000.00, 20000000.00, 22.00, false);
INSERT INTO public.tipo_prestamos VALUES ('f540304d-bfe7-4b1f-aa36-6b5ac4c7c526', 'LIBRE_EMPRESARIAL', 10000000.00, 300000000.00, 16.00, false);

SELECT pg_catalog.setval('public.estados_id_estado_seq', 5, true);

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT clientes_pk PRIMARY KEY (id_cliente);

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT clientes_unique UNIQUE (email);

ALTER TABLE ONLY public.estados
    ADD CONSTRAINT estados_pkey PRIMARY KEY (id_estado);


ALTER TABLE ONLY public.solicitudes
    ADD CONSTRAINT solicitudes_pkey PRIMARY KEY (id_solicitud);


ALTER TABLE ONLY public.solicitudes
    ADD CONSTRAINT solicitudes_unique UNIQUE (codigo);

ALTER TABLE ONLY public.tipo_prestamos
    ADD CONSTRAINT tipo_prestamos_pkey PRIMARY KEY (id_tipo_prestamo);

ALTER TABLE ONLY public.tipo_prestamos
    ADD CONSTRAINT tipo_prestamos_unique UNIQUE (nombre);

ALTER TABLE ONLY public.solicitudes
    ADD CONSTRAINT fk_estado FOREIGN KEY (id_estado) REFERENCES public.estados(id_estado) ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE ONLY public.solicitudes
    ADD CONSTRAINT fk_tipo_prestamo FOREIGN KEY (id_tipo_prestamo) REFERENCES public.tipo_prestamos(id_tipo_prestamo) ON UPDATE CASCADE ON DELETE RESTRICT;