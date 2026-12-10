# Regras de Negócio

- **RN01** — Cada médico possui um CRM único e deve estar alocado em uma sala cadastrada.
- **RN02** — Cada paciente é identificado pelo RG; o mesmo paciente pode ter várias consultas.
- **RN03** — Toda consulta deve ter exatamente um médico e um paciente válidos.
- **RN04** — Um médico não pode ter duas consultas no mesmo data/horário.
- **RN05** — Um médico ou paciente com consultas não pode ser excluído.
- **RN06** — Salário não pode ser negativo e a idade do médico deve ser plausível (18 a 100).
- **RN07** — CPF é único; os valores usados na massa são marcadores fictícios.
- **RN08** — Todos os dados pessoais de demonstração são fictícios.

## Restrições de integridade

- PK de `SALA`: `Numero_Sala`.
- PK de `MEDICOS`: `CRM`.
- PK de `PACIENTES`: `RG`.
- PK de `FUNCIONARIOS`: `Matricula`.
- PK de `CONSULTAS`: `Codigo_Consulta`.
- FK `MEDICOS.Numero_Sala` → `SALA.Numero_Sala` (`ON DELETE RESTRICT`).
- FK `CONSULTAS.CRM` → `MEDICOS.CRM` (`ON DELETE RESTRICT`).
- FK `CONSULTAS.RG` → `PACIENTES.RG` (`ON DELETE RESTRICT`).
- `UNIQUE (CRM, Data_Horario)` em `CONSULTAS`.
- `UNIQUE (CPF)` em `MEDICOS` e `UNIQUE (Andar)` em `SALA`.

## Decisões tomadas

- Foram usadas chaves naturais para SALA, MEDICOS, PACIENTES e FUNCIONARIOS.
- `CONSULTAS` usa chave substituta (`Codigo_Consulta`) por ser mais simples e estável.
- `Andar` recebeu `UNIQUE` porque o modelo de referência do enunciado assim o define,
  embora em um sistema real vários consultórios possam compartilhar o mesmo andar.
- O relacionamento de `FUNCIONARIOS` não foi inventado, pois o enunciado não o define.
