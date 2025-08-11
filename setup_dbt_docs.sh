#!/bin/bash

# Instala as dependências do dbt
echo "Instalando dependências do dbt..."
dbt deps

# Compila os modelos
echo "Compilando modelos..."
dbt compile

# Gera a documentação
echo "Gerando documentação..."
dbt docs generate

# Inicia o servidor de documentação
echo "Iniciando servidor de documentação na porta 8080..."
dbt docs serve --port 8080 --no-browser
