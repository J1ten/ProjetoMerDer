# Banco de Dados — Exercícios introdutórios resolvidos

Resolução dos **quatro exercícios** da página do SENAC/Notion: [02 — Exercícios introdutórios: MER, DER, DDL, DML e DQL](https://app.notion.com/p/02-Exerc-cios-introdut-rios-MER-DER-DDL-DML-e-DQL-256dfca74d8d83eba79801cbd799c1c0).

**Conteúdo:** DDL, DML com os dados mínimos exigidos, DQL das 20 perguntas, MER/DER em Mermaid, decisões de modelagem, prompts documentados e consultas de validação.

## Organização

```text
database-exercicios-introdutorios-resolvidos/
├── exercicio-01-catalogo-musical/
│   ├── README.md
│   ├── docs/
│   │   ├── mer.md
│   │   ├── der.md
│   │   ├── prompts/prompt-geracao.md
│   │   └── evidencias/README.md
│   └── sql/
│       ├── ddl.sql
│       ├── dml.sql
│       ├── dql.sql
│       └── validacao.sql
├── exercicio-02-clinica/             # mesma estrutura
├── exercicio-03-eleicao/             # mesma estrutura
├── exercicio-04-revendedora/         # mesma estrutura
├── README.md
└── .gitignore
```

## Importante antes de executar

- Use **MySQL 8.0.16+** (inclui versões atuais do MySQL 8.0 e 8.4) para executar todas as restrições `CHECK`.
- Os quatro bancos são independentes. Abra cada pasta e execute `ddl.sql`, depois `dml.sql`, depois `validacao.sql` e `dql.sql` no MySQL Workbench ou phpMyAdmin.
- Os arquivos `ddl.sql` incluem **DROP TABLE IF EXISTS**: portanto, **apagam as tabelas do próprio exercício quando executados novamente**. Use apenas em ambiente de estudo, sem dados importantes.
- Execute `dml.sql` uma única vez após `ddl.sql` para evitar conflito de PKs/UNIQUE. Para reiniciar, reexecute primeiro `ddl.sql`.
- Os DMLs usam `INSERT` explícitos, sem procedimentos temporários, com FKs válidas. Os `UPDATE` e `DELETE` não alteram nem removem registros originais da atividade musical.
- Dados de pessoas, documentos, contatos, placas, partidos e votos criados para o exercício são **fictícios** e não correspondem a documentos válidos. O exercício eleitoral **não** serve para apuração real.
- Não há prints de execução inventados: inclua capturas reais em cada `docs/evidencias` após rodar os scripts.

## Quantidades esperadas após a carga

| Exercício | Tabelas e quantidade de registros |
|---|---|
| 01 – Catálogo musical | CD **12**, CANTOR **15**, MUSICA **64** (16 faixas-base preservadas) |
| 02 – Clínica | SALA **8**, MEDICOS **15**, PACIENTES **40**, FUNCIONARIOS **10**, CONSULTAS **80** |
| 03 – Eleição fictícia | CARGO **4**, PARTIDO **8**, CANDIDATO **30**, ELEITOR **100**, VOTO **92** |
| 04 – Revendedora | AUTOMOVEL **40**, CLIENTE **30**, VENDEDOR **8**, NEGOCIO **25** |

## Rodar pela linha de comando

A partir da raiz do repositório, em um terminal com cliente MySQL disponível:

```bash
mysql -u root -p < exercicio-01-catalogo-musical/sql/ddl.sql
mysql -u root -p < exercicio-01-catalogo-musical/sql/dml.sql
mysql -u root -p < exercicio-01-catalogo-musical/sql/validacao.sql
mysql -u root -p < exercicio-01-catalogo-musical/sql/dql.sql
```

Repita os quatro comandos substituindo a pasta pelo exercício desejado. No Windows, a ferramenta phpMyAdmin também permite importar cada `.sql` separadamente, na mesma ordem.

## Decisões didáticas relevantes

- **MUSICA** usa PK composta (`cod_cd`, `numero_musica`) para permitir faixa 1 em vários CDs.
- **CLINICA** mantém FUNCIONARIOS isolada, conforme enunciado, e associa sala ao médico. Exibir a sala de um atendimento passado mostra a sala atual do médico — limitação documentada.
- **VOTO** usa `Titulo_Eleitor` como PK e permite até um registro por eleitor neste modelo simplificado, sem afirmar qualquer vencedor.
- **NEGOCIO** usa ID substituto e `RENAVAM` único por negócio, sob hipótese de uma venda por veículo neste exercício.

## Avaliação e verificação

Verifique primeiro a estrutura e os `COUNT(*)` em `sql/validacao.sql`; em seguida execute cada consulta de `sql/dql.sql` e compare seus resultados com o enunciado.

> Os arquivos SQL foram executados com sucesso em **MySQL 8.0.44** (instância temporária
> isolada). Os logs reais, com comandos, consultas e contagens, estão em
> `docs/evidencias/execucao-mysql.txt` de cada exercício. Gere também suas capturas de tela
> no MySQL Workbench/phpMyAdmin para a entrega no GitHub.
