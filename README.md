# 🗄️ Portfólio de Análise de Dados com SQL (MySQL)

Repositório dedicado aos projetos práticos de **SQL aplicados à Análise de Dados**, desenvolvidos durante a formação intensiva na **Generation Brasil**. Os projetos evoluem progressivamente de consultas exploratórias e métricas de engajamento até modelagem relacional, cruzamento multi-tabela (`JOIN`), regras de negócio condicionais (`CASE WHEN`) e filtros avançados de agregação (`HAVING`).

O foco deste portfólio é demonstrar capacidade de **traduzir perguntas de negócio em consultas SQL limpas, reprodutíveis e orientadas a indicadores (KPIs)**.

---

## 🧭 Visão Geral dos Projetos

| Projeto / Pasta | Domínio de Negócio | Banco de Dados | Principais Competências SQL |
| :--- | :--- | :--- | :--- |
| **desafio_01_SQL** | Produto Digital & Rede Social (**GenSocial**) | `midia_social_db` | Filtros compostos (`WHERE`, `AND`), agregações (`COUNT`, `SUM`, `AVG`), agrupamento (`GROUP BY`) e ranqueamento (`ORDER BY`, `LIMIT`). |
| **desafio_02_SQL** | Varejo & Performance Comercial | `vendas_lab2_db` | Modelagem relacional (`PK`/`FK`), cruzamento de tabelas fato e dimensão (`INNER JOIN`), faturamento por cliente/produto e curva de top clientes. |
| **desafio_03_SQL** | Inteligência Comercial & Regras de Negócio | `vendas_lab2_db` | Junções múltiplas, `WHERE` vs. `HAVING`, segmentação dinâmica (`CASE WHEN`), funções de texto (`SUBSTRING`, `LOWER`) e scripts modulares. |

---

## 📂 Detalhamento dos Projetos

### 1️⃣ Lab 01 — Análise de Engajamento e Audiência (`midia_social_db`)

Exploração da base de usuários da plataforma fictícia **GenSocial** (`dados_usuarios`) para avaliar crescimento da base, perfil demográfico e distribuição de engajamento (publicações, curtidas e seguidores).

* **Perguntas de Negócio Respondidas (8 tarefas):**
  * Ranking de contas por volume de seguidores e top 3 criadores por curtidas.
  * Segmentação por gênero e safra de entrada (`data_ingresso` antes/depois de 2020).
  * Identificação de perfis com alta produção de conteúdo (`> 100` posts) e baixo alcance (`< 500` curtidas).
  * Consolidação total de publicações, curtidas por gênero e média de curtidas para contas com mais de 200 seguidores.
* **Recursos Aplicados:** `CREATE DATABASE`, `CREATE TABLE`, `INSERT INTO`, `SELECT`, `WHERE`, `AND`, `COUNT`, `SUM`, `AVG`, `GROUP BY`, `ORDER BY DESC`, `LIMIT`.

---

### 2️⃣ Lab 02 — Análise de Vendas Relacionais com JOIN (`vendas_lab2_db`)

Estruturação de um banco relacional normalizado composto pela tabela transacional **`pedidos`** conectada às tabelas cadastrais **`clientes`** e **`produtos`**, com foco em faturamento, giro de estoque e retenção.

* **Perguntas de Negócio Respondidas (5 tarefas):**
  * Faturamento acumulado por cliente e ranqueamento dos **Top 3 clientes** em receita.
  * Identificação do produto líder em volume de unidades vendidas (**Produto A**, 40 unidades) e receita gerada por SKU.
  * Monitoramento do volume diário de pedidos realizados.
* **Recursos Aplicados:** Chaves primárias e estrangeiras (`PRIMARY KEY`, `FOREIGN KEY`), `INNER JOIN`, `SUM`, `COUNT`, `GROUP BY`, `ORDER BY DESC`, `LIMIT`.

---

### 3️⃣ Desafio 03 — Inteligência de Vendas, Segmentação e Tratamento de Texto (`vendas_lab2_db`)

Desafio prático desenvolvido em seis scripts independentes (`1.sql` a `6.sql`), integrando regras de classificação comercial, filtros de recorrência em janelas temporais e padronização de strings.

* **Perguntas de Negócio Respondidas (6 scripts modulares):**
  * **`1.sql`:** Pedidos de produtos com preço unitário superior a R$ 25,00.
  * **`2.sql`:** Volume total de itens solicitados por cliente, ordenado do maior para o menor.
  * **`3.sql`:** Receita total por produto com classificação automática (`Receita Alta` acima de R$ 300,00 vs. `Receita Baixa`).
  * **`4.sql`:** Clientes recorrentes em dezembro de 2023 com pelo menos 2 pedidos individuais acima de R$ 100,00.
  * **`5.sql`:** Relatório de pedidos exibindo identificação abreviada do cliente (3 primeiros caracteres), produto e total.
  * **`6.sql`:** Consolidação de demanda por produto com nomes normalizados em letras minúsculas e ordenação alfabética.
* **Recursos Aplicados:** `INNER JOIN` múltiplo, `WHERE` com `BETWEEN`, `HAVING`, `CASE WHEN ... THEN ... ELSE ... END`, `SUBSTRING`, `LOWER`, `ORDER BY` e aliases (`AS`).

---
## 🙏 Créditos e Referências

* **Formação:** Bootcamp de Análise de Dados — **Generation Brasil**
* **Material Base e Desafios Propostos:** Repositório oficial das aulas de SQL conduzidas por **[Rafael Queiróz](https://github.com/rafaelq80/mysql_ad/tree/main)**, utilizado como base de estudo e ponto de partida para as consultas e análises desenvolvidas neste portfólio.
