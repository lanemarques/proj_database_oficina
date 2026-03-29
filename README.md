# 🛠 Sistema de Banco de Dados - Oficina Mecânica

## 📌 Descrição do Projeto

Este projeto consiste na modelagem e implementação de um banco de dados para uma oficina mecânica, utilizando MySQL.

O objetivo é representar o fluxo completo de atendimento: desde o cadastro de clientes e veículos até a geração de orçamentos, execução de serviços e controle de pagamentos.

---

## 🎯 Objetivo

Aplicar conceitos de modelagem relacional e SQL, incluindo:

* Criação de esquema lógico
* Definição de relacionamentos
* Inserção de dados para testes
* Construção de consultas SQL com diferentes níveis de complexidade

---

## 🧱 Estrutura do Banco de Dados

### Tabelas principais:

* **clients** → Armazena dados dos clientes
* **vehicles** → Veículos associados aos clientes
* **mechanics** → Mecânicos da oficina
* **serviceTypes** → Tipos de serviços disponíveis
* **budgets** → Orçamentos realizados para os veículos
* **budgetServices** → Relação entre orçamentos e serviços (N:N)
* **payments** → Controle de pagamentos dos orçamentos

---

## 🔗 Relacionamentos

* Um cliente pode possuir vários veículos
* Um veículo pode possuir vários orçamentos
* Um orçamento pode conter vários serviços
* Um serviço pode estar em vários orçamentos
* Um orçamento está associado a um pagamento
* Um mecânico pode ser responsável por vários orçamentos

---

## ⚙️ Regras de Negócio

* Orçamentos possuem status: **Pendente, Aprovado ou Cancelado**
* Pagamentos possuem status: **Pendente, Pago ou Atrasado**
* O valor total de um orçamento é calculado com base nos serviços vinculados:

```
quantidade * valor do serviço
```

---

## 💾 Script SQL

O projeto inclui:

* Criação do banco de dados
* Criação das tabelas com chaves primárias e estrangeiras
* Inserção de dados fictícios
* Consultas para análise

Arquivo principal:

```
oficina_veiculo_bom.sql
```

---

## 📊 Consultas Implementadas

O projeto contempla consultas que atendem aos requisitos do desafio:

### 🔹 Consultas simples (SELECT)

* Listagem de dados de clientes, veículos e serviços

### 🔹 Filtros (WHERE)

* Orçamentos pendentes
* Pagamentos atrasados
* Cliente específico

### 🔹 Atributos derivados

* Cálculo do valor total dos orçamentos:

```
SUM(quantity * svValue)
```

### 🔹 Ordenação (ORDER BY)

* Ranking de orçamentos mais caros
* Clientes que mais gastaram

### 🔹 Agrupamentos (GROUP BY)

* Total gasto por cliente
* Serviços por mecânico

### 🔹 Filtros em grupo (HAVING)

* Orçamentos com valor total acima de determinado limite

### 🔹 Junções (JOINs)

* Consultas envolvendo múltiplas tabelas para análise completa do sistema

---

## 📈 Exemplos de Análises

* Total gasto por cliente
* Orçamentos pendentes com valor estimado
* Mecânicos com maior volume de serviços
* Clientes com pagamentos atrasados
* Orçamentos mais caros
* Gastos por período (filtro por data)

---

## 🔄 Fluxo do Sistema

```
Cliente → Veículo → Orçamento → Serviços → Pagamento
```

---

## ▶️ Como Executar

1. Abra o MySQL Workbench
2. Execute o script SQL completo
3. Utilize as consultas para análise dos dados

---

## 📝 Observações

* Os dados utilizados são fictícios
* Projeto desenvolvido para fins acadêmicos
* Estrutura preparada para simular um cenário real de oficina mecânica

---

## 🚀 Autor

Projeto desenvolvido para prática de modelagem de banco de dados e SQL.
