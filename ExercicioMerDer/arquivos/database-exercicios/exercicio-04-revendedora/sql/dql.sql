-- =========================================================
-- DQL — Consultas do Exercício 04 (Revendedora)
-- Execute após 01_ddl.sql e 02_dml.sql.
-- =========================================================

USE REVENDEDORA_CARROS;

-- QUERY 01
-- Descrição: listar os automóveis que ainda não foram vendidos,
-- do mais caro para o mais barato (LEFT JOIN + IS NULL).
SELECT
    a.RENAVAM,
    a.Placa,
    a.Marca,
    a.Modelo,
    a.Ano_Fabricacao,
    a.Ano_Modelo,
    a.Cor,
    a.Combustivel,
    a.Preco
FROM AUTOMOVEL AS a
LEFT JOIN NEGOCIO AS n
    ON n.RENAVAM = a.RENAVAM
WHERE n.Codigo_Negocio IS NULL
ORDER BY a.Preco DESC, a.Marca, a.Modelo;

-- QUERY 02
-- Descrição: desempenho de cada vendedor, com quantidade de negócios,
-- total vendido e ticket médio.
SELECT
    v.Codigo_Vendedor,
    CONCAT(v.Nome, ' ', v.Sobrenome) AS vendedor,
    COUNT(n.Codigo_Negocio)          AS qtde_negocios,
    COALESCE(SUM(n.Preco_Pago), 0)   AS total_vendido,
    COALESCE(ROUND(AVG(n.Preco_Pago), 2), 0) AS ticket_medio
FROM VENDEDOR AS v
LEFT JOIN NEGOCIO AS n
    ON n.Codigo_Vendedor = v.Codigo_Vendedor
GROUP BY v.Codigo_Vendedor, v.Nome, v.Sobrenome
ORDER BY total_vendido DESC, vendedor;

-- QUERY 03
-- Descrição: desempenho por marca, considerando somente as marcas
-- com 3 ou mais veículos vendidos.
SELECT
    a.Marca,
    COUNT(*)                    AS qtde_vendidos,
    SUM(n.Preco_Pago)           AS total_arrecadado,
    ROUND(AVG(n.Preco_Pago), 2) AS preco_medio
FROM NEGOCIO AS n
INNER JOIN AUTOMOVEL AS a
    ON a.RENAVAM = n.RENAVAM
GROUP BY a.Marca
HAVING COUNT(*) >= 3
ORDER BY total_arrecadado DESC, a.Marca;

-- QUERY 04
-- Descrição: clientes que compraram mais de um veículo,
-- com a quantidade e o total gasto.
SELECT
    c.Codigo_Cliente,
    CONCAT(c.Nome, ' ', c.Sobrenome) AS cliente,
    COUNT(n.Codigo_Negocio)          AS qtde_compras,
    SUM(n.Preco_Pago)                AS total_gasto
FROM CLIENTE AS c
INNER JOIN NEGOCIO AS n
    ON n.Codigo_Cliente = c.Codigo_Cliente
GROUP BY c.Codigo_Cliente, c.Nome, c.Sobrenome
HAVING COUNT(*) > 1
ORDER BY qtde_compras DESC, total_gasto DESC;

-- QUERY 05
-- Descrição: total vendido e quantidade de negócios por mês em 2025.
SELECT
    YEAR(n.Data_Negocio)  AS ano,
    MONTH(n.Data_Negocio) AS mes,
    COUNT(*)              AS qtde_negocios,
    SUM(n.Preco_Pago)     AS total_vendido,
    ROUND(AVG(n.Preco_Pago), 2) AS ticket_medio
FROM NEGOCIO AS n
WHERE n.Data_Negocio BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY YEAR(n.Data_Negocio), MONTH(n.Data_Negocio)
ORDER BY ano, mes;

-- =========================================================
-- Fim do DQL
-- =========================================================
