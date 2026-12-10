# Regras de Negócio

- **RN01** — Todo candidato deve estar associado a um cargo e a um partido existentes.
- **RN02** — O número do candidato é único em todo o pleito fictício.
- **RN03** — O título do eleitor é único; cada eleitor pode registrar no máximo um voto.
- **RN04** — Todo voto deve referenciar um eleitor e um candidato cadastrados.
- **RN05** — Não é permitido excluir cargo, partido, candidato ou eleitor com referências.
- **RN06** — Salário do cargo não pode ser negativo e o número de vagas deve ser positivo.
- **RN07** — Sigla, nome e número de partido são únicos.
- **RN08** — Todos os dados são fictícios e o resultado das consultas não tem valor legal.

## Restrições de integridade

- PK de `CARGO`: `Codigo_Cargo`.
- PK de `PARTIDO`: `Codigo_Partido`.
- PK de `CANDIDATO`: `Numero_Candidato`.
- PK de `ELEITOR`: `Titulo_Eleitor`.
- PK de `VOTO`: `Titulo_Eleitor` (também FK).
- FK `CANDIDATO.Codigo_Cargo` → `CARGO.Codigo_Cargo`.
- FK `CANDIDATO.Codigo_Partido` → `PARTIDO.Codigo_Partido`.
- FK `VOTO.Titulo_Eleitor` → `ELEITOR.Titulo_Eleitor`.
- FK `VOTO.Numero_Candidato` → `CANDIDATO.Numero_Candidato`.
- `UNIQUE` em `Nome_Cargo`, `Numero_Vagas`, `Sigla`, `Nome` do partido e `Numero` do partido.
- `CHECK` para salário não negativo, vagas positivas e número de partido válido.

## Decisões tomadas

- `VOTO` usa o título do eleitor como PK, garantindo um voto por eleitor.
- O modelo não inclui cargo no voto porque cada eleitor vota uma única vez no cenário simplificado.
- `Numero_Vagas` recebeu `UNIQUE` conforme o modelo de referência do enunciado, embora em
  um sistema real essa restrição não fosse necessária.
- Nenhum dado real de eleitor, partido ou candidato foi utilizado.
