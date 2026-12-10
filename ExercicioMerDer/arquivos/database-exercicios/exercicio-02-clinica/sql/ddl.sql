-- =========================================================
-- DDL — Clínica
-- Banco: CLINICA
-- Requisitos: MySQL 8.0.16+ (CHECK efetivo)
-- =========================================================

CREATE DATABASE IF NOT EXISTS CLINICA
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_general_ci;

USE CLINICA;

-- Recria apenas as tabelas deste exercício.
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS CONSULTAS;
DROP TABLE IF EXISTS MEDICOS;
DROP TABLE IF EXISTS PACIENTES;
DROP TABLE IF EXISTS FUNCIONARIOS;
DROP TABLE IF EXISTS SALA;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE SALA (
    Numero_Sala INT NOT NULL,
    Andar       INT NOT NULL,
    CONSTRAINT pk_sala PRIMARY KEY (Numero_Sala),
    CONSTRAINT uq_sala_andar UNIQUE (Andar),
    CONSTRAINT ck_sala_andar CHECK (Andar BETWEEN 1 AND 50)
) ENGINE = InnoDB;

CREATE TABLE MEDICOS (
    CRM           VARCHAR(20)  NOT NULL,
    Nome          VARCHAR(100) NOT NULL,
    Idade         INT          NOT NULL,
    Especialidade VARCHAR(40)  NOT NULL,
    CPF           VARCHAR(20)  NOT NULL,
    Data_Admissao DATE         NOT NULL,
    Numero_Sala   INT          NOT NULL,
    CONSTRAINT pk_medicos PRIMARY KEY (CRM),
    CONSTRAINT uq_medicos_cpf UNIQUE (CPF),
    CONSTRAINT ck_medicos_idade CHECK (Idade BETWEEN 18 AND 100),
    CONSTRAINT fk_medicos_sala
        FOREIGN KEY (Numero_Sala) REFERENCES SALA (Numero_Sala)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    INDEX idx_medicos_especialidade (Especialidade)
) ENGINE = InnoDB;

CREATE TABLE PACIENTES (
    RG              VARCHAR(20)  NOT NULL,
    Nome            VARCHAR(100) NOT NULL,
    Data_Nascimento DATE         NOT NULL,
    Cidade          VARCHAR(80)  NOT NULL,
    Doenca          VARCHAR(100) NOT NULL,
    Plano_Saude     VARCHAR(60)  NOT NULL,
    CONSTRAINT pk_pacientes PRIMARY KEY (RG)
) ENGINE = InnoDB;

CREATE TABLE FUNCIONARIOS (
    Matricula       VARCHAR(20)   NOT NULL,
    Nome            VARCHAR(100)  NOT NULL,
    Data_Nascimento DATE          NOT NULL,
    Data_Admissao   DATE          NOT NULL,
    Cargo           VARCHAR(60)   NOT NULL,
    Salario         DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_funcionarios PRIMARY KEY (Matricula),
    CONSTRAINT ck_funcionarios_salario CHECK (Salario >= 0)
) ENGINE = InnoDB;

CREATE TABLE CONSULTAS (
    Codigo_Consulta INT         NOT NULL,
    Data_Horario    DATETIME    NOT NULL,
    CRM             VARCHAR(20) NOT NULL,
    RG              VARCHAR(20) NOT NULL,
    CONSTRAINT pk_consultas PRIMARY KEY (Codigo_Consulta),
    CONSTRAINT uq_consultas_agenda UNIQUE (CRM, Data_Horario),
    CONSTRAINT fk_consultas_medico
        FOREIGN KEY (CRM) REFERENCES MEDICOS (CRM)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_consultas_paciente
        FOREIGN KEY (RG) REFERENCES PACIENTES (RG)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    INDEX idx_consultas_data (Data_Horario),
    INDEX idx_consultas_paciente (RG)
) ENGINE = InnoDB;

-- =========================================================
-- Fim do DDL
-- =========================================================
