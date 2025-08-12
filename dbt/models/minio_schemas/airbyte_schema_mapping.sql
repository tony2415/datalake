{{ config(materialized='table') }}

-- 🏗️ Mapeamento de Esquemas: Airbyte → MinIO → dbt
-- Cada extração do Airbyte tem seu próprio schema/bucket no MinIO

WITH airbyte_extractions AS (
    SELECT 
        'academic-data' as extraction_name,
        'academic-data' as minio_bucket,
        'raw_academic' as airbyte_schema,
        'Modelo Acadêmico' as business_area,
        'Dados de estudantes, cursos, matrículas' as description,
        'Daily' as sync_frequency,
        '🎓' as icon,
        'bronze' as tier
        
    UNION ALL
    
    SELECT 
        'financial-data',
        'financial-data',
        'raw_financial',
        'Modelo Financeiro',
        'Transações, contas, pagamentos',
        'Hourly',
        '💰',
        'bronze'
        
    UNION ALL
    
    SELECT 
        'hr-data',
        'hr-data', 
        'raw_hr',
        'Modelo RH',
        'Funcionários, departamentos, cargos',
        'Daily',
        '👥',
        'bronze'
        
    UNION ALL
    
    SELECT 
        'operational-data',
        'operational-data',
        'raw_operational',
        'Modelo Operacional', 
        'Estoque, fornecedores, pedidos',
        'Real-time',
        '⚙️',
        'bronze'
        
    UNION ALL
    
    SELECT 
        'processed-academic',
        'processed-academic',
        'silver_academic',
        'Dados Acadêmicos Processados',
        'Dados acadêmicos limpos e transformados',
        'Daily',
        '🥈',
        'silver'
        
    UNION ALL
    
    SELECT 
        'analytics-reports',
        'analytics-reports',
        'gold_analytics',
        'Relatórios Analíticos',
        'Dashboards e métricas de negócio',
        'Daily',
        '🥇',
        'gold'
),

schema_organization AS (
    SELECT 
        extraction_name,
        minio_bucket,
        airbyte_schema,
        business_area,
        description,
        sync_frequency,
        icon,
        tier,
        CASE 
            WHEN tier = 'bronze' THEN '🔴 RAW - Dados brutos do Airbyte'
            WHEN tier = 'silver' THEN '🟡 PROCESSED - Dados limpos e estruturados'  
            WHEN tier = 'gold' THEN '🟢 ANALYTICS - Dados para análise e BI'
            ELSE 'Unknown'
        END as tier_description,
        CURRENT_TIMESTAMP as documented_at
    FROM airbyte_extractions
)

SELECT * FROM schema_organization
ORDER BY 
    CASE tier 
        WHEN 'bronze' THEN 1
        WHEN 'silver' THEN 2 
        WHEN 'gold' THEN 3
    END,
    extraction_name
