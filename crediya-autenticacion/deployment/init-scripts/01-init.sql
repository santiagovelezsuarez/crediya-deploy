CREATE EXTENSION IF NOT EXISTS "pgcrypto";

CREATE TABLE public.roles (
    id_rol integer NOT NULL,
    nombre character varying(255) NOT NULL,
    descripcion character varying(255)
);

CREATE SEQUENCE public.roles_id_rol_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE public.roles_id_rol_seq OWNED BY public.roles.id_rol;

CREATE TABLE public.usuarios (
    id_usuario uuid DEFAULT gen_random_uuid() NOT NULL,
    nombres character varying(100) NOT NULL,
    apellidos character varying(100) NOT NULL,
    fecha_nacimiento date,
    direccion character varying(255),
    telefono character varying(20),
    email character varying(150) NOT NULL,
    salario_base numeric(15,2) NOT NULL,
    numero_documento character varying,
    tipo_documento character varying,
    id_rol integer NOT NULL,
    password_hash character varying(255)
);

ALTER TABLE ONLY public.roles ALTER COLUMN id_rol SET DEFAULT nextval('public.roles_id_rol_seq'::regclass);

INSERT INTO public.roles VALUES (1, 'ADMIN', 'administrador ppal de crediYa');
INSERT INTO public.roles VALUES (2, 'ASESOR', 'Equipo de asesores de crediYa a cargo del administrador');
INSERT INTO public.roles VALUES (3, 'CLIENTE', 'Nuestros valiosos clientes');

INSERT INTO public.usuarios VALUES ('28f279f3-1ad7-47a7-a7e4-d3c9473afdc1', 'Santiago', 'Velez Suarez', '1955-10-10', 'cra 30 87 62', '3052383416', 'santiagovelezsuarez@gmail.com', 3750000.00, '12345678', 'CC', 1, '$2a$10$VE0eqTwKvznoJxhHjYb5qOS.EPuEDCr9Yvt44zvccHnY5/XfLyKHG');
INSERT INTO public.usuarios VALUES ('66b4a6e1-1d4e-4126-8e92-0ad9bbbc7121', 'Diego', 'Arias Lopez', '1973-11-19', 'Cl 19 # 31 - 54', '3202887113', 'diego.arias@mail.co', 3850000.00, '123456783', 'CC', 3, '$2a$10$VE0eqTwKvznoJxhHjYb5qOS.EPuEDCr9Yvt44zvccHnY5/XfLyKHG');
INSERT INTO public.usuarios VALUES ('ab677858-6ba6-4d9c-ade6-57a00357191a', 'Luis', 'Correa Bautista', '1983-10-27', 'Cl 190 # 106 - 96', '3015589631', 'luis.correa@mailto.co', 1950000.00, '123456784', 'CC', 3, '$2a$10$VE0eqTwKvznoJxhHjYb5qOS.EPuEDCr9Yvt44zvccHnY5/XfLyKHG');
INSERT INTO public.usuarios VALUES ('4b3ea549-7bc5-4e60-8b35-3e00f7301ba6', 'Andres', 'Gomez Pinilla', '1971-10-10', 'Av 10 30 50', '3102558819', 'andres@mail.co', 2750000.00, '123456782', 'CC', 2, '$2a$10$VE0eqTwKvznoJxhHjYb5qOS.EPuEDCr9Yvt44zvccHnY5/XfLyKHG');

SELECT pg_catalog.setval('public.roles_id_rol_seq', 3, true);

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT documento_unique UNIQUE (tipo_documento, numero_documento);

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_nombre_key UNIQUE (nombre);

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (id_rol);


ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT users_email_key UNIQUE (email);

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT users_pkey PRIMARY KEY (id_usuario);

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_id_rol_fkey FOREIGN KEY (id_rol) REFERENCES public.roles(id_rol);