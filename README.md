# Relatório Diário de Vendas com Stored Procedure

Este projeto consiste em uma solução em SQL para automatizar o levantamento diário da quantidade de produtos comprados em uma empresa de vendas, atendendo aos requisitos propostos no desafio técnico.

## 📋 Descrição do Projeto

Uma empresa de vendas necessita de um relatório diário consolidando a quantidade total de produtos movimentados por dia. Para otimizar essa consulta e agilizar o processo de tomada de decisão, foi desenvolvida uma **Stored Procedure** que realiza o agrupamento e a soma automatizada desses dados diretamente no banco de dados.

## 🛠️ Tecnologias Utilizadas

* **SGBD:** MySQL
* **Editor de Código:** Visual Studio Code (VS Code)

## 🗄️ Estrutura do Banco de Dados

A solução simula um cenário real com uma tabela de compras estruturada da seguinte forma:

* `id` (INT, Chave Primária, Auto Incremento)
* `produto_id` (INT, Identificador do Produto)
* `quantidade` (INT, Quantidade comprada)
* `data_compra` (DATE, Data em que a compra foi realizada)

## 🚀 Como Executar o Projeto

1. Certifique-se de ter um servidor de banco de dados ativo em sua máquina.
2. Execute o script contido no arquivo `solucao.sql` para criar o banco de dados, a tabela de exemplo e popular com dados fictícios.
3. Chame a procedure criada executando o seguinte comando SQL na sua IDE ou terminal:

```sql
CALL RelatorioDiarioCompras();


📬 Contato

Desenvolvido por Sâmila Albuquerque.
