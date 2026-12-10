# Regras de Negócio

- **RN01** — Um CD pode conter várias músicas; cada música pertence a exatamente um CD.
- **RN02** — Um cantor pode interpretar várias músicas; cada música tem exatamente um intérprete.
- **RN03** — O número da faixa identifica a música dentro do CD; a mesma numeração pode reaparecer em outro CD.
- **RN04** — Toda música deve ter duração maior que zero segundos.
- **RN05** — Não é permitido excluir um CD ou um cantor que possua músicas vinculadas.
- **RN06** — Nome do CD, gravadora, data, título da música, intérprete e duração são obrigatórios.
- **RN07** — Os dados de demonstração são fictícios e não representam pessoas reais.

## Restrições de integridade

- PK de `CD`: `cod_cd`.
- PK de `CANTOR`: `cod_cantor`.
- PK de `MUSICA`: composta por `(cod_cd, numero_musica)`.
- FK de `MUSICA.cod_cd` → `CD.cod_cd` com `ON DELETE RESTRICT` e `ON UPDATE CASCADE`.
- FK de `MUSICA.cod_cantor` → `CANTOR.cod_cantor` com `ON DELETE RESTRICT` e `ON UPDATE CASCADE`.
- `CHECK (tempo_segundos > 0)` e `CHECK (numero_musica > 0)`.
- `NOT NULL` em todos os campos obrigatórios do catálogo.

## Decisões tomadas

- A PK composta de `MUSICA` evita a criação de um identificador artificial para a faixa.
- `tempo_segundos` foi escolhido em vez de `TIME` para facilitar somas e médias.
- O nome do cantor não é `UNIQUE`, pois homônimos podem existir; a identificação é pelo código.
