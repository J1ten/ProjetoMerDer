-- =========================================================
-- DDL — Revendedora de Carros Usados
-- Banco: REVENDEDORA_CARROS
-- Requisitos: MySQL 8.0.16+ (CHECK efetivo)
-- =========================================================

CREATE DATABASE IF NOT EXISTS REVENDEDORA_CARROS
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_general_ci;

USE REVENDEDORA_CARROS;

-- Recria apenas as tabelas deste exercício.
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS NEGOCIO;
DROP TABLE IF EXISTS AUTOMOVEL;
DROP TABLE IF EXISTS CLIENTE;
DROP TABLE IF EXISTS VENDEDOR;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE AUTOMOVEL (
    RENAVAM         VARCHAR(20)   NOT NULL,
    Placa           VARCHAR(15)   NOT NULL,
    Marca           VARCHAR(40)   NOT NULL,
    Modelo          VARCHAR(60)   NOT NULL,
    Ano_Fabricacao  SMALLINT      NOT NULL,
    Ano_Modelo      SMALLINT      NOT NULL,
    Cor             VARCHAR(30)   NOT NULL,
    Motor           VARCHAR(20)   NOT NULL,
    Numero_Portas   TINYINT       NOT NULL,
    Combustivel     VARCHAR(20)   NOT NULL,
    Preco           DECIMAL(12,2) NOT NULL,
    CONSTRAINT pk_automovel PRIMARY KEY (RENAVAM),
    CONSTRAINT uq_automovel_placa UNIQUE (Placa),
    CONSTRAINT ck_automovel_preco CHECK (Preco >= 0),
    CONSTRAINT ck_automovel_portas CHECK (Numero_Portas BETWEEN 2 AND 5),
    CONSTRAINT ck_automovel_ano_fab CHECK (Ano_Fabricacao BETWEEN 1900 AND 2100),
    CONSTRAINT ck_automovel_ano_modelo CHECK (Ano_Modelo >= Ano_Fabricacao),
    INDEX idx_automovel_marca (Marca),
    INDEX idx_automovel_modelo (Modelo)
) ENGINE = InnoDB;

CREATE TABLE CLIENTE (
    Codigo_Cliente INT          NOT NULL,
    Nome           VARCHAR(60)  NOT NULL,
    Sobrenome      VARCHAR(60)  NOT NULL,
    Telefone       VARCHAR(20)  NOT NULL,
    Rua            VARCHAR(100) NOT NULL,
    Numero         VARCHAR(10)  NOT NULL,
    Complemento    VARCHAR(60)  NULL,
    Bairro         VARCHAR(60)  NOT NULL,
    Cidade         VARCHAR(60)  NOT NULL,
    Estado         CHAR(2)      NOT NULL,
    CEP            VARCHAR(12)  NOT NULL,
    CONSTRAINT pk_cliente PRIMARY KEY (Codigo_Cliente),
    CONSTRAINT uq_cliente_telefone UNIQUE (Telefone),
    CONSTRAINT ck_cliente_estado CHECK (CHAR_LENGTH(Estado) = 2)
) ENGINE = InnoDB;

CREATE TABLE VENDEDOR (
    Codigo_Vendedor INT           NOT NULL,
    Nome            VARCHAR(60)   NOT NULL,
    Sobrenome       VARCHAR(60)   NOT NULL,
    Telefone        VARCHAR(20)   NOT NULL,
    Rua             VARCHAR(100)  NOT NULL,
    Numero          VARCHAR(10)   NOT NULL,
    Complemento     VARCHAR(60)   NULL,
    Bairro          VARCHAR(60)   NOT NULL,
    Cidade          VARCHAR(60)   NOT NULL,
    Estado          CHAR(2)       NOT NULL,
    CEP             VARCHAR(12)   NOT NULL,
    Data_Admissao   DATE          NOT NULL,
    Salario_Fixo    DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_vendedor PRIMARY KEY (Codigo_Vendedor),
    CONSTRAINT uq_vendedor_telefone UNIQUE (Telefone),
    CONSTRAINT ck_vendedor_salario CHECK (Salario_Fixo >= 0),
    CONSTRAINT ck_vendedor_estado CHECK (CHAR_LENGTH(Estado) = 2)
) ENGINE = InnoDB;

CREATE TABLE NEGOCIO (
    Codigo_Negocio  INT           NOT NULL,
    Data_Negocio    DATE          NOT NULL,
    Preco_Pago      DECIMAL(12,2) NOT NULL,
    Codigo_Cliente  INT           NOT NULL,
    Codigo_Vendedor INT           NOT NULL,
    RENAVAM         VARCHAR(20)   NOT NULL,
    CONSTRAINT pk_negocio PRIMARY KEY (Codigo_Negocio),
    CONSTRAINT uq_negocio_renavam UNIQUE (RENAVAM),
    CONSTRAINT ck_negocio_preco CHECK (Preco_Pago >= 0),
    CONSTRAINT fk_negocio_cliente
        FOREIGN KEY (Codigo_Cliente) REFERENCES CLIENTE (Codigo_Cliente)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_negocio_vendedor
        FOREIGN KEY (Codigo_Vendedor) REFERENCES VENDEDOR (Codigo_Vendedor)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_negocio_automovel
        FOREIGN KEY (RENAVAM) REFERENCES AUTOMOVEL (RENAVAM)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    INDEX idx_negocio_data (Data_Negocio),
    INDEX idx_negocio_cliente (Codigo_Cliente),
    INDEX idx_negocio_vendedor (Codigo_Vendedor)
) ENGINE = InnoDB;

-- =========================================================
-- Fim do DDL
-- =========================================================
