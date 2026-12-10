-- Validação — Exercício 04 (Revendedora de Carros)
USE REVENDEDORA_CARROS;

SELECT 'AUTOMOVEL' AS tabela, COUNT(*) AS registros, 40 AS esperado FROM AUTOMOVEL
UNION ALL
SELECT 'CLIENTE', COUNT(*), 30 FROM CLIENTE
UNION ALL
SELECT 'VENDEDOR', COUNT(*), 8 FROM VENDEDOR
UNION ALL
SELECT 'NEGOCIO', COUNT(*), 25 FROM NEGOCIO;

-- Deve retornar 15 automóveis disponíveis.
SELECT COUNT(*) AS automoveis_nao_vendidos
FROM AUTOMOVEL AS a
LEFT JOIN NEGOCIO AS n ON n.RENAVAM = a.RENAVAM
WHERE n.Codigo_Negocio IS NULL;

-- Deve retornar zero linhas: negócios com referências inexistentes.
SELECT n.*
FROM NEGOCIO AS n
LEFT JOIN CLIENTE AS c ON c.Codigo_Cliente = n.Codigo_Cliente
LEFT JOIN VENDEDOR AS v ON v.Codigo_Vendedor = n.Codigo_Vendedor
LEFT JOIN AUTOMOVEL AS a ON a.RENAVAM = n.RENAVAM
WHERE c.Codigo_Cliente IS NULL OR v.Codigo_Vendedor IS NULL OR a.RENAVAM IS NULL;
