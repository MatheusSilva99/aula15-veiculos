
# Aula 15 - Sistema de Cadastro de Veículos

Projeto desenvolvido para a atividade da Aula 15.

## Projetos

- app_veiculos: Aplicativo desenvolvido em Flutter.
- api_veiculos: Back-end desenvolvido em Dart.

## Tecnologias utilizadas

- Flutter
- Dart
- SQLite
- Shelf
- HTTP

## Funcionalidades

- Cadastrar veículos.
- Listar veículos.
- Editar veículos.
- Excluir veículos.
- Autenticação por token.
- Armazenamento de dados utilizando SQLite.

## Dados dos veículos

Cada veículo possui:
- Marca
- Modelo
- Ano

## Rotas da API

- POST /login
- GET /veiculos
- POST /veiculos
- PUT /veiculos/:id
- DELETE /veiculos/:id

## Banco de dados

O sistema utiliza SQLite para armazenar
os veículos de forma persistente.
