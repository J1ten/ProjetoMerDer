-- Validação — Exercício 02 (Clínica)
USE CLINICA;

SELECT 'SALA' AS tabela, COUNT(*) AS registros, 8 AS esperado FROM SALA
UNION ALL
SELECT 'MEDICOS', COUNT(*), 15 FROM MEDICOS
UNION ALL
SELECT 'PACIENTES', COUNT(*), 40 FROM PACIENTES
UNION ALL
SELECT 'FUNCIONARIOS', COUNT(*), 10 FROM FUNCIONARIOS
UNION ALL
SELECT 'CONSULTAS', COUNT(*), 80 FROM CONSULTAS;

-- Deve retornar zero linhas: consultas com médico ou paciente inexistente.
SELECT co.*
FROM CONSULTAS AS co
LEFT JOIN MEDICOS AS m ON m.CRM = co.CRM
LEFT JOIN PACIENTES AS p ON p.RG = co.RG
WHERE m.CRM IS NULL OR p.RG IS NULL;

-- Deve retornar zero linhas: médicos sem sala válida.
SELECT m.*
FROM MEDICOS AS m
LEFT JOIN SALA AS s ON s.Numero_Sala = m.Numero_Sala
WHERE s.Numero_Sala IS NULL;
