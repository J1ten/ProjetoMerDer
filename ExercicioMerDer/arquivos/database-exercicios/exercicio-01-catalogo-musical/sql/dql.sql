-- =========================================================
-- DQL — Consultas do Exercício 01 (Catálogo Musical)
-- Execute após 01_ddl.sql e 02_dml.sql.
-- =========================================================

USE CATALOGO_MUSICAL;

-- QUERY 01
-- Descrição: listar todas as faixas de cada CD, com número da faixa,
-- título, intérprete e duração, em ordem de CD e de faixa.
SELECT
    cd.cod_cd,
    cd.nome                       AS nome_cd,
    m.numero_musica,
    m.titulo,
    c.nome                        AS interprete,
    m.tempo_segundos,
    SEC_TO_TIME(m.tempo_segundos) AS duracao
FROM CD AS cd
INNER JOIN MUSICA AS m
    ON m.cod_cd = cd.cod_cd
INNER JOIN CANTOR AS c
    ON c.cod_cantor = m.cod_cantor
ORDER BY cd.cod_cd, m.numero_musica;

-- QUERY 02
-- Descrição: listar as músicas com duração superior a 5 minutos (300 s),
-- da mais longa para a mais curta.
SELECT
    m.titulo,
    c.nome                        AS interprete,
    m.tempo_segundos,
    SEC_TO_TIME(m.tempo_segundos) AS duracao
FROM MUSICA AS m
INNER JOIN CANTOR AS c
    ON c.cod_cantor = m.cod_cantor
WHERE m.tempo_segundos > 300
ORDER BY m.tempo_segundos DESC, m.titulo;

-- QUERY 03
-- Descrição: quantidade de faixas e duração total por CD,
-- mostrando somente CDs com 5 ou mais faixas.
SELECT
    cd.cod_cd,
    cd.nome                              AS nome_cd,
    COUNT(*)                             AS qtde_faixas,
    SEC_TO_TIME(SUM(m.tempo_segundos))   AS duracao_total
FROM CD AS cd
INNER JOIN MUSICA AS m
    ON m.cod_cd = cd.cod_cd
GROUP BY cd.cod_cd, cd.nome
HAVING COUNT(*) >= 5
ORDER BY qtde_faixas DESC, cd.nome;

-- QUERY 04
-- Descrição: cantores com mais de 4 faixas gravadas, com a quantidade
-- de faixas e a duração média em segundos.
SELECT
    c.cod_cantor,
    c.nome,
    COUNT(*)                                  AS qtde_faixas,
    ROUND(AVG(m.tempo_segundos), 1)           AS media_segundos
FROM CANTOR AS c
INNER JOIN MUSICA AS m
    ON m.cod_cantor = c.cod_cantor
GROUP BY c.cod_cantor, c.nome
HAVING COUNT(*) > 4
ORDER BY qtde_faixas DESC, c.nome;

-- QUERY 05
-- Descrição: listar as faixas com duração acima da média geral do catálogo,
-- identificando o CD e o intérprete (subconsulta).
SELECT
    m.titulo,
    cd.nome                       AS nome_cd,
    c.nome                        AS interprete,
    m.tempo_segundos,
    SEC_TO_TIME(m.tempo_segundos) AS duracao
FROM MUSICA AS m
INNER JOIN CD AS cd
    ON cd.cod_cd = m.cod_cd
INNER JOIN CANTOR AS c
    ON c.cod_cantor = m.cod_cantor
WHERE m.tempo_segundos > (
    SELECT AVG(tempo_segundos)
    FROM MUSICA
)
ORDER BY m.tempo_segundos DESC, m.titulo;

-- =========================================================
-- Fim do DQL
-- =========================================================
