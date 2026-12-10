# Levantamento de Requisitos

## Contexto

Uma clínica precisa controlar suas salas, médicos, pacientes, funcionários e consultas.
Cada atendimento relaciona um médico e um paciente em uma data e hora. O sistema deve
permitir acompanhar a agenda, a produção por profissional e a distribuição dos
atendimentos por especialidade.

## Entidades identificadas

- **SALA** — sala física da clínica, localizada em um andar.
- **MEDICOS** — profissionais que realizam consultas.
- **PACIENTES** — pessoas atendidas pela clínica.
- **FUNCIONARIOS** — equipe administrativa e de apoio.
- **CONSULTAS** — atendimentos realizados por um médico a um paciente.

## Atributos identificados

- **SALA:** número da sala, andar.
- **MEDICOS:** CRM, nome, idade, especialidade, CPF, data de admissão, sala.
- **PACIENTES:** RG, nome, data de nascimento, cidade, doença, plano de saúde.
- **FUNCIONARIOS:** matrícula, nome, data de nascimento, data de admissão, cargo, salário.
- **CONSULTAS:** código, data/horário, CRM do médico, RG do paciente.

## Relacionamentos identificados

- Uma **SALA** pode alocar vários **MEDICOS**; cada médico ocupa uma sala principal.
- Um **MEDICO** realiza várias **CONSULTAS**; cada consulta tem um médico.
- Um **PACIENTE** recebe várias **CONSULTAS**; cada consulta tem um paciente.
- **FUNCIONARIOS** não possui relacionamento definido no enunciado.

## Requisitos funcionais

- RF01 — Cadastrar salas e médicos com sua sala de atendimento.
- RF02 — Cadastrar pacientes e funcionários.
- RF03 — Agendar consultas com médico, paciente, data e hora.
- RF04 — Impedir que o mesmo médico tenha duas consultas no mesmo horário.
- RF05 — Listar a agenda completa com médico, paciente, especialidade e sala.
- RF06 — Contar consultas por médico, por especialidade e por paciente.
- RF07 — Identificar médicos sem consultas e pacientes com mais de um atendimento.

## Requisitos não funcionais

- RNF01 — MySQL 8.0.16 ou superior.
- RNF02 — `utf8mb4` para nomes e textos.
- RNF03 — Dados de pacientes, médicos e funcionários totalmente fictícios.
- RNF04 — Integridade referencial garantida por FKs.
- RNF05 — Scripts reexecutáveis a partir do DDL.

## Dúvidas / hipóteses de modelagem

- O enunciado não define histórico de salas; a sala da consulta é inferida pela sala
  **atual** do médico. Um histórico de alocações seria uma evolução do modelo.
- Cada médico está associado a uma única sala principal, e cada andar possui uma única
  sala neste exercício (restrição `UNIQUE` em `Andar`), conforme o modelo proposto.
- `FUNCIONARIOS` foi mantida isolada por não haver relacionamento explícito no enunciado.
- Doença e plano de saúde foram modelados como texto para manter o escopo introdutório.
