# Levantamento de Requisitos

## Contexto

Uma revendedora de carros usados precisa controlar seu estoque de automóveis, seus clientes,
seus vendedores e os negócios fechados. Cada venda relaciona um automóvel, um cliente e o
vendedor responsável, com data e preço pago.

## Entidades identificadas

- **AUTOMOVEL** — veículo do estoque.
- **CLIENTE** — comprador do veículo.
- **VENDEDOR** — profissional que fecha o negócio.
- **NEGOCIO** — venda que liga automóvel, cliente e vendedor.

## Atributos identificados

- **AUTOMOVEL:** RENAVAM, placa, marca, modelo, ano de fabricação, ano do modelo, cor,
  motor, número de portas, combustível, preço.
- **CLIENTE:** código, nome, sobrenome, telefone, endereço completo.
- **VENDEDOR:** código, nome, sobrenome, telefone, endereço completo, data de admissão,
  salário fixo.
- **NEGOCIO:** código, data, preço pago, cliente, vendedor, RENAVAM do automóvel.

## Relacionamentos identificados

- Um **CLIENTE** pode comprar vários **NEGOCIO**; cada negócio tem um cliente.
- Um **VENDEDOR** pode fechar vários **NEGOCIO**; cada negócio tem um vendedor.
- Um **AUTOMOVEL** pode ser vendido em no máximo um **NEGOCIO** neste exercício.

## Requisitos funcionais

- RF01 — Cadastrar automóveis do estoque com RENAVAM e placa únicos.
- RF02 — Cadastrar clientes e vendedores com endereço e contato.
- RF03 — Registrar negócios com data, preço pago, cliente, vendedor e automóvel.
- RF04 — Impedir a venda do mesmo automóvel em dois negócios.
- RF05 — Listar automóveis disponíveis (não vendidos).
- RF06 — Totalizar vendas por vendedor, por marca e por mês.
- RF07 — Identificar clientes com mais de uma compra.
- RF08 — Impedir exclusão de cliente, vendedor ou automóvel com negócio vinculado.

## Requisitos não funcionais

- RNF01 — MySQL 8.0.16 ou superior.
- RNF02 — `utf8mb4` para nomes e endereços.
- RNF03 — Dados de clientes, vendedores, RENAVAM, placas e CEP totalmente fictícios.
- RNF04 — Preços e salários com `DECIMAL`, não `FLOAT`.
- RNF05 — Integridade referencial por FKs.

## Dúvidas / hipóteses de modelagem

- Cada automóvel é vendido no máximo uma vez no escopo do exercício; por isso `RENAVAM` é
  `UNIQUE` em `NEGOCIO`.
- Não foi modelada recompra/revenda futura do mesmo veículo. Para isso, seria necessário
  um histórico de propriedade e a remoção da restrição `UNIQUE(RENAVAM)` em `NEGOCIO`.
- RENAVAM, placa, CEP e telefone são textos, pois não sofrem operações aritméticas.
- `Codigo_Negocio` é uma PK substituta; data + vendedor + automóvel não é um bom identificador.
