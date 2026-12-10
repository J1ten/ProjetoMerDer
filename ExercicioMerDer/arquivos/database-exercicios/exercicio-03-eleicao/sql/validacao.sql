-- Validação — Exercício 03 (Eleição Fictícia)
USE ELEICAO;

SELECT 'CARGO' AS tabela, COUNT(*) AS registros, 4 AS esperado FROM CARGO
UNION ALL
SELECT 'PARTIDO', COUNT(*), 8 FROM PARTIDO
UNION ALL
SELECT 'CANDIDATO', COUNT(*), 30 FROM CANDIDATO
UNION ALL
SELECT 'ELEITOR', COUNT(*), 100 FROM ELEITOR
UNION ALL
SELECT 'VOTO', COUNT(*), 92 FROM VOTO;

-- Deve retornar zero linhas: votos com eleitor ou candidato inexistente.
SELECT v.*
FROM VOTO AS v
LEFT JOIN ELEITOR AS e ON e.Titulo_Eleitor = v.Titulo_Eleitor
LEFT JOIN CANDIDATO AS c ON c.Numero_Candidato = v.Numero_Candidato
WHERE e.Titulo_Eleitor IS NULL OR c.Numero_Candidato IS NULL;

-- Deve retornar zero linhas: candidatos com cargo ou partido inexistente.
SELECT c.*
FROM CANDIDATO AS c
LEFT JOIN CARGO AS cg ON cg.Codigo_Cargo = c.Codigo_Cargo
LEFT JOIN PARTIDO AS p ON p.Codigo_Partido = c.Codigo_Partido
WHERE cg.Codigo_Cargo IS NULL OR p.Codigo_Partido IS NULL;
