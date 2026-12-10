-- Validação — Exercício 01 (Catálogo Musical)
USE CATALOGO_MUSICAL;

SELECT 'CD' AS tabela, COUNT(*) AS registros, 12 AS esperado FROM CD
UNION ALL
SELECT 'CANTOR', COUNT(*), 15 FROM CANTOR
UNION ALL
SELECT 'MUSICA', COUNT(*), 64 FROM MUSICA;

-- Deve retornar zero linhas: músicas sem CD ou sem cantor.
SELECT m.*
FROM MUSICA AS m
LEFT JOIN CD AS cd ON cd.cod_cd = m.cod_cd
LEFT JOIN CANTOR AS c ON c.cod_cantor = m.cod_cantor
WHERE cd.cod_cd IS NULL OR c.cod_cantor IS NULL;

-- Deve retornar zero linhas: faixas com duração inválida.
SELECT * FROM MUSICA WHERE tempo_segundos <= 0 OR numero_musica <= 0;
