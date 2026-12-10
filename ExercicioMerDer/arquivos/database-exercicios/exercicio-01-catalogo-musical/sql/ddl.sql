-- =========================================================
-- DDL — Catálogo Musical
-- Banco: CATALOGO_MUSICAL
-- Requisitos: MySQL 8.0.16+ (CHECK efetivo)
-- =========================================================

CREATE DATABASE IF NOT EXISTS CATALOGO_MUSICAL
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_general_ci;

USE CATALOGO_MUSICAL;

-- Recria apenas as tabelas deste exercício.
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS MUSICA;
DROP TABLE IF EXISTS CANTOR;
DROP TABLE IF EXISTS CD;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE CD (
    cod_cd      INT          NOT NULL,
    nome        VARCHAR(120) NOT NULL,
    gravadora   VARCHAR(80)  NOT NULL,
    data        DATE         NOT NULL,
    CONSTRAINT pk_cd PRIMARY KEY (cod_cd),
    CONSTRAINT ck_cd_codigo CHECK (cod_cd > 0)
) ENGINE = InnoDB;

CREATE TABLE CANTOR (
    cod_cantor  INT          NOT NULL,
    nome        VARCHAR(120) NOT NULL,
    biografia   TEXT         NULL,
    CONSTRAINT pk_cantor PRIMARY KEY (cod_cantor),
    CONSTRAINT ck_cantor_codigo CHECK (cod_cantor > 0)
) ENGINE = InnoDB;

CREATE TABLE MUSICA (
    cod_cd           INT          NOT NULL,
    numero_musica    SMALLINT     NOT NULL,
    titulo           VARCHAR(150) NOT NULL,
    cod_cantor       INT          NOT NULL,
    tempo_segundos   INT          NOT NULL,
    genero           VARCHAR(30)  NOT NULL,
    CONSTRAINT pk_musica PRIMARY KEY (cod_cd, numero_musica),
    CONSTRAINT ck_musica_numero CHECK (numero_musica > 0),
    CONSTRAINT ck_musica_tempo CHECK (tempo_segundos > 0),
    CONSTRAINT fk_musica_cd
        FOREIGN KEY (cod_cd) REFERENCES CD (cod_cd)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_musica_cantor
        FOREIGN KEY (cod_cantor) REFERENCES CANTOR (cod_cantor)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    INDEX idx_musica_cantor (cod_cantor),
    INDEX idx_musica_genero (genero)
) ENGINE = InnoDB;

-- =========================================================
-- Fim do DDL
-- =========================================================
