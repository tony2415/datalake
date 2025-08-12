#!/bin/bash

# 📋 Script para Aplicar Políticas IAM no MinIO
# Cria e aplica todas as políticas de controle de acesso

set -e

echo "📋 Aplicando Políticas IAM MinIO..."

# Configurações
MINIO_ALIAS="minio-local"
POLICY_DIR="./policies"

# Verificar se o diretório de políticas existe
if [ ! -d "$POLICY_DIR" ]; then
    echo "❌ Erro: Diretório de políticas não encontrado: $POLICY_DIR"
    exit 1
fi

# ========================================
# 📝 CRIAR POLÍTICAS NO MINIO
# ========================================

echo "📝 Criando políticas IAM..."

# Política Acadêmica
echo "🎓 Aplicando política acadêmica..."
mc admin policy create $MINIO_ALIAS academic-data-policy $POLICY_DIR/academic-data-policy.json

# Política Financeira  
echo "💰 Aplicando política financeira..."
mc admin policy create $MINIO_ALIAS financial-data-policy $POLICY_DIR/financial-data-policy.json

# Política RH
echo "👥 Aplicando política RH..."
mc admin policy create $MINIO_ALIAS hr-data-policy $POLICY_DIR/hr-data-policy.json

# Política Operacional
echo "⚙️ Aplicando política operacional..."
mc admin policy create $MINIO_ALIAS operational-data-policy $POLICY_DIR/operational-data-policy.json

# Política Analytics (acesso amplo)
echo "🥇 Aplicando política analytics..."
mc admin policy create $MINIO_ALIAS analytics-data-policy $POLICY_DIR/analytics-data-policy.json

echo "✅ Todas as políticas foram criadas com sucesso!"

# ========================================
# 🔍 VERIFICAR POLÍTICAS CRIADAS
# ========================================

echo "🔍 Políticas disponíveis:"
mc admin policy list $MINIO_ALIAS

echo ""
echo "🎉 Políticas IAM configuradas!"
echo "💡 Próximo passo: Execute setup-minio-security.sh para criar usuários e aplicar políticas"
