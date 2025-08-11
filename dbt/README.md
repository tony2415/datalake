# 📊 Data Lake Documentation - MinIO Catalog

Este projeto dbt documenta o **Data Lake MinIO**, funcionando como um "Swagger" para os datasets disponíveis.

## 🎯 Objetivo

Fornecer documentação completa e navegável de todos os dados armazenados no MinIO, incluindo:

- **Catálogo de Buckets**: Estrutura organizacional do data lake
- **Catálogo de Dados**: Detalhes sobre cada dataset disponível
- **Metadados**: Formatos, frequência de atualização, fontes, etc.
- **Lineage**: Rastreamento de origem e transformações dos dados

## 🏗️ Arquitetura do Data Lake

### Zonas de Dados

1. **Raw/Landing Zone** (`raw-data`)
   - Dados brutos ingeridos via Airbyte
   - Formato original dos sistemas fonte
   - Sem transformações

2. **Processed/Curated Zone** (`processed-data`)
   - Dados limpos e estruturados
   - Transformações aplicadas via dbt
   - Otimizados para consultas

3. **Analytics/Consumption Zone** (`analytics-ready`)
   - Dados modelados para análise
   - Agregações e métricas calculadas
   - Prontos para dashboards e relatórios

## 📁 Estrutura dos Modelos

```
models/
└── minio_schemas/
    ├── minio_buckets.sql          # Catálogo de buckets
    ├── minio_data_catalog.sql     # Catálogo detalhado de dados
    └── schema.yml                 # Documentação e testes
```

## 🚀 Como Usar

1. **Visualizar Documentação**: Acesse http://localhost:8080
2. **Navegar Catálogo**: Explore os modelos para encontrar datasets
3. **Verificar Metadados**: Veja formatos, frequências e descrições
4. **Rastrear Lineage**: Entenda a origem e transformações dos dados

## 🔍 Principais Modelos

### `minio_buckets`
Catálogo dos buckets disponíveis no MinIO, organizados por zona de dados.

### `minio_data_catalog`
Documentação detalhada de cada dataset, incluindo:
- Localização no MinIO
- Formato dos arquivos
- Frequência de atualização
- Ferramenta de ingestão/processamento
- Descrição do conteúdo

## 🔗 Integrações

- **MinIO**: Armazenamento S3 dos dados
- **Airbyte**: Ingestão de dados das fontes
- **dbt**: Transformação e documentação
- **DuckDB**: Engine de processamento local

---

**📧 Para dúvidas ou sugestões, consulte a equipe de dados.**
