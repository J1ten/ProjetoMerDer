# Evidências de execução — Exercício 04

Esta pasta deve conter **capturas reais** da execução no MySQL Workbench, phpMyAdmin ou
terminal MySQL. Nenhuma imagem foi inventada.

## Execução registrada

O arquivo `execucao-mysql.txt` contém a saída real dos scripts em **MySQL 8.0.44**,
executados em uma instância temporária isolada. Ele registra os comandos, os resultados das
cinco consultas e as contagens de validação. As capturas de tela continuam recomendadas
para a entrega no GitHub.

## Ordem de execução

1. `sql/ddl.sql` — cria o banco `REVENDEDORA_CARROS` e as tabelas.
2. `sql/dml.sql` — carrega 40 automóveis, 30 clientes, 8 vendedores e 25 negócios.
3. `sql/dql.sql` — executa as cinco consultas.

## Capturas sugeridas

| Arquivo | Conteúdo |
|---|---|
| `01-ddl.png` | Criação das tabelas |
| `02-dml.png` | Carga dos dados, `UPDATE` e `DELETE` |
| `03-contagens.png` | Contagens: 40, 30, 8 e 25 |
| `04-dql-01.png` | Automóveis não vendidos |
| `05-dql-02.png` | Desempenho por vendedor |
| `06-dql-03.png` | Desempenho por marca |
| `07-dql-04.png` | Clientes com mais de uma compra |
| `08-dql-05.png` | Vendas por mês |

## Contagens esperadas

| Tabela | Registros |
|---|---:|
| `AUTOMOVEL` | 40 |
| `CLIENTE` | 30 |
| `VENDEDOR` | 8 |
| `NEGOCIO` | 25 |

## Validação rápida

```sql
USE REVENDEDORA_CARROS;
SELECT COUNT(*) AS automoveis FROM AUTOMOVEL;
SELECT COUNT(*) AS clientes FROM CLIENTE;
SELECT COUNT(*) AS vendedores FROM VENDEDOR;
SELECT COUNT(*) AS negocios FROM NEGOCIO;
SELECT COUNT(*) AS nao_vendidos
FROM AUTOMOVEL a LEFT JOIN NEGOCIO n ON n.RENAVAM = a.RENAVAM
WHERE n.Codigo_Negocio IS NULL;
```
