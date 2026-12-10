-- EXERCICIO 04 | DML
-- MySQL 8.0.16+ | utf8mb4 | dados ficticios para uso academico
-- Leia o README antes de executar.

USE REVENDEDORA_CARROS;

-- Dados ficticios; RENAVAM, placa, CEP, telefone e endereco sao marcadores de teste.
INSERT INTO AUTOMOVEL (RENAVAM, Placa, Marca, Modelo, Ano_Fabricacao, Ano_Modelo, Cor, Motor, Numero_Portas, Combustivel, Preco) VALUES
    ('FICT-REN-00001', 'FICTPL-0001', 'Autovia', 'Prado', 2010, 2011, 'Prata', '1.0', 2, 'Flex', 26791.0),
    ('FICT-REN-00002', 'FICTPL-0002', 'Solmar', 'Nimbus', 2013, 2013, 'Preto', '1.4', 4, 'Gasolina', 28582.0),
    ('FICT-REN-00003', 'FICTPL-0003', 'Venturis', 'Trilha', 2016, 2017, 'Branco', '1.6', 5, 'Etanol', 30373.0),
    ('FICT-REN-00004', 'FICTPL-0004', 'Terrana', 'Orbe', 2019, 2019, 'Azul', '2.0', 2, 'Diesel', 32164.0),
    ('FICT-REN-00005', 'FICTPL-0005', 'Estelar', 'Lumen', 2022, 2023, 'Cinza', 'Eletrico', 4, 'Eletrico', 33955.0),
    ('FICT-REN-00006', 'FICTPL-0006', 'Brisana', 'Cais', 2007, 2007, 'Vermelho', '1.0', 5, 'Flex', 35746.0),
    ('FICT-REN-00007', 'FICTPL-0007', 'Autovia', 'Seta', 2010, 2011, 'Prata', '1.4', 2, 'Gasolina', 37537.0),
    ('FICT-REN-00008', 'FICTPL-0008', 'Solmar', 'Aura', 2013, 2013, 'Preto', '1.6', 4, 'Etanol', 39328.0),
    ('FICT-REN-00009', 'FICTPL-0009', 'Venturis', 'Cometa', 2016, 2017, 'Branco', '2.0', 5, 'Diesel', 41119.0),
    ('FICT-REN-00010', 'FICTPL-0010', 'Terrana', 'Nexo', 2019, 2019, 'Azul', 'Eletrico', 2, 'Eletrico', 42910.0),
    ('FICT-REN-00011', 'FICTPL-0011', 'Estelar', 'Prado', 2022, 2023, 'Cinza', '1.0', 4, 'Flex', 44701.0),
    ('FICT-REN-00012', 'FICTPL-0012', 'Brisana', 'Nimbus', 2007, 2007, 'Vermelho', '1.4', 5, 'Gasolina', 46492.0),
    ('FICT-REN-00013', 'FICTPL-0013', 'Autovia', 'Trilha', 2010, 2011, 'Prata', '1.6', 2, 'Etanol', 48283.0),
    ('FICT-REN-00014', 'FICTPL-0014', 'Solmar', 'Orbe', 2013, 2013, 'Preto', '2.0', 4, 'Diesel', 50074.0),
    ('FICT-REN-00015', 'FICTPL-0015', 'Venturis', 'Lumen', 2016, 2017, 'Branco', 'Eletrico', 5, 'Eletrico', 51865.0),
    ('FICT-REN-00016', 'FICTPL-0016', 'Terrana', 'Cais', 2019, 2019, 'Azul', '1.0', 2, 'Flex', 53656.0),
    ('FICT-REN-00017', 'FICTPL-0017', 'Estelar', 'Seta', 2022, 2023, 'Cinza', '1.4', 4, 'Gasolina', 55447.0),
    ('FICT-REN-00018', 'FICTPL-0018', 'Brisana', 'Aura', 2007, 2007, 'Vermelho', '1.6', 5, 'Etanol', 57238.0),
    ('FICT-REN-00019', 'FICTPL-0019', 'Autovia', 'Cometa', 2010, 2011, 'Prata', '2.0', 2, 'Diesel', 59029.0),
    ('FICT-REN-00020', 'FICTPL-0020', 'Solmar', 'Nexo', 2013, 2013, 'Preto', 'Eletrico', 4, 'Eletrico', 60820.0);

INSERT INTO AUTOMOVEL (RENAVAM, Placa, Marca, Modelo, Ano_Fabricacao, Ano_Modelo, Cor, Motor, Numero_Portas, Combustivel, Preco) VALUES
    ('FICT-REN-00021', 'FICTPL-0021', 'Venturis', 'Prado', 2016, 2017, 'Branco', '1.0', 5, 'Flex', 62611.0),
    ('FICT-REN-00022', 'FICTPL-0022', 'Terrana', 'Nimbus', 2019, 2019, 'Azul', '1.4', 2, 'Gasolina', 64402.0),
    ('FICT-REN-00023', 'FICTPL-0023', 'Estelar', 'Trilha', 2022, 2023, 'Cinza', '1.6', 4, 'Etanol', 66193.0),
    ('FICT-REN-00024', 'FICTPL-0024', 'Brisana', 'Orbe', 2007, 2007, 'Vermelho', '2.0', 5, 'Diesel', 67984.0),
    ('FICT-REN-00025', 'FICTPL-0025', 'Autovia', 'Lumen', 2010, 2011, 'Prata', 'Eletrico', 2, 'Eletrico', 69775.0),
    ('FICT-REN-00026', 'FICTPL-0026', 'Solmar', 'Cais', 2013, 2013, 'Preto', '1.0', 4, 'Flex', 71566.0),
    ('FICT-REN-00027', 'FICTPL-0027', 'Venturis', 'Seta', 2016, 2017, 'Branco', '1.4', 5, 'Gasolina', 73357.0),
    ('FICT-REN-00028', 'FICTPL-0028', 'Terrana', 'Aura', 2019, 2019, 'Azul', '1.6', 2, 'Etanol', 75148.0),
    ('FICT-REN-00029', 'FICTPL-0029', 'Estelar', 'Cometa', 2022, 2023, 'Cinza', '2.0', 4, 'Diesel', 76939.0),
    ('FICT-REN-00030', 'FICTPL-0030', 'Brisana', 'Nexo', 2007, 2007, 'Vermelho', 'Eletrico', 5, 'Eletrico', 78730.0),
    ('FICT-REN-00031', 'FICTPL-0031', 'Autovia', 'Prado', 2010, 2011, 'Prata', '1.0', 2, 'Flex', 80521.0),
    ('FICT-REN-00032', 'FICTPL-0032', 'Solmar', 'Nimbus', 2013, 2013, 'Preto', '1.4', 4, 'Gasolina', 82312.0),
    ('FICT-REN-00033', 'FICTPL-0033', 'Venturis', 'Trilha', 2016, 2017, 'Branco', '1.6', 5, 'Etanol', 84103.0),
    ('FICT-REN-00034', 'FICTPL-0034', 'Terrana', 'Orbe', 2019, 2019, 'Azul', '2.0', 2, 'Diesel', 85894.0),
    ('FICT-REN-00035', 'FICTPL-0035', 'Estelar', 'Lumen', 2022, 2023, 'Cinza', 'Eletrico', 4, 'Eletrico', 87685.0),
    ('FICT-REN-00036', 'FICTPL-0036', 'Brisana', 'Cais', 2007, 2007, 'Vermelho', '1.0', 5, 'Flex', 89476.0),
    ('FICT-REN-00037', 'FICTPL-0037', 'Autovia', 'Seta', 2010, 2011, 'Prata', '1.4', 2, 'Gasolina', 91267.0),
    ('FICT-REN-00038', 'FICTPL-0038', 'Solmar', 'Aura', 2013, 2013, 'Preto', '1.6', 4, 'Etanol', 93058.0),
    ('FICT-REN-00039', 'FICTPL-0039', 'Venturis', 'Cometa', 2016, 2017, 'Branco', '2.0', 5, 'Diesel', 94849.0),
    ('FICT-REN-00040', 'FICTPL-0040', 'Terrana', 'Nexo', 2019, 2019, 'Azul', 'Eletrico', 2, 'Eletrico', 96640.0);

INSERT INTO CLIENTE (Codigo_Cliente, Nome, Sobrenome, Telefone, Rua, Numero, Complemento, Bairro, Cidade, Estado, CEP) VALUES
    (1, 'Cliente Ficticio 01', 'Exemplo', 'TEL-FICT-0001', 'Rua Exemplo 01', 'SN-001', NULL, 'Bairro Ficticio 2', 'Diadema', 'SP', 'CEP-FICT-001'),
    (2, 'Cliente Ficticio 02', 'Exemplo', 'TEL-FICT-0002', 'Rua Exemplo 02', 'SN-002', NULL, 'Bairro Ficticio 3', 'Sao Paulo', 'SP', 'CEP-FICT-002'),
    (3, 'Cliente Ficticio 03', 'Exemplo', 'TEL-FICT-0003', 'Rua Exemplo 03', 'SN-003', 'Bloco 3', 'Bairro Ficticio 4', 'Santo Andre', 'SP', 'CEP-FICT-003'),
    (4, 'Cliente Ficticio 04', 'Exemplo', 'TEL-FICT-0004', 'Rua Exemplo 04', 'SN-004', NULL, 'Bairro Ficticio 5', 'Campinas', 'SP', 'CEP-FICT-004'),
    (5, 'Cliente Ficticio 05', 'Exemplo', 'TEL-FICT-0005', 'Rua Exemplo 05', 'SN-005', NULL, 'Bairro Ficticio 6', 'Santos', 'SP', 'CEP-FICT-005'),
    (6, 'Cliente Ficticio 06', 'Exemplo', 'TEL-FICT-0006', 'Rua Exemplo 06', 'SN-006', 'Bloco 6', 'Bairro Ficticio 1', 'Sorocaba', 'SP', 'CEP-FICT-006'),
    (7, 'Cliente Ficticio 07', 'Exemplo', 'TEL-FICT-0007', 'Rua Exemplo 07', 'SN-007', NULL, 'Bairro Ficticio 2', 'Diadema', 'SP', 'CEP-FICT-007'),
    (8, 'Cliente Ficticio 08', 'Exemplo', 'TEL-FICT-0008', 'Rua Exemplo 08', 'SN-008', NULL, 'Bairro Ficticio 3', 'Sao Paulo', 'SP', 'CEP-FICT-008'),
    (9, 'Cliente Ficticio 09', 'Exemplo', 'TEL-FICT-0009', 'Rua Exemplo 09', 'SN-009', 'Bloco 9', 'Bairro Ficticio 4', 'Santo Andre', 'SP', 'CEP-FICT-009'),
    (10, 'Cliente Ficticio 10', 'Exemplo', 'TEL-FICT-0010', 'Rua Exemplo 10', 'SN-010', NULL, 'Bairro Ficticio 5', 'Campinas', 'SP', 'CEP-FICT-010'),
    (11, 'Cliente Ficticio 11', 'Exemplo', 'TEL-FICT-0011', 'Rua Exemplo 11', 'SN-011', NULL, 'Bairro Ficticio 6', 'Santos', 'SP', 'CEP-FICT-011'),
    (12, 'Cliente Ficticio 12', 'Exemplo', 'TEL-FICT-0012', 'Rua Exemplo 12', 'SN-012', 'Bloco 12', 'Bairro Ficticio 1', 'Sorocaba', 'SP', 'CEP-FICT-012'),
    (13, 'Cliente Ficticio 13', 'Exemplo', 'TEL-FICT-0013', 'Rua Exemplo 13', 'SN-013', NULL, 'Bairro Ficticio 2', 'Diadema', 'SP', 'CEP-FICT-013'),
    (14, 'Cliente Ficticio 14', 'Exemplo', 'TEL-FICT-0014', 'Rua Exemplo 14', 'SN-014', NULL, 'Bairro Ficticio 3', 'Sao Paulo', 'SP', 'CEP-FICT-014'),
    (15, 'Cliente Ficticio 15', 'Exemplo', 'TEL-FICT-0015', 'Rua Exemplo 15', 'SN-015', 'Bloco 15', 'Bairro Ficticio 4', 'Santo Andre', 'SP', 'CEP-FICT-015'),
    (16, 'Cliente Ficticio 16', 'Exemplo', 'TEL-FICT-0016', 'Rua Exemplo 16', 'SN-016', NULL, 'Bairro Ficticio 5', 'Campinas', 'SP', 'CEP-FICT-016'),
    (17, 'Cliente Ficticio 17', 'Exemplo', 'TEL-FICT-0017', 'Rua Exemplo 17', 'SN-017', NULL, 'Bairro Ficticio 6', 'Santos', 'SP', 'CEP-FICT-017'),
    (18, 'Cliente Ficticio 18', 'Exemplo', 'TEL-FICT-0018', 'Rua Exemplo 18', 'SN-018', 'Bloco 18', 'Bairro Ficticio 1', 'Sorocaba', 'SP', 'CEP-FICT-018'),
    (19, 'Cliente Ficticio 19', 'Exemplo', 'TEL-FICT-0019', 'Rua Exemplo 19', 'SN-019', NULL, 'Bairro Ficticio 2', 'Diadema', 'SP', 'CEP-FICT-019'),
    (20, 'Cliente Ficticio 20', 'Exemplo', 'TEL-FICT-0020', 'Rua Exemplo 20', 'SN-020', NULL, 'Bairro Ficticio 3', 'Sao Paulo', 'SP', 'CEP-FICT-020');

INSERT INTO CLIENTE (Codigo_Cliente, Nome, Sobrenome, Telefone, Rua, Numero, Complemento, Bairro, Cidade, Estado, CEP) VALUES
    (21, 'Cliente Ficticio 21', 'Exemplo', 'TEL-FICT-0021', 'Rua Exemplo 21', 'SN-021', 'Bloco 21', 'Bairro Ficticio 4', 'Santo Andre', 'SP', 'CEP-FICT-021'),
    (22, 'Cliente Ficticio 22', 'Exemplo', 'TEL-FICT-0022', 'Rua Exemplo 22', 'SN-022', NULL, 'Bairro Ficticio 5', 'Campinas', 'SP', 'CEP-FICT-022'),
    (23, 'Cliente Ficticio 23', 'Exemplo', 'TEL-FICT-0023', 'Rua Exemplo 23', 'SN-023', NULL, 'Bairro Ficticio 6', 'Santos', 'SP', 'CEP-FICT-023'),
    (24, 'Cliente Ficticio 24', 'Exemplo', 'TEL-FICT-0024', 'Rua Exemplo 24', 'SN-024', 'Bloco 24', 'Bairro Ficticio 1', 'Sorocaba', 'SP', 'CEP-FICT-024'),
    (25, 'Cliente Ficticio 25', 'Exemplo', 'TEL-FICT-0025', 'Rua Exemplo 25', 'SN-025', NULL, 'Bairro Ficticio 2', 'Diadema', 'SP', 'CEP-FICT-025'),
    (26, 'Cliente Ficticio 26', 'Exemplo', 'TEL-FICT-0026', 'Rua Exemplo 26', 'SN-026', NULL, 'Bairro Ficticio 3', 'Sao Paulo', 'SP', 'CEP-FICT-026'),
    (27, 'Cliente Ficticio 27', 'Exemplo', 'TEL-FICT-0027', 'Rua Exemplo 27', 'SN-027', 'Bloco 27', 'Bairro Ficticio 4', 'Santo Andre', 'SP', 'CEP-FICT-027'),
    (28, 'Cliente Ficticio 28', 'Exemplo', 'TEL-FICT-0028', 'Rua Exemplo 28', 'SN-028', NULL, 'Bairro Ficticio 5', 'Campinas', 'SP', 'CEP-FICT-028'),
    (29, 'Cliente Ficticio 29', 'Exemplo', 'TEL-FICT-0029', 'Rua Exemplo 29', 'SN-029', NULL, 'Bairro Ficticio 6', 'Santos', 'SP', 'CEP-FICT-029'),
    (30, 'Cliente Ficticio 30', 'Exemplo', 'TEL-FICT-0030', 'Rua Exemplo 30', 'SN-030', 'Bloco 30', 'Bairro Ficticio 1', 'Sorocaba', 'SP', 'CEP-FICT-030');

INSERT INTO VENDEDOR (Codigo_Vendedor, Nome, Sobrenome, Telefone, Rua, Numero, Complemento, Bairro, Cidade, Estado, CEP, Data_Admissao, Salario_Fixo) VALUES
    (1, 'Vendedor Ficticio 01', 'Exemplo', 'TEL-VEND-0001', 'Rua Comercial 01', 'SN-V001', NULL, 'Setor Ficticio 2', 'Diadema', 'SP', 'CEP-VEND-001', '2018-02-04', 2720),
    (2, 'Vendedor Ficticio 02', 'Exemplo', 'TEL-VEND-0002', 'Rua Comercial 02', 'SN-V002', NULL, 'Setor Ficticio 3', 'Sao Paulo', 'SP', 'CEP-VEND-002', '2019-03-07', 2940),
    (3, 'Vendedor Ficticio 03', 'Exemplo', 'TEL-VEND-0003', 'Rua Comercial 03', 'SN-V003', NULL, 'Setor Ficticio 4', 'Santo Andre', 'SP', 'CEP-VEND-003', '2020-04-10', 3160),
    (4, 'Vendedor Ficticio 04', 'Exemplo', 'TEL-VEND-0004', 'Rua Comercial 04', 'SN-V004', NULL, 'Setor Ficticio 1', 'Campinas', 'SP', 'CEP-VEND-004', '2021-05-13', 3380),
    (5, 'Vendedor Ficticio 05', 'Exemplo', 'TEL-VEND-0005', 'Rua Comercial 05', 'SN-V005', NULL, 'Setor Ficticio 2', 'Santos', 'SP', 'CEP-VEND-005', '2022-06-16', 3600),
    (6, 'Vendedor Ficticio 06', 'Exemplo', 'TEL-VEND-0006', 'Rua Comercial 06', 'SN-V006', NULL, 'Setor Ficticio 3', 'Sorocaba', 'SP', 'CEP-VEND-006', '2023-07-19', 3820),
    (7, 'Vendedor Ficticio 07', 'Exemplo', 'TEL-VEND-0007', 'Rua Comercial 07', 'SN-V007', NULL, 'Setor Ficticio 4', 'Diadema', 'SP', 'CEP-VEND-007', '2017-08-22', 4040),
    (8, 'Vendedor Ficticio 08', 'Exemplo', 'TEL-VEND-0008', 'Rua Comercial 08', 'SN-V008', NULL, 'Setor Ficticio 1', 'Sao Paulo', 'SP', 'CEP-VEND-008', '2018-09-25', 4260);

INSERT INTO NEGOCIO (Codigo_Negocio, Data_Negocio, Preco_Pago, Codigo_Cliente, Codigo_Vendedor, RENAVAM) VALUES
    (1, '2025-01-05', 25451.45, 1, 1, 'FICT-REN-00001'),
    (2, '2025-01-12', 27152.90, 2, 2, 'FICT-REN-00002'),
    (3, '2025-01-19', 28854.35, 3, 3, 'FICT-REN-00003'),
    (4, '2025-01-26', 30555.80, 4, 4, 'FICT-REN-00004'),
    (5, '2025-02-02', 32257.25, 5, 5, 'FICT-REN-00005'),
    (6, '2025-02-09', 33958.70, 6, 6, 'FICT-REN-00006'),
    (7, '2025-02-16', 35660.15, 7, 7, 'FICT-REN-00007'),
    (8, '2025-02-23', 37361.60, 8, 8, 'FICT-REN-00008'),
    (9, '2025-03-02', 39063.05, 9, 1, 'FICT-REN-00009'),
    (10, '2025-03-09', 40764.50, 10, 2, 'FICT-REN-00010'),
    (11, '2025-03-16', 42465.95, 1, 3, 'FICT-REN-00011'),
    (12, '2025-03-23', 44167.40, 2, 4, 'FICT-REN-00012'),
    (13, '2025-03-30', 45868.85, 3, 5, 'FICT-REN-00013'),
    (14, '2025-04-06', 47570.30, 4, 6, 'FICT-REN-00014'),
    (15, '2025-04-13', 49271.75, 5, 7, 'FICT-REN-00015'),
    (16, '2025-04-20', 50973.20, 6, 8, 'FICT-REN-00016'),
    (17, '2025-04-27', 52674.65, 7, 1, 'FICT-REN-00017'),
    (18, '2025-05-04', 54376.10, 8, 2, 'FICT-REN-00018'),
    (19, '2025-05-11', 56077.55, 9, 3, 'FICT-REN-00019'),
    (20, '2025-05-18', 57779.00, 10, 4, 'FICT-REN-00020'),
    (21, '2025-05-25', 59480.45, 11, 5, 'FICT-REN-00021'),
    (22, '2025-06-01', 61181.90, 12, 6, 'FICT-REN-00022'),
    (23, '2025-06-08', 62883.35, 13, 7, 'FICT-REN-00023'),
    (24, '2025-06-15', 64584.80, 14, 8, 'FICT-REN-00024'),
    (25, '2025-06-22', 66286.25, 15, 1, 'FICT-REN-00025');

-- UPDATE: preco de automovel ficticio ainda nao negociado.
UPDATE AUTOMOVEL SET Preco = Preco + 1500.00 WHERE RENAVAM = 'FICT-REN-00030';

-- DELETE: cadastro adicionado somente para demonstrar exclusao segura.
INSERT INTO CLIENTE (Codigo_Cliente, Nome, Sobrenome, Telefone, Rua, Numero, Bairro, Cidade, Estado, CEP)
VALUES (31, 'Cliente Temporario Ficticio', 'Exemplo', 'TEL-FICT-0031', 'Rua Exemplo Temporaria', 'SN-031', 'Bairro Teste', 'Diadema', 'SP', 'CEP-FICT-031');
DELETE FROM CLIENTE WHERE Codigo_Cliente = 31;
