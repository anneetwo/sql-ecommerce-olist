# 🛒 SQL para Negócios: E-commerce Olist

![SQL](https://img.shields.io/badge/SQL-analítico-336791?logo=postgresql&logoColor=white)
![DuckDB](https://img.shields.io/badge/DuckDB-FFF000?logo=duckdb&logoColor=black)

Estudo de caso que responde **11 perguntas de negócio** de um e-commerce brasileiro usando apenas SQL. A base é a da **Olist**, com cerca de 100 mil pedidos reais (anonimizados) feitos entre 2016 e 2018.

O objetivo é mostrar como transformo uma pergunta de negócio em consulta e a consulta em uma **recomendação**.

---

## 🗂️ Modelo de dados

```mermaid
erDiagram
    customers ||--o{ orders : faz
    orders ||--|{ order_items : contem
    orders ||--o{ payments : "pago com"
    orders ||--o{ reviews : recebe
    products ||--o{ order_items : "vendido em"
    sellers ||--o{ order_items : vende
```

> ⚠️ Na Olist, `customer_id` muda a cada pedido. Para medir recompra e retenção uso `customer_unique_id`.

---

## ❓ Perguntas e consultas

| # | Pergunta de negócio | Técnicas de SQL | Consulta |
|---|---|---|---|
| 1 | Qual o tamanho do negócio? | agregações, CTE | [01](sql/01_visao_geral.sql) |
| 2 | A receita está crescendo mês a mês? | `date_trunc`, `lag`, soma acumulada | [02](sql/02_receita_mensal.sql) |
| 3 | Quais categorias mais faturam? | joins, participação com window | [03](sql/03_top_categorias.sql) |
| 4 | Onde estão os clientes e quanto pesa o frete? | agregação por UF | [04](sql/04_vendas_por_estado.sql) |
| 5 | Os clientes voltam a comprar? | `case`, distribuição | [05](sql/05_recompra.sql) |
| 6 | Quantos % de cada coorte voltam nos meses seguintes? | análise de coorte, `filter` | [06](sql/06_coorte_retencao.sql) |
| 7 | Quem são os melhores clientes? | segmentação **RFM**, `ntile` | [07](sql/07_segmentacao_rfm.sql) |
| 8 | Atraso na entrega derruba a nota? | datas, join com avaliações | [08](sql/08_atraso_e_avaliacao.sql) |
| 9 | Em quais estados mais atrasa? | `having`, ranking | [09](sql/09_atraso_por_estado.sql) |
| 10 | Como os clientes pagam? | agregação condicional | [10](sql/10_pagamentos.sql) |
| 11 | A receita depende de poucos vendedores? | análise de **Pareto** | [11](sql/11_concentracao_vendedores.sql) |

Os resultados de cada consulta ficam em [`resultados/`](resultados/).

---

## 💡 Principais achados e recomendações

Números obtidos rodando as consultas sobre a base completa (96.478 pedidos, R$ 15,4 milhões em receita, ticket médio de R$ 159,83).

| Achado | Recomendação |
|---|---|
| **97% dos clientes compraram uma única vez**; só 3% voltaram (consulta 5) | Retenção é o maior espaço de crescimento: régua de e-mail pós-entrega e cupom de 2ª compra |
| **Atraso derruba a nota de 4,28 para 2,55**, e 54,6% dos pedidos atrasados recebem nota 1 ou 2, contra 9,5% no prazo (consulta 8) | Prometer prazos mais realistas e avisar o cliente antes que o atraso aconteça |
| **Nordeste concentra os atrasos**: AL (23,9% dos pedidos), MA (19,7%), PI (16%) e CE (15,3%) (consulta 9) | Revisar transportadoras e prazos estimados para essas rotas |
| **18% dos vendedores (532) geram 80% da receita** (consulta 11) | Programa de relacionamento para os vendedores-chave e acompanhamento do risco de perdê-los |
| **75% dos pedidos são no cartão**, em média em 3,5 parcelas, com ticket maior que boleto (R$ 163 vs R$ 145) (consulta 10) | Destacar parcelamento sem juros em produtos de ticket alto |

---|---|
| _% de clientes que compram só uma vez (consulta 5)_ | |
| _Nota média com atraso vs no prazo (consulta 8)_ | |
| _Estados com mais atraso (consulta 9)_ | |
| _% da receita concentrada nos maiores vendedores (consulta 11)_ | |

---

## ▶️ Como executar

1. Baixe a base no Kaggle: [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) e descompacte os CSVs em `data/`
2. Rode:

```bash
pip install -r requirements.txt
python scripts/rodar_consultas.py
```

Cada consulta também pode ser executada sozinha no DuckDB, no DBeaver ou em qualquer editor SQL (rode antes o `sql/00_setup.sql`). A sintaxe é SQL padrão; as poucas funções específicas (`date_trunc`, `date_diff`) têm equivalentes diretos no PostgreSQL e no BigQuery.

## 📚 Fonte

Olist, *Brazilian E-Commerce Public Dataset*, disponível no Kaggle sob licença CC BY-NC-SA 4.0.

---

Feito por **Anne** · [GitHub](https://github.com/anneetwo)
