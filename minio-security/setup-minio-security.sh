#!/bin/bash

# 🔐 Script de Configuração de Segurança MinIO
# Configuração automática de usuários, grupos e políticas

set -e

echo "🔐 Configurando Segurança MinIO - Controle de Acesso por Schema"

# Configurações do MinIO
MINIO_HOST="http://localhost:9000"
MINIO_ALIAS="minio-local"

# Configurar alias do MinIO Client
echo "📡 Configurando conexão MinIO..."
mc alias set $MINIO_ALIAS $MINIO_HOST admin admin123

# ========================================
# 👥 CRIAR USUÁRIOS POR ÁREA DE NEGÓCIO
# ========================================

echo "👤 Criando usuários por área..."

# Usuários Acadêmicos
echo "🎓 Criando usuário acadêmico..."
mc admin user add $MINIO_ALIAS academic-user AcademicPass123!
mc admin user add $MINIO_ALIAS academic-powerbi PowerBIAcademic123!

# Usuários Financeiros  
echo "💰 Criando usuário financeiro..."
mc admin user add $MINIO_ALIAS financial-user FinancialPass123!
mc admin user add $MINIO_ALIAS financial-powerbi PowerBIFinancial123!

# Usuários RH
echo "👥 Criando usuário RH..."
mc admin user add $MINIO_ALIAS hr-user HRPass123!
mc admin user add $MINIO_ALIAS hr-powerbi PowerBIHR123!

# Usuários Operacionais
echo "⚙️ Criando usuário operacional..."
mc admin user add $MINIO_ALIAS operational-user OperationalPass123!
mc admin user add $MINIO_ALIAS operational-powerbi PowerBIOperational123!

# Usuário Analytics (acesso a camada Gold)
echo "🥇 Criando usuário analytics..."
mc admin user add $MINIO_ALIAS analytics-user AnalyticsPass123!
mc admin user add $MINIO_ALIAS analytics-powerbi PowerBIAnalytics123!

echo "✅ Usuários criados com sucesso!"

# ========================================
# 🏗️ CRIAR GRUPOS ORGANIZACIONAIS  
# ========================================

echo "👥 Criando grupos organizacionais..."

# Grupos por área
mc admin group add $MINIO_ALIAS academic-team academic-user academic-powerbi
mc admin group add $MINIO_ALIAS financial-team financial-user financial-powerbi  
mc admin group add $MINIO_ALIAS hr-team hr-user hr-powerbi
mc admin group add $MINIO_ALIAS operational-team operational-user operational-powerbi
mc admin group add $MINIO_ALIAS analytics-team analytics-user analytics-powerbi

# Grupo de Leitura Geral (para dashboards executivos)
mc admin group add $MINIO_ALIAS executive-dashboard analytics-user analytics-powerbi

echo "✅ Grupos criados com sucesso!"

# ========================================
# 📝 CRIAR POLÍTICAS IAM
# ========================================

echo "📋 Aplicando políticas de acesso..."

# Aplicar política acadêmica
mc admin policy attach $MINIO_ALIAS academic-data-policy --group academic-team

# Aplicar política financeira
mc admin policy attach $MINIO_ALIAS financial-data-policy --group financial-team

# Aplicar política RH
mc admin policy attach $MINIO_ALIAS hr-data-policy --group hr-team

# Aplicar política operacional
mc admin policy attach $MINIO_ALIAS operational-data-policy --group operational-team

# Aplicar política analytics (acesso amplo)
mc admin policy attach $MINIO_ALIAS analytics-data-policy --group analytics-team

echo "✅ Políticas aplicadas com sucesso!"

# ========================================
# 🔍 VERIFICAR CONFIGURAÇÃO
# ========================================

echo "🔍 Verificando configuração..."

echo "👤 Usuários criados:"
mc admin user list $MINIO_ALIAS

echo "👥 Grupos criados:"
mc admin group list $MINIO_ALIAS

echo "📋 Políticas disponíveis:"
mc admin policy list $MINIO_ALIAS

echo ""
echo "🎉 Configuração de segurança MinIO concluída!"
echo "📊 Agora você pode configurar PowerBI com credenciais específicas por área"
echo ""
echo "💡 Credenciais por área:"
echo "🎓 Acadêmico PowerBI: academic-powerbi / PowerBIAcademic123!"
echo "💰 Financeiro PowerBI: financial-powerbi / PowerBIFinancial123!" 
echo "👥 RH PowerBI: hr-powerbi / PowerBIHR123!"
echo "⚙️ Operacional PowerBI: operational-powerbi / PowerBIOperational123!"
echo "🥇 Analytics PowerBI: analytics-powerbi / PowerBIAnalytics123!"
