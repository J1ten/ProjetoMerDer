# Levantamento de Requisitos

## Contexto

Uma gravadora mantém um catálogo de CDs, cantores e músicas. O sistema precisa registrar
os discos lançados, os intérpretes do catálogo e as faixas de cada disco, permitindo
consultas por disco, cantor, gênero e duração.

## Entidades identificadas

- **CD** — disco do catálogo.
- **CANTOR** — intérprete das faixas.
- **MUSICA** — faixa contida em um CD.

## Atributos identificados

- **CD:** código, nome, gravadora, data de lançamento.
- **CANTOR:** código, nome, biografia.
- **MUSICA:** código do CD, número da faixa, título, código do cantor, tempo em segundos, gênero.

## Relacionamentos identificados

- Um **CD** contém zero ou muitas **MUSICA**; cada música pertence a exatamente um CD.
- Um **CANTOR** interpreta zero ou muitas **MUSICA**; cada música tem exatamente um intérprete.

## Requisitos funcionais

- RF01 — Cadastrar CDs com nome, gravadora e data de lançamento.
- RF02 — Cadastrar cantores com nome e biografia.
- RF03 — Cadastrar faixas vinculadas a um CD e a um cantor.
- RF04 — Consultar as faixas de um CD em ordem de número.
- RF05 — Consultar músicas por gênero, duração e intérprete.
- RF06 — Totalizar quantidade de faixas e duração por CD e por cantor.
- RF07 — Impedir faixas com duração menor ou igual a zero e referências inválidas.

## Requisitos não funcionais

- RNF01 — Banco executável em MySQL 8.0.16 ou superior.
- RNF02 — Codificação `utf8mb4` para títulos e nomes.
- RNF03 — Dados de demonstração totalmente fictícios.
- RNF04 — Scripts idempotentes na criação das tabelas (`DROP TABLE IF EXISTS`).

## Dúvidas / hipóteses de modelagem

- A mesma faixa (mesmo número) pode existir em CDs diferentes; por isso a PK de MUSICA é
  composta por `(cod_cd, numero_musica)`.
- Cada faixa tem um único intérprete, conforme o modelo introdutório. Feats e participações
  especiais exigiriam uma tabela associativa adicional.
- O gênero foi mantido como atributo textual da música; um cadastro normalizado de gêneros
  seria uma evolução futura.
