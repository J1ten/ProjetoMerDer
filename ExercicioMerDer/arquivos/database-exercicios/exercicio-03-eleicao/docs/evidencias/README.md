# Evidências de execução — Exercício 03

Esta pasta deve conter **capturas reais** da execução no MySQL Workbench, phpMyAdmin ou
terminal MySQL. Nenhuma imagem foi inventada.

## Execução registrada

O arquivo `execucao-mysql.txt` contém a saída real dos scripts em **MySQL 8.0.44**,
executados em uma instância temporária isolada. Ele registra os comandos, os resultados das
cinco consultas e as contagens de validação. As capturas de tela continuam recomendadas
para a entrega no GitHub.

> **Aviso:** o banco é fictício e serve apenas para praticar SQL. Não é um sistema de
> apuração eleitoral e não deve ser usado com dados reais.

## Ordem de execução

1. `sql/ddl.sql` — cria o banco `ELEICAO` e as tabelas.
2. `sql/dml.sql` — carrega 4 cargos, 8 partidos, 30 candidatos, 100 eleitores e 92 votos.
3. `sql/dql.sql` — executa as cinco consultas.

## Capturas sugeridas

| Arquivo | Conteúdo |
|---|---|
| `01-ddl.png` | Criação das tabelas |
| `02-dml.png` | Carga dos dados, `UPDATE` e `DELETE` |
| `03-contagens.png` | Contagens: 4, 8, 30, 100 e 92 |
| `04-dql-01.png` | Candidatos por cargo e partido |
| `05-dql-02.png` | Votos por candidato |
| `06-dql-03.png` | Votos por partido |
| `07-dql-04.png` | Eleitores sem voto |
| `08-dql-05.png` | Mais votado por cargo |

## Contagens esperadas

| Tabela | Registros |
|---|---:|
| `CARGO` | 4 |
| `PARTIDO` | 8 |
| `CANDIDATO` | 30 |
| `ELEITOR` | 100 |
| `VOTO` | 92 |

## Validação rápida

```sql
USE ELEICAO;
SELECT COUNT(*) AS cargos FROM CARGO;
SELECT COUNT(*) AS partidos FROM PARTIDO;
SELECT COUNT(*) AS candidatos FROM CANDIDATO;
SELECT COUNT(*) AS eleitores FROM ELEITOR;
SELECT COUNT(*) AS votos FROM VOTO;
```
