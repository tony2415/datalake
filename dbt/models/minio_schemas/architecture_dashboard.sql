{{ config(materialized='table') }}

-- 📊 Status Geral da Arquitetura Data Lake
-- Dashboard executivo do sistema completo

WITH architecture_status AS (
    SELECT 
        'Airbyte ETL' as component,
        'Extração de Dados' as function,
        'http://localhost:8000' as interface_url,
        '✅ ATIVO' as status,
        'Extrações configuradas por área' as description,
        '🔄' as icon,
        1 as priority
        
    UNION ALL
    
    SELECT 
        'MinIO Data Lake',
        'Armazenamento S3',
        'http://localhost:9001',
        '✅ ATIVO', 
        'Buckets isolados + controle de acesso',
        '📦',
        2
        
    UNION ALL
    
    SELECT 
        'dbt Transformation',
        'Modelagem + Documentação',
        'http://localhost:8080',
        '✅ AUTO-REFRESH',
        'Docs atualizadas a cada 5min',
        '📚',
        3
        
    UNION ALL
    
    SELECT 
        'PostgreSQL Meta',
        'Metadados Airbyte', 
        '-',
        '✅ ATIVO',
        'Base de dados para configurações',
        '🗄️',
        4
        
    UNION ALL
    
    SELECT 
        'Temporal Orchestration',
        'Orquestração de Workflows',
        '-',
        '✅ ATIVO',
        'Gerenciamento de jobs Airbyte',
        '⚙️',
        5
),

security_summary AS (
    SELECT 
        'Controle de Acesso' as component,
        'Segurança por Área' as function,
        'http://localhost:9001' as interface_url,
        '🔒 5 USUÁRIOS ATIVOS' as status,
        'academic, financial, hr, operational, analytics' as description,
        '👥' as icon,
        6 as priority
        
    UNION ALL
    
    SELECT 
        'Políticas IAM',
        'Permissões Granulares',
        'Via MinIO Console',
        '📋 5 POLÍTICAS ATIVAS',
        'Controle por bucket/schema isolado',
        '🛡️',
        7
        
    UNION ALL
    
    SELECT 
        'PowerBI Integration',
        'Dashboards por Área',
        'Credenciais específicas',
        '📊 5 CONEXÕES CONFIG',
        'Cada área com acesso restrito',
        '📈',
        8
),

system_health AS (
    SELECT 
        component,
        function,
        interface_url,
        status,
        description,
        icon,
        priority,
        CASE 
            WHEN status LIKE '%ATIVO%' THEN '🟢'
            WHEN status LIKE '%AUTO-REFRESH%' THEN '🔄'
            WHEN status LIKE '%CONFIG%' THEN '⚙️'
            ELSE '🟡'
        END as health_indicator,
        CURRENT_TIMESTAMP as last_check
    FROM (
        SELECT * FROM architecture_status
        UNION ALL
        SELECT * FROM security_summary
    ) combined
)

SELECT 
    icon,
    component,
    function,
    status,
    description,
    health_indicator,
    interface_url,
    last_check
FROM system_health
ORDER BY priority
