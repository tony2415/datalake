# 📊 GUIA: PowerBI + MinIO com Controle de Acesso

## 🔐 CREDENCIAIS POR ÁREA DE NEGÓCIO

### 🎓 **ÁREA ACADÊMICA**
```
Usuário PowerBI: academic-powerbi
Senha: PowerBIAcademic123!
Acesso: academic-data, processed-academic
Endpoint: http://localhost:9000
```

### 💰 **ÁREA FINANCEIRA**  
```
Usuário PowerBI: financial-powerbi
Senha: PowerBIFinancial123!
Acesso: financial-data, processed-financial
Endpoint: http://localhost:9000
```

### 👥 **ÁREA RH**
```
Usuário PowerBI: hr-powerbi  
Senha: PowerBIHR123!
Acesso: hr-data, processed-hr
Endpoint: http://localhost:9000
```

### ⚙️ **ÁREA OPERACIONAL**
```
Usuário PowerBI: operational-powerbi
Senha: PowerBIOperational123!
Acesso: operational-data, processed-operational  
Endpoint: http://localhost:9000
```

### 🥇 **ANALYTICS (ACESSO AMPLO)**
```
Usuário PowerBI: analytics-powerbi
Senha: PowerBIAnalytics123!
Acesso: TODOS os buckets processed-*, analytics-*
Endpoint: http://localhost:9000
```

## 🔧 CONFIGURAÇÃO NO POWERBI

### **1. Connector S3/MinIO**
1. Abra PowerBI Desktop
2. Get Data → More → Amazon S3
3. Configure:
   - **Server URL**: `http://localhost:9000`
   - **Access Key ID**: `[usuário específico]`
   - **Secret Access Key**: `[senha específica]`

### **2. Configuração por Área**

#### **🎓 Para Dashboards Acadêmicos:**
```
Access Key: academic-powerbi
Secret Key: PowerBIAcademic123!
Buckets disponíveis: 
- academic-data/
- processed-academic/
```

#### **💰 Para Dashboards Financeiros:**
```
Access Key: financial-powerbi  
Secret Key: PowerBIFinancial123!
Buckets disponíveis:
- financial-data/
- processed-financial/
```

#### **🥇 Para Dashboards Executivos:**
```
Access Key: analytics-powerbi
Secret Key: PowerBIAnalytics123!  
Buckets disponíveis:
- TODOS os buckets processed-*
- analytics-reports/
- kpi-metrics/
- executive-dashboard/
```

## 🛡️ SEGURANÇA IMPLEMENTADA

### **✅ Controle Granular**
- Cada área só acessa seus próprios dados
- PowerBI não pode deletar dados (somente leitura)
- Logs de auditoria automáticos

### **✅ Segregação de Responsabilidades**  
- **Bronze (Raw)**: Apenas Airbyte escreve
- **Silver (Processed)**: Apenas dbt escreve  
- **Gold (Analytics)**: PowerBI lê, scripts analíticos escrevem

### **✅ Compliance**
- Auditoria por usuário/área
- Controle de versão de dados
- Backup granular por bucket

## 🚀 IMPLEMENTAÇÃO

### **Passo 1: Executar Scripts**
```bash
# Aplicar políticas  
cd minio-security
./apply-policies.sh

# Criar usuários e grupos
./setup-minio-security.sh
```

### **Passo 2: Testar Acesso**
```bash
# Testar usuário acadêmico
mc alias set academic http://localhost:9000 academic-powerbi PowerBIAcademic123!
mc ls academic/academic-data

# Testar usuário financeiro  
mc alias set financial http://localhost:9000 financial-powerbi PowerBIFinancial123!
mc ls financial/financial-data
```

### **Passo 3: Configurar PowerBI**
- Use as credenciais específicas por dashboard
- Configure refresh automático  
- Teste conectividade

## 🎯 BENEFÍCIOS

### **🔒 Segurança**
- Acesso controlado por área
- Zero-trust por design
- Auditoria completa

### **🎨 Governança**  
- Dados organizados por domínio
- Permissões claras e documentadas
- Compliance automático

### **📊 Performance**
- PowerBI acessa apenas dados necessários
- Queries otimizadas por área
- Cache eficiente

## 💡 PRÓXIMOS PASSOS

1. **Execute os scripts de segurança**
2. **Teste as conexões PowerBI**  
3. **Configure dashboards por área**
4. **Monitore logs de acesso**

**🎉 Agora você tem controle total sobre quem acessa cada schema no MinIO!**
