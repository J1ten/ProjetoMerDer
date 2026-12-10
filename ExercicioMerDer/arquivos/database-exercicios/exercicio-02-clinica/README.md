# Exercício 02 — Resolução MySQL

**Banco:** `CLINICA`. Compatível com MySQL **8.0.16 ou superior**, com `CHECK` efetivo.

## Como executar

Execute, **nesta ordem**, os arquivos dentro de `sql/`:

1. `ddl.sql` — cria o banco e recria suas tabelas (**remove dados anteriores dessas tabelas**).
2. `dml.sql` — inclui todos os dados fictícios, executa um UPDATE e testa um DELETE.
3. `validacao.sql` — verifica as quantidades finais dos registros.
4. `dql.sql` — responde às cinco questões do enunciado.

## Quantidades após o DML

| Tabela | Registros esperados |
|---|---:|
| `SALA` | 8 |
| `MEDICOS` | 15 |
| `PACIENTES` | 40 |
| `FUNCIONARIOS` | 10 |
| `CONSULTAS` | 80 |

## Documentação

- `docs/mer.md` — entidades, cardinalidades e hipóteses adotadas.
- `docs/der.md` — diagrama relacional Mermaid, PKs, FKs e regras.
- `docs/prompts/prompt-geracao.md` — diretrizes para geração fictícia.
- `docs/evidencias/` — pasta para prints reais da execução.

Todos os identificadores sensíveis criados para demonstração são fictícios.
