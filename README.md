# ⚙️ Sistema de Gestão para Oficina Mecânica "Mecânica Total"

Este repositório contém os scripts SQL (DDL e DML) desenvolvidos para a **Experiência Prática IV: Implementação e Manipulação de Dados** do projeto de Modelagem de Banco de Dados.

O projeto implementa o modelo lógico (DER) de um sistema para gerenciar o fluxo operacional de uma oficina mecânica.

---

## 🏗️ Modelo de Dados (Visão Geral)

O banco de dados foi projetado seguindo o **Modelo Lógico Relacional Normalizado (3FN)**.

### Entidades Principais:

* **CLIENTE** e **VEICULO**: Gerenciam o cadastro de clientes e o histórico dos veículos (relacionamento 1:N).
* **ORDEM\_SERVICO (OS)**: Entidade central que registra todo o fluxo de trabalho (abertura, status, valor total).
* **MECANICO** e **SERVICO**: Gerenciam os profissionais e os tipos de mão de obra disponíveis.
* **PECA** e **FORNECEDOR**: Controlam o estoque de peças e seus fornecedores.

### Relacionamentos N:N Resolvidos:

Os relacionamentos de muitos para muitos foram resolvidos com tabelas associativas:
* **OS\_PECA**: Liga `ORDEM_SERVICO` a `PECA`, registrando a `Quantidade_Usada`.
* **OS\_SERVICO**: Liga `ORDEM_SERVICO` a `SERVICO`, e atribui o `ID_Mecanico` responsável por aquele item de serviço.

---

## 💻 Estrutura do Repositório

| Arquivo | Descrição | Requisito da Prática IV |
| :--- | :--- | :--- |
| `DDL_CreateTables.sql` | Comandos **CREATE TABLE** com chaves primárias e estrangeiras. | Fundamentos e Preparação |
| `DML_InsertData.sql` | Comandos **INSERT INTO** para popular todas as tabelas com dados de teste. | Comandos de Inserção |
| `DML_Queries.sql` | 4 comandos **SELECT** complexos, utilizando `JOIN`, `WHERE`, `ORDER BY`, e funções de agregação. | 2 a 5 Consultas |
| `DML_Manipulation.sql` | Comandos **UPDATE** (3 exemplos) e **DELETE** (3 exemplos) com condições. | UPDATE e DELETE |

---

## 🚀 Como Executar os Scripts

Para recriar e popular o banco de dados em seu ambiente:

### 1. Configuração do Ambiente

1.  Faça o download ou clone este repositório.
2.  Abra seu cliente SQL (ex: **MySQL Workbench** ou **PGAdmin**).
3.  Crie um novo esquema de banco de dados (ex: `mecanica_total`).

### 2. Sequência de Execução

É crucial executar os scripts na ordem correta:

1.  **Executar `DDL_CreateTables.sql`**: Cria todas as tabelas do modelo.
2.  **Executar `DML_InsertData.sql`**: Insere dados de exemplo.
3.  **Executar `DML_Manipulation.sql`**: Aplica os comandos de `UPDATE` e `DELETE` simulando o fluxo de trabalho (ex: fechamento de OS).
4.  **Executar `DML_Queries.sql`**: Execute as consultas para visualizar os relatórios do sistema.

### Exemplo de Comandos Chave (DML)

```sql
-- SELECT com JOIN (Exemplo de consulta)
SELECT C.Nome AS Cliente, OS.ID_OS, OS.Valor_Total
FROM CLIENTE C
JOIN VEICULO V ON C.ID_Cliente = V.ID_Cliente
JOIN ORDEM_SERVICO OS ON V.Placa = OS.Placa_Veiculo;

-- UPDATE (Fechamento de OS)
UPDATE ORDEM_SERVICO
SET Status_OS = 'Concluída', Valor_Total = 220.00
WHERE ID_OS = 502;