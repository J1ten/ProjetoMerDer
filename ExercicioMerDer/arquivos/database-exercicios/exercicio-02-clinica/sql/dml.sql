-- =========================================================
-- DML — Clínica
-- Banco: CLINICA
-- Massa fictícia para uso acadêmico.
-- Execute após 01_ddl.sql e uma única vez.
-- =========================================================

USE CLINICA;
SET NAMES utf8mb4;

-- 1) Salas (8 andares, uma sala por andar neste modelo)
INSERT INTO SALA (Numero_Sala, Andar) VALUES
    (1, 1),
    (2, 2),
    (3, 3),
    (4, 4),
    (5, 5),
    (6, 6),
    (7, 7),
    (8, 8);

-- 2) Médicos (15; os médicos 13 a 15 ficarão sem consultas)
INSERT INTO MEDICOS (CRM, Nome, Idade, Especialidade, CPF, Data_Admissao, Numero_Sala) VALUES
    ('CRM-FICT-0001', 'Medico Ficticio 01', 35, 'Cardiologia', 'CPF-FICT-0001', '2009-04-08', 1),
    ('CRM-FICT-0002', 'Medico Ficticio 02', 40, 'Pediatria', 'CPF-FICT-0002', '2010-07-15', 2),
    ('CRM-FICT-0003', 'Medico Ficticio 03', 45, 'Ortopedia', 'CPF-FICT-0003', '2011-10-22', 3),
    ('CRM-FICT-0004', 'Medico Ficticio 04', 50, 'Dermatologia', 'CPF-FICT-0004', '2012-01-02', 4),
    ('CRM-FICT-0005', 'Medico Ficticio 05', 55, 'Clinica Geral', 'CPF-FICT-0005', '2013-04-09', 5),
    ('CRM-FICT-0006', 'Medico Ficticio 06', 60, 'Neurologia', 'CPF-FICT-0006', '2014-07-16', 6),
    ('CRM-FICT-0007', 'Medico Ficticio 07', 65, 'Ginecologia', 'CPF-FICT-0007', '2015-10-23', 7),
    ('CRM-FICT-0008', 'Medico Ficticio 08', 34, 'Cardiologia', 'CPF-FICT-0008', '2016-01-03', 8),
    ('CRM-FICT-0009', 'Medico Ficticio 09', 39, 'Pediatria', 'CPF-FICT-0009', '2017-04-10', 1),
    ('CRM-FICT-0010', 'Medico Ficticio 10', 44, 'Ortopedia', 'CPF-FICT-0010', '2018-07-17', 2),
    ('CRM-FICT-0011', 'Medico Ficticio 11', 49, 'Dermatologia', 'CPF-FICT-0011', '2019-10-24', 3),
    ('CRM-FICT-0012', 'Medico Ficticio 12', 54, 'Clinica Geral', 'CPF-FICT-0012', '2008-01-04', 4),
    ('CRM-FICT-0013', 'Medico Ficticio 13', 59, 'Neurologia', 'CPF-FICT-0013', '2009-04-11', 5),
    ('CRM-FICT-0014', 'Medico Ficticio 14', 64, 'Ginecologia', 'CPF-FICT-0014', '2010-07-18', 6),
    ('CRM-FICT-0015', 'Medico Ficticio 15', 33, 'Cardiologia', 'CPF-FICT-0015', '2011-10-25', 7);

-- 3) Pacientes (40 fictícios)
INSERT INTO PACIENTES (RG, Nome, Data_Nascimento, Cidade, Doenca, Plano_Saude) VALUES
    ('RG-FICT-0001', 'Paciente Ficticio 01', '1946-09-10', 'Sao Paulo', 'Hipertensao', 'Plano Ficticio Bronze'),
    ('RG-FICT-0002', 'Paciente Ficticio 02', '1948-05-19', 'Campinas', 'Diabetes', 'Plano Ficticio Prata'),
    ('RG-FICT-0003', 'Paciente Ficticio 03', '1950-01-26', 'Santos', 'Asma', 'Plano Ficticio Ouro'),
    ('RG-FICT-0004', 'Paciente Ficticio 04', '1951-10-05', 'Sorocaba', 'Gripe', 'Plano Ficticio Familiar'),
    ('RG-FICT-0005', 'Paciente Ficticio 05', '1953-06-13', 'Diadema', 'Alergia', 'Sem plano'),
    ('RG-FICT-0006', 'Paciente Ficticio 06', '1955-02-20', 'Santo Andre', 'Dor lombar', 'Plano Ficticio Bronze'),
    ('RG-FICT-0007', 'Paciente Ficticio 07', '1956-10-29', 'Guarulhos', 'Enxaqueca', 'Plano Ficticio Prata'),
    ('RG-FICT-0008', 'Paciente Ficticio 08', '1958-07-08', 'Osasco', 'Gastrite', 'Plano Ficticio Ouro'),
    ('RG-FICT-0009', 'Paciente Ficticio 09', '1960-03-16', 'Sao Paulo', 'Rinite', 'Plano Ficticio Familiar'),
    ('RG-FICT-0010', 'Paciente Ficticio 10', '1961-11-23', 'Campinas', 'Ansiedade', 'Sem plano'),
    ('RG-FICT-0011', 'Paciente Ficticio 11', '1963-08-02', 'Santos', 'Hipertensao', 'Plano Ficticio Bronze'),
    ('RG-FICT-0012', 'Paciente Ficticio 12', '1965-04-10', 'Sorocaba', 'Diabetes', 'Plano Ficticio Prata'),
    ('RG-FICT-0013', 'Paciente Ficticio 13', '1966-12-18', 'Diadema', 'Asma', 'Plano Ficticio Ouro'),
    ('RG-FICT-0014', 'Paciente Ficticio 14', '1968-08-26', 'Santo Andre', 'Gripe', 'Plano Ficticio Familiar'),
    ('RG-FICT-0015', 'Paciente Ficticio 15', '1970-05-05', 'Guarulhos', 'Alergia', 'Sem plano'),
    ('RG-FICT-0016', 'Paciente Ficticio 16', '1972-01-12', 'Osasco', 'Dor lombar', 'Plano Ficticio Bronze'),
    ('RG-FICT-0017', 'Paciente Ficticio 17', '1973-09-20', 'Sao Paulo', 'Enxaqueca', 'Plano Ficticio Prata'),
    ('RG-FICT-0018', 'Paciente Ficticio 18', '1975-05-30', 'Campinas', 'Gastrite', 'Plano Ficticio Ouro'),
    ('RG-FICT-0019', 'Paciente Ficticio 19', '1977-02-05', 'Santos', 'Rinite', 'Plano Ficticio Familiar'),
    ('RG-FICT-0020', 'Paciente Ficticio 20', '1978-10-15', 'Sorocaba', 'Ansiedade', 'Sem plano'),
    ('RG-FICT-0021', 'Paciente Ficticio 21', '1980-06-23', 'Diadema', 'Hipertensao', 'Plano Ficticio Bronze'),
    ('RG-FICT-0022', 'Paciente Ficticio 22', '1982-03-02', 'Santo Andre', 'Diabetes', 'Plano Ficticio Prata'),
    ('RG-FICT-0023', 'Paciente Ficticio 23', '1983-11-09', 'Guarulhos', 'Asma', 'Plano Ficticio Ouro'),
    ('RG-FICT-0024', 'Paciente Ficticio 24', '1985-07-18', 'Osasco', 'Gripe', 'Plano Ficticio Familiar'),
    ('RG-FICT-0025', 'Paciente Ficticio 25', '1987-03-27', 'Sao Paulo', 'Alergia', 'Sem plano'),
    ('RG-FICT-0026', 'Paciente Ficticio 26', '1988-12-03', 'Campinas', 'Dor lombar', 'Plano Ficticio Bronze'),
    ('RG-FICT-0027', 'Paciente Ficticio 27', '1990-08-12', 'Santos', 'Enxaqueca', 'Plano Ficticio Prata'),
    ('RG-FICT-0028', 'Paciente Ficticio 28', '1992-04-20', 'Sorocaba', 'Gastrite', 'Plano Ficticio Ouro'),
    ('RG-FICT-0029', 'Paciente Ficticio 29', '1993-12-28', 'Diadema', 'Rinite', 'Plano Ficticio Familiar'),
    ('RG-FICT-0030', 'Paciente Ficticio 30', '1995-09-06', 'Santo Andre', 'Ansiedade', 'Sem plano'),
    ('RG-FICT-0031', 'Paciente Ficticio 31', '1997-05-15', 'Guarulhos', 'Hipertensao', 'Plano Ficticio Bronze'),
    ('RG-FICT-0032', 'Paciente Ficticio 32', '1999-01-22', 'Osasco', 'Diabetes', 'Plano Ficticio Prata'),
    ('RG-FICT-0033', 'Paciente Ficticio 33', '2000-09-30', 'Sao Paulo', 'Asma', 'Plano Ficticio Ouro'),
    ('RG-FICT-0034', 'Paciente Ficticio 34', '2002-06-09', 'Campinas', 'Gripe', 'Plano Ficticio Familiar'),
    ('RG-FICT-0035', 'Paciente Ficticio 35', '2004-02-16', 'Santos', 'Alergia', 'Sem plano'),
    ('RG-FICT-0036', 'Paciente Ficticio 36', '2005-10-25', 'Sorocaba', 'Dor lombar', 'Plano Ficticio Bronze'),
    ('RG-FICT-0037', 'Paciente Ficticio 37', '2007-07-04', 'Diadema', 'Enxaqueca', 'Plano Ficticio Prata'),
    ('RG-FICT-0038', 'Paciente Ficticio 38', '2009-03-12', 'Santo Andre', 'Gastrite', 'Plano Ficticio Ouro'),
    ('RG-FICT-0039', 'Paciente Ficticio 39', '2010-11-19', 'Guarulhos', 'Rinite', 'Plano Ficticio Familiar'),
    ('RG-FICT-0040', 'Paciente Ficticio 40', '2012-07-28', 'Osasco', 'Ansiedade', 'Sem plano');

-- 4) Funcionários (10 fictícios)
INSERT INTO FUNCIONARIOS (Matricula, Nome, Data_Nascimento, Data_Admissao, Cargo, Salario) VALUES
    ('MAT-FICT-001', 'Funcionario Ficticio 01', '1972-01-04', '2016-03-07', 'Recepcionista', 2075.50),
    ('MAT-FICT-002', 'Funcionario Ficticio 02', '1974-01-06', '2017-05-12', 'Auxiliar Administrativo', 2351.00),
    ('MAT-FICT-003', 'Funcionario Ficticio 03', '1976-01-09', '2018-07-17', 'Enfermeiro', 2626.50),
    ('MAT-FICT-004', 'Funcionario Ficticio 04', '1978-01-11', '2019-09-21', 'Tecnico de Enfermagem', 2902.00),
    ('MAT-FICT-005', 'Funcionario Ficticio 05', '1980-01-14', '2020-11-25', 'Financeiro', 3177.50),
    ('MAT-FICT-006', 'Funcionario Ficticio 06', '1982-01-16', '2022-01-30', 'RH', 3453.00),
    ('MAT-FICT-007', 'Funcionario Ficticio 07', '1984-01-19', '2015-01-18', 'Limpeza', 3728.50),
    ('MAT-FICT-008', 'Funcionario Ficticio 08', '1986-01-21', '2016-03-24', 'Seguranca', 4004.00),
    ('MAT-FICT-009', 'Funcionario Ficticio 09', '1988-01-24', '2017-05-29', 'Farmacia', 4279.50),
    ('MAT-FICT-010', 'Funcionario Ficticio 10', '1990-01-26', '2018-08-03', 'Coordenador', 4555.00);

-- 5) Consultas (80): 20 pacientes com 3, 10 com 2 e 10 sem consulta
INSERT INTO CONSULTAS (Codigo_Consulta, Data_Horario, CRM, RG) VALUES
    (1, '2025-03-03 08:00:00', 'CRM-FICT-0001', 'RG-FICT-0010'),
    (5, '2025-03-03 10:00:00', 'CRM-FICT-0005', 'RG-FICT-0011'),
    (9, '2025-03-03 12:00:00', 'CRM-FICT-0009', 'RG-FICT-0018'),
    (2, '2025-03-04 08:30:00', 'CRM-FICT-0002', 'RG-FICT-0024'),
    (6, '2025-03-04 10:30:00', 'CRM-FICT-0006', 'RG-FICT-0016'),
    (10, '2025-03-04 12:30:00', 'CRM-FICT-0010', 'RG-FICT-0020'),
    (3, '2025-03-05 09:00:00', 'CRM-FICT-0003', 'RG-FICT-0004'),
    (7, '2025-03-05 11:00:00', 'CRM-FICT-0007', 'RG-FICT-0009'),
    (11, '2025-03-05 13:00:00', 'CRM-FICT-0011', 'RG-FICT-0016'),
    (4, '2025-03-06 09:30:00', 'CRM-FICT-0004', 'RG-FICT-0011'),
    (8, '2025-03-06 11:30:00', 'CRM-FICT-0008', 'RG-FICT-0007'),
    (12, '2025-03-06 13:30:00', 'CRM-FICT-0012', 'RG-FICT-0023'),
    (13, '2025-03-10 08:00:00', 'CRM-FICT-0001', 'RG-FICT-0020'),
    (17, '2025-03-10 10:00:00', 'CRM-FICT-0005', 'RG-FICT-0006'),
    (21, '2025-03-10 12:00:00', 'CRM-FICT-0009', 'RG-FICT-0021'),
    (14, '2025-03-11 08:30:00', 'CRM-FICT-0002', 'RG-FICT-0019'),
    (18, '2025-03-11 10:30:00', 'CRM-FICT-0006', 'RG-FICT-0017'),
    (22, '2025-03-11 12:30:00', 'CRM-FICT-0010', 'RG-FICT-0014'),
    (15, '2025-03-12 09:00:00', 'CRM-FICT-0003', 'RG-FICT-0003'),
    (19, '2025-03-12 11:00:00', 'CRM-FICT-0007', 'RG-FICT-0027'),
    (23, '2025-03-12 13:00:00', 'CRM-FICT-0011', 'RG-FICT-0019'),
    (16, '2025-03-13 09:30:00', 'CRM-FICT-0004', 'RG-FICT-0023'),
    (20, '2025-03-13 11:30:00', 'CRM-FICT-0008', 'RG-FICT-0002'),
    (24, '2025-03-13 13:30:00', 'CRM-FICT-0012', 'RG-FICT-0028'),
    (25, '2025-03-17 08:00:00', 'CRM-FICT-0001', 'RG-FICT-0020'),
    (29, '2025-03-17 10:00:00', 'CRM-FICT-0005', 'RG-FICT-0014'),
    (33, '2025-03-17 12:00:00', 'CRM-FICT-0009', 'RG-FICT-0026'),
    (26, '2025-03-18 08:30:00', 'CRM-FICT-0002', 'RG-FICT-0001'),
    (30, '2025-03-18 10:30:00', 'CRM-FICT-0006', 'RG-FICT-0022'),
    (34, '2025-03-18 12:30:00', 'CRM-FICT-0010', 'RG-FICT-0003'),
    (27, '2025-03-19 09:00:00', 'CRM-FICT-0003', 'RG-FICT-0004'),
    (31, '2025-03-19 11:00:00', 'CRM-FICT-0007', 'RG-FICT-0013'),
    (35, '2025-03-19 13:00:00', 'CRM-FICT-0011', 'RG-FICT-0017'),
    (28, '2025-03-20 09:30:00', 'CRM-FICT-0004', 'RG-FICT-0008'),
    (32, '2025-03-20 11:30:00', 'CRM-FICT-0008', 'RG-FICT-0008'),
    (36, '2025-03-20 13:30:00', 'CRM-FICT-0012', 'RG-FICT-0017'),
    (37, '2025-03-24 08:00:00', 'CRM-FICT-0001', 'RG-FICT-0003'),
    (41, '2025-03-24 10:00:00', 'CRM-FICT-0005', 'RG-FICT-0007'),
    (45, '2025-03-24 12:00:00', 'CRM-FICT-0009', 'RG-FICT-0013'),
    (38, '2025-03-25 08:30:00', 'CRM-FICT-0002', 'RG-FICT-0001'),
    (42, '2025-03-25 10:30:00', 'CRM-FICT-0006', 'RG-FICT-0021'),
    (46, '2025-03-25 12:30:00', 'CRM-FICT-0010', 'RG-FICT-0002'),
    (39, '2025-03-26 09:00:00', 'CRM-FICT-0003', 'RG-FICT-0005'),
    (43, '2025-03-26 11:00:00', 'CRM-FICT-0007', 'RG-FICT-0024'),
    (47, '2025-03-26 13:00:00', 'CRM-FICT-0011', 'RG-FICT-0027'),
    (40, '2025-03-27 09:30:00', 'CRM-FICT-0004', 'RG-FICT-0006'),
    (44, '2025-03-27 11:30:00', 'CRM-FICT-0008', 'RG-FICT-0010'),
    (48, '2025-03-27 13:30:00', 'CRM-FICT-0012', 'RG-FICT-0019'),
    (49, '2025-03-31 08:00:00', 'CRM-FICT-0001', 'RG-FICT-0011'),
    (53, '2025-03-31 10:00:00', 'CRM-FICT-0005', 'RG-FICT-0025'),
    (57, '2025-03-31 12:00:00', 'CRM-FICT-0009', 'RG-FICT-0007'),
    (50, '2025-04-01 08:30:00', 'CRM-FICT-0002', 'RG-FICT-0009'),
    (54, '2025-04-01 10:30:00', 'CRM-FICT-0006', 'RG-FICT-0018'),
    (58, '2025-04-01 12:30:00', 'CRM-FICT-0010', 'RG-FICT-0015'),
    (51, '2025-04-02 09:00:00', 'CRM-FICT-0003', 'RG-FICT-0001'),
    (55, '2025-04-02 11:00:00', 'CRM-FICT-0007', 'RG-FICT-0026'),
    (59, '2025-04-02 13:00:00', 'CRM-FICT-0011', 'RG-FICT-0005'),
    (52, '2025-04-03 09:30:00', 'CRM-FICT-0004', 'RG-FICT-0012'),
    (56, '2025-04-03 11:30:00', 'CRM-FICT-0008', 'RG-FICT-0030'),
    (60, '2025-04-03 13:30:00', 'CRM-FICT-0012', 'RG-FICT-0002'),
    (61, '2025-04-07 08:00:00', 'CRM-FICT-0001', 'RG-FICT-0006'),
    (65, '2025-04-07 10:00:00', 'CRM-FICT-0005', 'RG-FICT-0025'),
    (69, '2025-04-07 12:00:00', 'CRM-FICT-0009', 'RG-FICT-0029'),
    (62, '2025-04-08 08:30:00', 'CRM-FICT-0002', 'RG-FICT-0013'),
    (66, '2025-04-08 10:30:00', 'CRM-FICT-0006', 'RG-FICT-0010'),
    (70, '2025-04-08 12:30:00', 'CRM-FICT-0010', 'RG-FICT-0005'),
    (63, '2025-04-09 09:00:00', 'CRM-FICT-0003', 'RG-FICT-0028'),
    (67, '2025-04-09 11:00:00', 'CRM-FICT-0007', 'RG-FICT-0008'),
    (71, '2025-04-09 13:00:00', 'CRM-FICT-0011', 'RG-FICT-0015'),
    (64, '2025-04-10 09:30:00', 'CRM-FICT-0004', 'RG-FICT-0029'),
    (68, '2025-04-10 11:30:00', 'CRM-FICT-0008', 'RG-FICT-0022'),
    (72, '2025-04-10 13:30:00', 'CRM-FICT-0012', 'RG-FICT-0012'),
    (73, '2025-04-14 08:00:00', 'CRM-FICT-0001', 'RG-FICT-0030'),
    (77, '2025-04-14 10:00:00', 'CRM-FICT-0005', 'RG-FICT-0012'),
    (74, '2025-04-15 08:30:00', 'CRM-FICT-0002', 'RG-FICT-0014'),
    (78, '2025-04-15 10:30:00', 'CRM-FICT-0006', 'RG-FICT-0016'),
    (75, '2025-04-16 09:00:00', 'CRM-FICT-0003', 'RG-FICT-0018'),
    (79, '2025-04-16 11:00:00', 'CRM-FICT-0007', 'RG-FICT-0004'),
    (76, '2025-04-17 09:30:00', 'CRM-FICT-0004', 'RG-FICT-0009'),
    (80, '2025-04-17 11:30:00', 'CRM-FICT-0008', 'RG-FICT-0015');

-- 6) UPDATE em registro fictício
UPDATE PACIENTES
SET Plano_Saude = 'Plano Ficticio Premium'
WHERE RG = 'RG-FICT-0001';

-- 7) DELETE de registro temporário sem consultas
INSERT INTO PACIENTES (RG, Nome, Data_Nascimento, Cidade, Doenca, Plano_Saude)
VALUES ('RG-FICT-9999', 'Paciente Temporario Ficticio', '1990-01-01', 'Diadema', 'Nenhuma', 'Sem plano');

DELETE FROM PACIENTES
WHERE RG = 'RG-FICT-9999';

-- =========================================================
-- Fim do DML — esperado: SALA=8, MEDICOS=15, PACIENTES=40,
-- FUNCIONARIOS=10, CONSULTAS=80
-- =========================================================
