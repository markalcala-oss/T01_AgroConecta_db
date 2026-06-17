-- -----------------------------------------------------
-- CREACIÓN DE LA BASE DE DATOS Y ESTRUCTURA GLOBAL
-- -----------------------------------------------------
CREATE DATABASE AgroConecta;
USE AgroConecta;

-- =====================================================
-- CAPA 1: TABLAS MAESTRAS BASE
-- =====================================================

CREATE TABLE UBIGEO_REGION (
    id_region INT NOT NULL AUTO_INCREMENT,
    nombre_region VARCHAR(100) NOT NULL,
    departamento VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_region),
    CONSTRAINT chk_region_no_vacio CHECK (TRIM(nombre_region) != ''),
    CONSTRAINT chk_dep_no_vacio CHECK (TRIM(departamento) != '')
);

CREATE TABLE CATEGORIA (
    id_categoria INT NOT NULL AUTO_INCREMENT,
    nombre_categoria VARCHAR(100) NOT NULL,
    activo TINYINT NOT NULL DEFAULT 1,
    PRIMARY KEY (id_categoria),
    CONSTRAINT chk_categoria_no_vacio CHECK (TRIM(nombre_categoria) != ''),
    CONSTRAINT chk_categoria_activo CHECK (activo IN (0, 1))
);

CREATE TABLE UNIDAD_MEDIDA (
    id_unidad INT NOT NULL AUTO_INCREMENT,
    nombre_unidad VARCHAR(50) NOT NULL,
    abreviatura VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_unidad),
    CONSTRAINT chk_unidad_no_vacio CHECK (TRIM(nombre_unidad) != ''),
    CONSTRAINT chk_abrev_no_vacio CHECK (TRIM(abreviatura) != '')
);

-- =====================================================
-- CAPA 2: ENTIDADES PRINCIPALES Y CATÁLOGO
-- =====================================================

CREATE TABLE CLIENTE (
    id_cliente INT NOT NULL AUTO_INCREMENT,
    num_documento VARCHAR(8) NOT NULL,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL,
    celular VARCHAR(15) NOT NULL,
    PRIMARY KEY (id_cliente),
    UNIQUE (num_documento),
    CONSTRAINT chk_cliente_dni_numerico CHECK (num_documento REGEXP '^[0-9]{8}$'),
    CONSTRAINT chk_cliente_celular_9 CHECK (celular REGEXP '^9[0-9]{8}$'),
    CONSTRAINT chk_cliente_nombres_sin_numeros CHECK (nombres NOT REGEXP '[0-9]'),
    CONSTRAINT chk_cliente_apellidos_sin_numeros CHECK (apellidos NOT REGEXP '[0-9]'),
    CONSTRAINT chk_cliente_correo_valido CHECK (correo REGEXP '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$')
);

CREATE TABLE DIRECCIÓN_CLIENTE (
    id_direccion INT NOT NULL AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    numero INT NOT NULL,
    calle VARCHAR(150) NOT NULL,
    distrito VARCHAR(100) NOT NULL,
    referencias VARCHAR(200) NOT NULL,
    PRIMARY KEY (id_direccion),
    FOREIGN KEY (id_cliente) REFERENCES CLIENTE(id_cliente),
    CONSTRAINT chk_dir_numero_positivo CHECK (numero > 0),
    CONSTRAINT chk_dir_calle_no_vacio CHECK (TRIM(calle) != ''),
    CONSTRAINT chk_dir_distrito_no_vacio CHECK (TRIM(distrito) != '')
);

CREATE TABLE PROVEEDOR (
    id_proveedor INT NOT NULL AUTO_INCREMENT,
    nombre_fundo VARCHAR(150) NOT NULL,
    nombre_agricultor VARCHAR(150) NOT NULL,
    ruc VARCHAR(11) NOT NULL,
    telefono VARCHAR(15) NOT NULL,
    id_region INT NOT NULL,
    PRIMARY KEY (id_proveedor),
    UNIQUE (ruc),
    FOREIGN KEY (id_region) REFERENCES UBIGEO_REGION(id_region),
    CONSTRAINT chk_proveedor_ruc_11 CHECK (ruc REGEXP '^[0-9]{11}$'),
    CONSTRAINT chk_prov_nombre_sin_numeros CHECK (nombre_agricultor NOT REGEXP '[0-9]'),
    CONSTRAINT chk_prov_telefono_9 CHECK (telefono REGEXP '^9[0-9]{8}$'),
    CONSTRAINT chk_prov_fundo_no_vacio CHECK (TRIM(nombre_fundo) != '')
);

CREATE TABLE PRODUCTO_BASE (
    id_producto_base INT NOT NULL AUTO_INCREMENT,
    nombre_producto VARCHAR(100) NOT NULL,
    id_categoria INT NOT NULL,
    id_unidad INT NOT NULL,
    PRIMARY KEY (id_producto_base),
    FOREIGN KEY (id_categoria) REFERENCES CATEGORIA(id_categoria),
    FOREIGN KEY (id_unidad) REFERENCES UNIDAD_MEDIDA(id_unidad),
    CONSTRAINT chk_prod_nombre_no_vacio CHECK (TRIM(nombre_producto) != '')
);