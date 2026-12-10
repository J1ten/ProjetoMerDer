-- =========================================================
-- DML — Catálogo Musical
-- Banco: CATALOGO_MUSICAL
-- Massa fictícia para uso acadêmico.
-- Execute após 01_ddl.sql e uma única vez.
-- =========================================================

USE CATALOGO_MUSICAL;
SET NAMES utf8mb4;

-- ---------------------------------------------------------
-- 1) Registros-base do enunciado (4 CDs, 5 cantores, 16 músicas)
-- ---------------------------------------------------------
INSERT INTO CD (cod_cd, nome, gravadora, data) VALUES
    (1, 'Fantasia', 'Som Preso', '1985-07-02'),
    (2, 'Fantasia de Verao', 'Som Preso', '1999-10-20'),
    (3, 'Romantico Total', 'RGB', '2001-09-21'),
    (4, 'Popular 2000', 'RGB', '2000-06-10');

INSERT INTO CANTOR (cod_cantor, nome, biografia) VALUES
    (1, 'Marisa aos Montes', 'Nasceu no Rio de Janeiro em 1970. Gravou varios CDs. Formou recentemente os Canabalistas.'),
    (2, 'Zeca Sertanejo', 'Nasceu em Sao Paulo. Nao bebe. Nao fuma. Tem 3 filhos.'),
    (3, 'Alexandre Xicara', 'Toca pagode desde os 12 anos. Comportamento calmo. Gravou tambem MPB.'),
    (4, 'Emerson Seringueira', 'Canta MPB e sucessos internacionais desde 1990. Vendeu mais de 3 milhoes de discos.'),
    (5, 'Martinho do Bairro', 'Alem de pagode, canta sertanejo desde crianca. Tem familia no Rio de Janeiro.');

INSERT INTO MUSICA (cod_cd, numero_musica, titulo, cod_cantor, tempo_segundos, genero) VALUES
    (1, 1, 'Coracao apaixonado', 1, 120, 'MPB'),
    (1, 2, 'Coracao dilacerado', 2, 180, 'MPB'),
    (1, 3, 'Mulher', 1, 120, 'PAGODE'),
    (1, 4, 'Mulheres apaixonadas', 4, 178, 'MPB'),
    (1, 5, 'Vou embora', 5, 300, 'SAMBA'),
    (2, 1, 'Adeus para sempre', 2, 180, 'SAMBA'),
    (2, 2, 'Nova infancia', 4, 198, 'MPB'),
    (2, 3, 'Eu voltei', 5, 345, 'MPB'),
    (2, 4, 'Volta para mim', 5, 532, 'SAMBA'),
    (3, 1, 'Amor de irmao', 4, 123, 'SAMBA'),
    (3, 2, 'Amigo', 3, 452, 'SERTANEJO'),
    (3, 3, 'Amigo para sempre', 2, 89, 'SERTANEJO'),
    (3, 4, 'Cancao para o amigo', 1, 365, 'MPB'),
    (4, 1, 'Andancas', 2, 320, 'MPB'),
    (4, 2, 'Irmao do coracao', 4, 180, 'MPB'),
    (4, 3, 'Amor de mae', 3, 124, 'PAGODE');

-- ---------------------------------------------------------
-- 2) Ampliação fictícia: 8 CDs, 10 cantores e 48 músicas
-- ---------------------------------------------------------
INSERT INTO CD (cod_cd, nome, gravadora, data) VALUES
    (5, 'Ecos do Amanhecer', 'Estudio Nebula', '2004-03-14'),
    (6, 'Rotas Inventadas', 'Discos Prisma', '2008-11-03'),
    (7, 'Noites de Marfim', 'Estudio Nebula', '2012-05-18'),
    (8, 'Jardim de Sons', 'Ondas Livres', '2015-09-26'),
    (9, 'Viagem ao Vento', 'Discos Prisma', '2018-02-10'),
    (10, 'Mar de Papel', 'Ondas Livres', '2020-07-04'),
    (11, 'Estrelas na Janela', 'Voz Urbana', '2023-08-29'),
    (12, 'Cidade Imaginada', 'Voz Urbana', '2025-01-13');

INSERT INTO CANTOR (cod_cantor, nome, biografia) VALUES
    (6, 'Lina das Nuvens', 'Personagem artistica ficticia de musica independente.'),
    (7, 'Caio da Aurora', 'Cantor ficticio de pop alternativo.'),
    (8, 'Nara Horizonte', 'Interprete ficticia de cancoes regionais.'),
    (9, 'Davi dos Ventos', 'Musico ficticio com repertorio instrumental.'),
    (10, 'Bela Lua Nova', 'Cantora ficticia de MPB contemporanea.'),
    (11, 'Noah das Mares', 'Personagem artistico ficticio de samba.'),
    (12, 'Mila Vagalume', 'Artista ficticia de musica eletronica.'),
    (13, 'Teo Rio Azul', 'Compositor ficticio de rock alternativo.'),
    (14, 'Iris do Vale', 'Interprete ficticia de jazz.'),
    (15, 'Ravi Sol Nascente', 'Cantor ficticio de forro e ritmos regionais.');

INSERT INTO MUSICA (cod_cd, numero_musica, titulo, cod_cantor, tempo_segundos, genero) VALUES
    (5, 1, 'Brisa do Vento', 6, 179, 'SAMBA'),
    (5, 2, 'Brisa na Cidade', 7, 216, 'ROCK'),
    (5, 3, 'Brisa de Papel', 8, 253, 'POP'),
    (5, 4, 'Brisa sem Pressa', 9, 290, 'JAZZ'),
    (5, 5, 'Brisa das Estrelas', 10, 327, 'FORRO'),
    (5, 6, 'Brisa no Horizonte', 11, 364, 'PAGODE'),
    (6, 1, 'Sol do Vento', 10, 230, 'ROCK'),
    (6, 2, 'Sol na Cidade', 11, 267, 'POP'),
    (6, 3, 'Sol de Papel', 12, 304, 'JAZZ'),
    (6, 4, 'Sol sem Pressa', 13, 341, 'FORRO'),
    (6, 5, 'Sol das Estrelas', 14, 378, 'PAGODE'),
    (6, 6, 'Sol no Horizonte', 15, 145, 'SERTANEJO'),
    (7, 1, 'Lua do Vento', 14, 281, 'POP'),
    (7, 2, 'Lua na Cidade', 15, 318, 'JAZZ'),
    (7, 3, 'Lua de Papel', 6, 355, 'FORRO'),
    (7, 4, 'Lua sem Pressa', 7, 392, 'PAGODE'),
    (7, 5, 'Lua das Estrelas', 8, 159, 'SERTANEJO'),
    (7, 6, 'Lua no Horizonte', 9, 196, 'ELETRONICA'),
    (8, 1, 'Acorde do Vento', 8, 332, 'JAZZ'),
    (8, 2, 'Acorde na Cidade', 9, 369, 'FORRO'),
    (8, 3, 'Acorde de Papel', 10, 406, 'PAGODE'),
    (8, 4, 'Acorde sem Pressa', 11, 173, 'SERTANEJO'),
    (8, 5, 'Acorde das Estrelas', 12, 210, 'ELETRONICA'),
    (8, 6, 'Acorde no Horizonte', 13, 247, 'MPB'),
    (9, 1, 'Ponte do Vento', 12, 383, 'FORRO'),
    (9, 2, 'Ponte na Cidade', 13, 150, 'PAGODE'),
    (9, 3, 'Ponte de Papel', 14, 187, 'SERTANEJO'),
    (9, 4, 'Ponte sem Pressa', 15, 224, 'ELETRONICA'),
    (9, 5, 'Ponte das Estrelas', 6, 261, 'MPB'),
    (9, 6, 'Ponte no Horizonte', 7, 298, 'SAMBA'),
    (10, 1, 'Viagem do Vento', 6, 164, 'PAGODE'),
    (10, 2, 'Viagem na Cidade', 7, 201, 'SERTANEJO'),
    (10, 3, 'Viagem de Papel', 8, 238, 'ELETRONICA'),
    (10, 4, 'Viagem sem Pressa', 9, 275, 'MPB'),
    (10, 5, 'Viagem das Estrelas', 10, 312, 'SAMBA'),
    (10, 6, 'Viagem no Horizonte', 11, 349, 'ROCK'),
    (11, 1, 'Mare do Vento', 10, 215, 'SERTANEJO'),
    (11, 2, 'Mare na Cidade', 11, 252, 'ELETRONICA'),
    (11, 3, 'Mare de Papel', 12, 289, 'MPB'),
    (11, 4, 'Mare sem Pressa', 13, 326, 'SAMBA'),
    (11, 5, 'Mare das Estrelas', 14, 363, 'ROCK'),
    (11, 6, 'Mare no Horizonte', 15, 400, 'POP'),
    (12, 1, 'Luz do Vento', 14, 266, 'ELETRONICA'),
    (12, 2, 'Luz na Cidade', 15, 303, 'MPB'),
    (12, 3, 'Luz de Papel', 6, 340, 'SAMBA'),
    (12, 4, 'Luz sem Pressa', 7, 377, 'ROCK'),
    (12, 5, 'Luz das Estrelas', 8, 144, 'POP'),
    (12, 6, 'Luz no Horizonte', 9, 181, 'JAZZ');

-- ---------------------------------------------------------
-- 3) UPDATE em registro fictício
-- ---------------------------------------------------------
UPDATE CANTOR
SET biografia = 'Personagem ficticia de MPB e musica independente.'
WHERE cod_cantor = 6;

-- ---------------------------------------------------------
-- 4) DELETE de registro temporário sem referências
-- ---------------------------------------------------------
INSERT INTO CANTOR (cod_cantor, nome, biografia)
VALUES (16, 'Cantor Temporario Ficticio', 'Registro temporario para demonstrar DELETE.');

DELETE FROM CANTOR
WHERE cod_cantor = 16;

-- =========================================================
-- Fim do DML — esperado: 12 CDs, 15 cantores e 64 músicas
-- =========================================================
