# 🗄️ PSQL — Programação SQL

| Campo | Informação |
|---|---|
| **Curso** | CTeSP em Redes e Sistemas Informáticos |
| **Instituição** | ISTEC Porto |
| **Ano Letivo** | 2023/2024 |
| **Semestre** | 2º Semestre |
| **Unidade Curricular** | Programação SQL |
| **Docente** | Prof. Hugo Pires |
| **Estudante** | Gonçalo Lopes Fernandes |
| **Número de Aluno** | 2022148 |
| **Nota Final** | ⏳ Pendente (publicação prevista: junho 2026) |

---

## 📖 Sobre esta UC

Unidade curricular dedicada ao design, criação e exploração de bases de dados relacionais com MySQL. Foram abordados os fundamentos da modelação relacional, criação e relacionamento de tabelas, manipulação de dados (CRUD), consultas avançadas com JOIN, criação de visualizações (VIEWs) e desenvolvimento de projetos completos de bases de dados.

---

## 📁 Estrutura do Repositório

```
PSQL-programacao-sql/
├── exercicios/       # Fichas de aula, scripts SQL e capturas de ecrã (49 itens)
├── material/         # Fichas de aula, dumps SQL e documentação de apoio
│   ├── loja.sql
│   ├── minhabasededados.sql
│   ├── rsi.sql
│   ├── clientes.sql
│   ├── Ficha de aula 1 - SQL.pdf
│   ├── Ficha de aula 2 - SQL.pdf
│   ├── P SQL Aula 30_4.pdf
│   └── Sistema de Gestão de Loja com Produtos Variados.pdf
└── notas/            # Apontamentos e autoavaliação
```

---

## ✅ Trabalhos Realizados

| Trabalho | Descrição | Data | Tipo |
|---|---|---|---|
| Ficha de Aula 1 — SQL | 20 conceitos fundamentais: SELECT, WHERE, ORDER BY, GROUP BY, funções de agregação | 17/04/2024 | Ficha Teórica |
| Ficha de Aula 2 — SQL | 20 conceitos avançados: JOIN, subquery, FK, índices, normalização, funções de string/data | 17/04/2024 | Ficha Teórica |
| Exercício (rsi) | Criação de tabela `aluno` com inserção de registos na BD `rsi` | Abr 2024 | Exercício |
| Exercício (loja) | BD `loja` com tabelas `clientes`, `produtos`, `vendas` e queries SELECT com INNER JOIN | Abr 2024 | Exercício |
| Sistema de Gestão de Eventos | BD com 5 tabelas: `Evento`, `Participante`, `Inscricao`, `Recurso`, `EventoRecurso`; CRUD completo e consultas multi-tabela | 30/04/2024 | Projeto |
| Sistema de Gestão de Loja | BD `minhabasededados` com 5 tabelas e 9 VIEWs; INSERT, UPDATE, DELETE e simulação de rollback | 13/05/2024 | Projeto |
| Autoavaliação | Reflexão escrita sobre o desempenho na UC | 2024 | Documento |

---

## 🗃️ Bases de Dados Desenvolvidas

### `loja` — Sistema de Loja Simples
- **Tabelas:** `clientes`, `produtos`, `vendas`
- **Destaques:** relações via `id_cliente` / `id_produto`, queries com INNER JOIN

### `minhabasededados` — Sistema de Gestão de Loja Completo
- **Tabelas:** `categorias`, `clientes`, `detalhespedido`, `pedidos`, `produtos`
- **VIEWs (9):** `ClientesAtivos`, `ClientesMaisPedidos`, `DetalhesPedidoComTotal`, `PedidosPorCliente`, `PedidosPorStatus`, `PedidosRecentes`, `ProdutosDisponiveis`, `ProdutosMaisVendidos`, `ProdutosPorCategoria`
- **Destaques:** FK entre todas as tabelas, UPDATE de preços/stock/status, DELETE com simulação

### `sistema de gestão de eventos`
- **Tabelas:** `evento`, `eventorecurso`, `inscricao`, `participante`, `recurso`
- **Destaques:** relação muitos-para-muitos entre eventos e recursos, CRUD completo

---

## 🧠 Conceitos-Chave

| Conceito | Descrição |
|---|---|
| `CREATE TABLE` | Criação de tabelas com tipos de dados e constraints |
| `PRIMARY KEY` / `AUTO_INCREMENT` | Identificador único de cada registo |
| `FOREIGN KEY` | Integridade referencial entre tabelas |
| `INSERT INTO` | Inserção de registos |
| `SELECT` / `WHERE` / `ORDER BY` | Consulta, filtragem e ordenação de dados |
| `INNER JOIN` | Combinação de dados entre tabelas relacionadas |
| `GROUP BY` / `HAVING` | Agrupamento e filtragem de grupos |
| `COUNT()` / `SUM()` / `AVG()` / `MAX()` / `MIN()` | Funções de agregação |
| `LIKE` / `IN` / `BETWEEN` | Padrões e intervalos de pesquisa |
| `UPDATE` / `DELETE` | Atualização e remoção de registos |
| `CREATE VIEW` | Criação de visualizações (queries guardadas) |
| `ALTER TABLE` | Modificação da estrutura de tabelas existentes |
| `DATE_SUB` / `INTERVAL` / `NOW()` | Funções de data e hora |
| Subqueries | Consultas aninhadas dentro de outras consultas |
| Normalização | Organização eficiente dos dados em tabelas |

---

## 🛠️ Ferramentas Utilizadas

- **MySQL / MariaDB** — Sistema de gestão de bases de dados relacional
- **phpMyAdmin** — Interface gráfica para administração do MySQL
- **XAMPP** — Ambiente local de desenvolvimento

---

<div align="center">

**CTeSP em Redes e Sistemas Informáticos · ISTEC Porto · 2023/2024**

</div>
