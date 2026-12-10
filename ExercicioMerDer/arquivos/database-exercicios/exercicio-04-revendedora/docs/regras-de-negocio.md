# Regras de Negócio

- **RN01** — Todo automóvel possui RENAVAM único e placa única.
- **RN02** — Cada negócio envolve exatamente um automóvel, um cliente e um vendedor.
- **RN03** — Um automóvel pode aparecer em no máximo um negócio neste exercício.
- **RN04** — Um cliente pode comprar vários automóveis; um vendedor pode fechar vários negócios.
- **RN05** — Preço do automóvel, preço pago e salário fixo não podem ser negativos.
- **RN06** — Ano de fabricação não pode ser posterior ao ano do modelo.
- **RN07** — Não é permitido excluir cliente, vendedor ou automóvel com negócio vinculado.
- **RN08** — RENAVAM, placa, CEP e telefone são dados fictícios de teste.

## Restrições de integridade

- PK de `AUTOMOVEL`: `RENAVAM`.
- PK de `CLIENTE`: `Codigo_Cliente`.
- PK de `VENDEDOR`: `Codigo_Vendedor`.
- PK de `NEGOCIO`: `Codigo_Negocio`.
- FK `NEGOCIO.Codigo_Cliente` → `CLIENTE.Codigo_Cliente`.
- FK `NEGOCIO.Codigo_Vendedor` → `VENDEDOR.Codigo_Vendedor`.
- FK `NEGOCIO.RENAVAM` → `AUTOMOVEL.RENAVAM`.
- `UNIQUE` em `AUTOMOVEL.Placa`, `CLIENTE.Telefone`, `VENDEDOR.Telefone` e
  `NEGOCIO.RENAVAM` (uma venda por veículo).
- `CHECK` de preço/salário não negativos, portas entre 2 e 5, anos plausíveis e
  `Ano_Fabricacao <= Ano_Modelo`.

## Decisões tomadas

- `NEGOCIO` usa PK substituta (`Codigo_Negocio`) por ser mais simples e imutável.
- `RENAVAM` é a PK natural do automóvel e `UNIQUE` no negócio, impedindo dupla venda.
- Preços e salários usam `DECIMAL(12,2)` / `DECIMAL(10,2)` para evitar erro de arredondamento.
- A massa usa prefixos `FICT-`, `FICTPL-`, `TEL-FICT-` e `CEP-FICT-` para deixar claro que
  os identificadores não são reais.
