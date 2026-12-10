# Evidências de execução — Exercício 01

Esta pasta deve conter **capturas reais** da execução no MySQL Workbench, phpMyAdmin ou
terminal MySQL. Nenhuma imagem foi inventada ou simulada.

## Execução registrada

O arquivo `execucao-mysql.txt` contém a saída real dos scripts em **MySQL 8.0.44**,
executados em uma instância temporária isolada. Ele registra os comandos, os resultados das
cinco consultas e as contagens de validação. As capturas de tela continuam recomendadas
para a entrega no GitHub.

## Ordem de execução

1. `sql/ddl.sql` — cria o banco `CATALOGO_MUSICAL` e as tabelas.
2. `sql/dml.sql` — carrega 12 CDs, 15 cantores e 64 músicas; executa um `UPDATE` e um `DELETE`.
3. `sql/dql.sql` — executa as cinco consultas.

## Capturas sugeridas

| Arquivo | Conteúdo |
|---|---|
| `01-ddl.png` | Mensagem de sucesso na criação das tabelas |
| `02-dml.png` | Resultado dos `INSERT`, do `UPDATE` e do `DELETE` |
| `03-contagens.png` | `SELECT COUNT(*)` nas três tabelas: 12, 15 e 64 |
| `04-dql-01.png` | Resultado da consulta 1 |
| `05-dql-02.png` | Resultado da consulta 2 |
| `06-dql-03.png` | Resultado da consulta 3 |
| `07-dql-04.png` | Resultado da consulta 4 |
| `08-dql-05.png` | Resultado da consulta 5 |

## Contagens esperadas

| Tabela | Registros |
|---|---:|
| `CD` | 12 |
| `CANTOR` | 15 |
| `MUSICA` | 64 |

## Validação rápida

```sql
USE CATALOGO_MUSICAL;
SELECT COUNT(*) AS total_cds FROM CD;
SELECT COUNT(*) AS total_cantores FROM CANTOR;
SELECT COUNT(*) AS total_musicas FROM MUSICA;
```
