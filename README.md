
# 🛒 Loja Tech — Banco de Dados

## 📌 Sobre o projeto

Este projeto consiste no desenvolvimento de um banco de dados relacional para uma loja de produtos tecnológicos, utilizando MySQL.

O sistema foi desenvolvido com o objetivo de organizar e gerenciar informações de clientes, produtos, categorias, pedidos e itens de pedidos, facilitando o controle das operações da loja.

## 🛠️ Tecnologias utilizadas

- **MySQL:** Sistema de gerenciamento de banco de dados relacional.
- **SQL:** Linguagem utilizada para criação, manipulação e consulta dos dados.
- **MySQL Workbench:** Ferramenta utilizada para desenvolver e executar os comandos SQL.

## 🗂️ Estrutura do banco de dados

O banco de dados se chama `loja_tech` e possui as seguintes tabelas:

| Tabela | Descrição |
|---|---|
| `categorias` | Armazena as categorias dos produtos. |
| `produtos` | Armazena informações dos produtos, preços e estoque. |
| `clientes` | Armazena os dados dos clientes. |
| `pedidos` | Registra os pedidos realizados pelos clientes. |
| `itens_pedido` | Registra os produtos e quantidades de cada pedido. |
| `log_operacoes` | Estrutura para registrar operações realizadas no sistema. |

## ⚙️ Funcionalidades desenvolvidas

- Criação do banco de dados e suas tabelas.
- Definição de chaves primárias e estrangeiras.
- Relacionamento entre clientes, produtos, categorias e pedidos.
- Cadastro de produtos e categorias.
- Cadastro de clientes.
- Registro de pedidos e itens de pedidos.
- Controle de preços e estoque.
- Utilização de campos automáticos, como datas de criação e atualização.
- Consultas SQL para conferência dos registros.

## ▶️ Como executar o projeto

1. Instale o MySQL e o MySQL Workbench.
2. Faça o download ou clone este repositório.
3. Abra o arquivo `loja-tech-stored-procedures.sql` no MySQL Workbench.
4. Execute o script SQL.
5. Confira a criação do banco de dados e das tabelas.

**Atenção:** o script contém `DROP DATABASE IF EXISTS loja_tech`, portanto, sua execução apaga uma versão anterior desse banco de dados antes de recriá-lo.

## 📁 Arquivo do projeto

- `loja-tech-stored-procedures.sql` — Script SQL responsável pela criação e inserção dos dados do banco.

## 🎓 Objetivo acadêmico

Projeto desenvolvido como atividade prática de Banco de Dados, com o objetivo de aplicar conhecimentos sobre modelagem relacional, criação de tabelas, relacionamentos, integridade referencial e manipulação de dados utilizando SQL.

---

**Desenvolvido por:** Patricia Cristina Silva Neves

