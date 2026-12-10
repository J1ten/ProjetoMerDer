-- =========================================================
-- DDL — Processo Eleitoral Fictício
-- Banco: ELEICAO
-- Requisitos: MySQL 8.0.16+ (CHECK efetivo)
-- ATENÇÃO: cenário 100% fictício; não usar para eleições reais.
-- =========================================================

CREATE DATABASE IF NOT EXISTS ELEICAO
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_general_ci;

USE ELEICAO;

-- Recria apenas as tabelas deste exercício.
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS VOTO;
DROP TABLE IF EXISTS CANDIDATO;
DROP TABLE IF EXISTS ELEITOR;
DROP TABLE IF EXISTS PARTIDO;
DROP TABLE IF EXISTS CARGO;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE CARGO (
    Codigo_Cargo INT           NOT NULL,
    Nome_Cargo   VARCHAR(50)   NOT NULL,
    Salario      DECIMAL(10,2) NOT NULL,
    Numero_Vagas INT           NOT NULL,
    CONSTRAINT pk_cargo PRIMARY KEY (Codigo_Cargo),
    CONSTRAINT uq_cargo_nome UNIQUE (Nome_Cargo),
    CONSTRAINT uq_cargo_vagas UNIQUE (Numero_Vagas),
    CONSTRAINT ck_cargo_salario CHECK (Salario >= 0),
    CONSTRAINT ck_cargo_vagas CHECK (Numero_Vagas > 0)
) ENGINE = InnoDB;

CREATE TABLE PARTIDO (
    Codigo_Partido INT         NOT NULL,
    Sigla          CHAR(6)     NOT NULL,
    Nome           VARCHAR(80) NOT NULL,
    Numero         INT         NOT NULL,
    CONSTRAINT pk_partido PRIMARY KEY (Codigo_Partido),
    CONSTRAINT uq_partido_sigla UNIQUE (Sigla),
    CONSTRAINT uq_partido_nome UNIQUE (Nome),
    CONSTRAINT uq_partido_numero UNIQUE (Numero),
    CONSTRAINT ck_partido_numero CHECK (Numero BETWEEN 10 AND 99)
) ENGINE = InnoDB;

CREATE TABLE CANDIDATO (
    Numero_Candidato INT          NOT NULL,
    Nome             VARCHAR(100) NOT NULL,
    Codigo_Cargo     INT          NOT NULL,
    Codigo_Partido   INT          NOT NULL,
    CONSTRAINT pk_candidato PRIMARY KEY (Numero_Candidato),
    CONSTRAINT uq_candidato_nome UNIQUE (Nome),
    CONSTRAINT fk_candidato_cargo
        FOREIGN KEY (Codigo_Cargo) REFERENCES CARGO (Codigo_Cargo)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_candidato_partido
        FOREIGN KEY (Codigo_Partido) REFERENCES PARTIDO (Codigo_Partido)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    INDEX idx_candidato_cargo (Codigo_Cargo),
    INDEX idx_candidato_partido (Codigo_Partido)
) ENGINE = InnoDB;

CREATE TABLE ELEITOR (
    Titulo_Eleitor   VARCHAR(20)  NOT NULL,
    Zona_Eleitoral   CHAR(3)      NOT NULL,
    Sessao_Eleitoral CHAR(4)      NOT NULL,
    Nome             VARCHAR(100) NOT NULL,
    CONSTRAINT pk_eleitor PRIMARY KEY (Titulo_Eleitor)
) ENGINE = InnoDB;

CREATE TABLE VOTO (
    Titulo_Eleitor   VARCHAR(20) NOT NULL,
    Numero_Candidato INT         NOT NULL,
    CONSTRAINT pk_voto PRIMARY KEY (Titulo_Eleitor),
    CONSTRAINT fk_voto_eleitor
        FOREIGN KEY (Titulo_Eleitor) REFERENCES ELEITOR (Titulo_Eleitor)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_voto_candidato
        FOREIGN KEY (Numero_Candidato) REFERENCES CANDIDATO (Numero_Candidato)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    INDEX idx_voto_candidato (Numero_Candidato)
) ENGINE = InnoDB;

-- =========================================================
-- Fim do DDL — cenário fictício, sem valor eleitoral real
-- =========================================================
