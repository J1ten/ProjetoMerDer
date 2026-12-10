# Evidências de execução — Exercício 02

Esta pasta deve conter **capturas reais** da execução no MySQL Workbench, phpMyAdmin ou
terminal MySQL. Nenhuma imagem foi inventada.

## Execução registrada

O arquivo `execucao-mysql.txt` contém a saída real dos scripts em **MySQL 8.0.44**,
executados em uma instância temporária isolada. Ele registra os comandos, os resultados das
cinco consultas e as contagens de validação. As capturas de tela continuam recomendadas
para a entrega no GitHub.

## Ordem de execução

1. `sql/ddl.sql` — cria o banco `CLINICA` e as tabelas.
2. `sql/dml.sql` — carrega 8 salas, 15 médicos, 40 pacientes, 10 funcionários e 80 consultas.
3. `sql/dql.sql` — executa as cinco consultas.

## Capturas sugeridas

| Arquivo | Conteúdo |
|---|---|
| `01-ddl.png` | Criação das tabelas |
| `02-dml.png` | Carga dos dados, `UPDATE` e `DELETE` |
| `03-contagens.png` | Contagens: 8, 15, 40, 10 e 80 |
| `04-dql-01.png` | Agenda completa |
| `05-dql-02.png` | Consultas por médico |
| `06-dql-03.png` | Pacientes com mais de uma consulta |
| `07-dql-04.png` | Consultas por especialidade |
| `08-dql-05.png` | Médicos sem consultas |

## Contagens esperadas

| Tabela | Registros |
|---|---:|
| `SALA` | 8 |
| `MEDICOS` | 15 |
| `PACIENTES` | 40 |
| `FUNCIONARIOS` | 10 |
| `CONSULTAS` | 80 |

## Validação rápida

```sql
USE CLINICA;
SELECT COUNT(*) AS salas FROM SALA;
SELECT COUNT(*) AS medicos FROM MEDICOS;
SELECT COUNT(*) AS pacientes FROM PACIENTES;
SELECT COUNT(*) AS funcionarios FROM FUNCIONARIOS;
SELECT COUNT(*) AS consultas FROM CONSULTAS;
```
