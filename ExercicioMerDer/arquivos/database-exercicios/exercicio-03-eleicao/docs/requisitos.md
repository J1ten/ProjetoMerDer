# Levantamento de Requisitos

## Contexto

Um processo eleitoral **fictício** precisa registrar cargos, partidos, candidatos, eleitores
e votos. O sistema serve apenas para praticar modelagem e SQL; não representa uma eleição
real, não apura resultados oficiais e não armazena dados reais de eleitores.

## Entidades identificadas

- **CARGO** — cargo disputado, com salário e número de vagas.
- **PARTIDO** — legenda partidária fictícia.
- **CANDIDATO** — pessoa fictícia filiada a um partido e associada a um cargo.
- **ELEITOR** — eleitor fictício identificado por título fictício.
- **VOTO** — registro do voto de um eleitor em um candidato.

## Atributos identificados

- **CARGO:** código, nome, salário, número de vagas.
- **PARTIDO:** código, sigla, nome, número.
- **CANDIDATO:** número, nome, cargo, partido.
- **ELEITOR:** título, zona eleitoral, sessão eleitoral, nome.
- **VOTO:** título do eleitor, número do candidato.

## Relacionamentos identificados

- Um **CARGO** possui vários **CANDIDATO**; cada candidato disputa um cargo.
- Um **PARTIDO** registra vários **CANDIDATO**; cada candidato pertence a um partido.
- Um **ELEITOR** pode registrar zero ou um **VOTO** neste modelo simplificado.
- Um **CANDIDATO** pode receber vários **VOTO**.

## Requisitos funcionais

- RF01 — Cadastrar cargos, partidos e candidatos.
- RF02 — Cadastrar eleitores com zona e sessão eleitoral.
- RF03 — Registrar no máximo um voto por eleitor.
- RF04 — Impedir voto em candidato inexistente.
- RF05 — Listar candidatos por cargo e partido.
- RF06 — Totalizar votos por candidato e por partido.
- RF07 — Identificar eleitores que não votaram.
- RF08 — Apresentar o candidato mais votado por cargo (sem valor oficial).

## Requisitos não funcionais

- RNF01 — MySQL 8.0.16 ou superior.
- RNF02 — Dados 100% fictícios, sem títulos, documentos ou nomes reais.
- RNF03 — Integridade referencial por FKs.
- RNF04 — Scripts reexecutáveis a partir do DDL.
- RNF05 — Deixar explícito que o exercício **não** serve para apuração real.

## Dúvidas / hipóteses de modelagem

- O modelo não separa votos por pleito, turno ou cargo: cada eleitor vota uma única vez.
- A PK de `VOTO` é o próprio título do eleitor, o que impede duplicidade.
- Siglas, nomes e números de partidos são inventados; qualquer semelhança é coincidência.
- O candidato mais votado é apenas um exercício de consulta, não um resultado oficial.
