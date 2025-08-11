#!/bin/bash

echo "🚀 Iniciando DBT Docs Auto-Refresh para MinIO..."

# Instalar dependências
apt-get update && apt-get install -y git curl --no-install-recommends
pip install --no-cache-dir dbt-core dbt-duckdb

echo "⏳ Aguardando MinIO..."
while ! curl -f -s http://minio:9000/minio/health/live > /dev/null 2>&1; do
  sleep 5
  echo "Aguardando MinIO..."
done
echo "✅ MinIO disponível!"

cd /usr/app

# Setup inicial
echo "📦 Instalando dependências do projeto..."
dbt deps
echo "🔍 Testando conexão..."
dbt debug
echo "⚙️ Compilando modelos..."
dbt compile
echo "📚 Gerando documentação..."
dbt docs generate

# Auto-refresh em background
echo "🔄 Iniciando auto-refresh a cada ${REFRESH_INTERVAL:-300}s..."
(
  while true; do
    sleep ${REFRESH_INTERVAL:-300}
    echo "🔄 [$(date)] Auto-atualizando documentação..."
    dbt deps --quiet 2>/dev/null || true
    dbt compile --quiet 2>/dev/null || true
    dbt docs generate --quiet 2>/dev/null || true
    echo "✅ [$(date)] Documentação atualizada!"
  done
) &

echo "🌐 Servidor iniciado em http://localhost:8080"
echo "📡 AUTO-REFRESH ATIVO: Atualização automática a cada ${REFRESH_INTERVAL:-300}s"
dbt docs serve --host 0.0.0.0 --port 8080 --no-browser
