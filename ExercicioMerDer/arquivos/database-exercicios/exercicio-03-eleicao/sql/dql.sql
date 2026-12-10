-- =========================================================
-- DQL — Consultas do Exercício 03 (Eleição Fictícia)
-- Execute após 01_ddl.sql e 02_dml.sql.
-- ATENÇÃO: resultados meramente acadêmicos, sem valor oficial.
-- =========================================================

USE ELEICAO;

-- QUERY 01
-- Descrição: listar os candidatos com seu cargo e seu partido,
-- em ordem de cargo e de nome.
SELECT
    ca.Numero_Candidato,
    ca.Nome           AS candidato,
    cg.Nome_Cargo,
    p.Sigla           AS partido_sigla,
    p.Nome            AS partido_nome
FROM CANDIDATO AS ca
INNER JOIN CARGO AS cg
    ON cg.Codigo_Cargo = ca.Codigo_Cargo
INNER JOIN PARTIDO AS p
    ON p.Codigo_Partido = ca.Codigo_Partido
ORDER BY cg.Nome_Cargo, ca.Nome;

-- QUERY 02
-- Descrição: total de votos por candidato, incluindo candidatos
-- que ainda não receberam nenhum voto (contagem zero).
SELECT
    ca.Numero_Candidato,
    ca.Nome,
    cg.Nome_Cargo,
    COUNT(v.Titulo_Eleitor) AS total_votos
FROM CANDIDATO AS ca
INNER JOIN CARGO AS cg
    ON cg.Codigo_Cargo = ca.Codigo_Cargo
LEFT JOIN VOTO AS v
    ON v.Numero_Candidato = ca.Numero_Candidato
GROUP BY ca.Numero_Candidato, ca.Nome, cg.Nome_Cargo
ORDER BY total_votos DESC, ca.Nome;

-- QUERY 03
-- Descrição: total de votos por partido, incluindo partidos sem voto.
SELECT
    p.Codigo_Partido,
    p.Sigla,
    p.Nome,
    COUNT(v.Titulo_Eleitor) AS total_votos
FROM PARTIDO AS p
LEFT JOIN CANDIDATO AS ca
    ON ca.Codigo_Partido = p.Codigo_Partido
LEFT JOIN VOTO AS v
    ON v.Numero_Candidato = ca.Numero_Candidato
GROUP BY p.Codigo_Partido, p.Sigla, p.Nome
ORDER BY total_votos DESC, p.Sigla;

-- QUERY 04
-- Descrição: eleitores que ainda não registraram voto.
SELECT
    e.Titulo_Eleitor,
    e.Nome,
    e.Zona_Eleitoral,
    e.Sessao_Eleitoral
FROM ELEITOR AS e
LEFT JOIN VOTO AS v
    ON v.Titulo_Eleitor = e.Titulo_Eleitor
WHERE v.Titulo_Eleitor IS NULL
ORDER BY e.Nome;

-- QUERY 05
-- Descrição: candidato mais votado de cada cargo (empate resolvido
-- pelo nome). Usa CTE e window function do MySQL 8.
WITH votos_por_candidato AS (
    SELECT
        ca.Numero_Candidato,
        ca.Nome,
        ca.Codigo_Cargo,
        COUNT(v.Titulo_Eleitor) AS total_votos
    FROM CANDIDATO AS ca
    LEFT JOIN VOTO AS v
        ON v.Numero_Candidato = ca.Numero_Candidato
    GROUP BY ca.Numero_Candidato, ca.Nome, ca.Codigo_Cargo
),
ranking AS (
    SELECT
        vpc.*,
        ROW_NUMBER() OVER (
            PARTITION BY vpc.Codigo_Cargo
            ORDER BY vpc.total_votos DESC, vpc.Nome
        ) AS posicao
    FROM votos_por_candidato AS vpc
)
SELECT
    cg.Nome_Cargo,
    r.Nome             AS candidato_mais_votado,
    r.total_votos
FROM ranking AS r
INNER JOIN CARGO AS cg
    ON cg.Codigo_Cargo = r.Codigo_Cargo
WHERE r.posicao = 1
ORDER BY cg.Nome_Cargo;

-- =========================================================
-- Fim do DQL — cenário fictício, sem valor eleitoral real
-- =========================================================
