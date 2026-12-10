-- =========================================================
-- DQL — Consultas do Exercício 02 (Clínica)
-- Execute após 01_ddl.sql e 02_dml.sql.
-- =========================================================

USE CLINICA;

-- QUERY 01
-- Descrição: agenda completa das consultas, mostrando data/hora,
-- paciente, médico, especialidade e sala atual do médico.
SELECT
    co.Codigo_Consulta,
    co.Data_Horario,
    p.Nome        AS paciente,
    p.RG,
    m.Nome        AS medico,
    m.Especialidade,
    s.Numero_Sala,
    s.Andar
FROM CONSULTAS AS co
INNER JOIN PACIENTES AS p
    ON p.RG = co.RG
INNER JOIN MEDICOS AS m
    ON m.CRM = co.CRM
INNER JOIN SALA AS s
    ON s.Numero_Sala = m.Numero_Sala
ORDER BY co.Data_Horario, m.Nome;

-- QUERY 02
-- Descrição: quantidade de consultas por médico, incluindo os médicos
-- que ainda não possuem atendimentos (contagem zero).
SELECT
    m.CRM,
    m.Nome,
    m.Especialidade,
    COUNT(co.Codigo_Consulta) AS qtde_consultas
FROM MEDICOS AS m
LEFT JOIN CONSULTAS AS co
    ON co.CRM = m.CRM
GROUP BY m.CRM, m.Nome, m.Especialidade
ORDER BY qtde_consultas DESC, m.Nome;

-- QUERY 03
-- Descrição: pacientes com mais de uma consulta, em ordem decrescente
-- de quantidade de atendimentos.
SELECT
    p.RG,
    p.Nome,
    COUNT(*) AS qtde_consultas
FROM PACIENTES AS p
INNER JOIN CONSULTAS AS co
    ON co.RG = p.RG
GROUP BY p.RG, p.Nome
HAVING COUNT(*) > 1
ORDER BY qtde_consultas DESC, p.Nome;

-- QUERY 04
-- Descrição: distribuição das consultas por especialidade,
-- exibindo apenas especialidades com 5 ou mais atendimentos.
SELECT
    m.Especialidade,
    COUNT(*)                    AS qtde_consultas,
    COUNT(DISTINCT co.RG)       AS pacientes_distintos,
    COUNT(DISTINCT co.CRM)      AS medicos_envolvidos
FROM CONSULTAS AS co
INNER JOIN MEDICOS AS m
    ON m.CRM = co.CRM
GROUP BY m.Especialidade
HAVING COUNT(*) >= 5
ORDER BY qtde_consultas DESC, m.Especialidade;

-- QUERY 05
-- Descrição: médicos que não possuem nenhuma consulta cadastrada.
SELECT
    m.CRM,
    m.Nome,
    m.Especialidade,
    m.Data_Admissao
FROM MEDICOS AS m
LEFT JOIN CONSULTAS AS co
    ON co.CRM = m.CRM
WHERE co.Codigo_Consulta IS NULL
ORDER BY m.Nome;

-- =========================================================
-- Fim do DQL
-- =========================================================
