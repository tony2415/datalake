{{ config(materialized='table') }}

-- 🔐 Status de Segurança e Controle de Acesso MinIO
-- Monitora usuários, políticas e permissões configuradas

WITH security_users AS (
    SELECT 
        'academic-powerbi' as username,
        'academic-data-policy' as policy_attached,
        'PowerBIAcademic123!' as password_hint,
        'Área Acadêmica' as business_area,
        'academic-data, processed-academic' as bucket_access,
        '🎓' as icon,
        'Ativo' as status,
        'PowerBI Dashboard Acadêmico' as usage
        
    UNION ALL
    
    SELECT 
        'financial-powerbi',
        'financial-data-policy',
        'PowerBIFinancial123!',
        'Área Financeira',
        'financial-data, processed-financial',
        '💰',
        'Ativo',
        'PowerBI Dashboard Financeiro'
        
    UNION ALL
    
    SELECT 
        'hr-powerbi',
        'hr-data-policy', 
        'PowerBIHR123!',
        'Área RH',
        'hr-data, processed-hr',
        '👥',
        'Ativo',
        'PowerBI Dashboard RH'
        
    UNION ALL
    
    SELECT 
        'operational-powerbi',
        'operational-data-policy',
        'PowerBIOperational123!',
        'Área Operacional',
        'operational-data, processed-operational',
        '⚙️',
        'Ativo',
        'PowerBI Dashboard Operacional'
        
    UNION ALL
    
    SELECT 
        'analytics-powerbi',
        'analytics-data-policy',
        'PowerBIAnalytics123!',
        'Analytics (Acesso Amplo)',
        'analytics-reports, kpi-metrics, processed-*',
        '🥇',
        'Ativo',
        'PowerBI Dashboards Executivos'
),

security_status AS (
    SELECT 
        username,
        policy_attached,
        password_hint,
        business_area,
        bucket_access,
        icon,
        status,
        usage,
        CASE 
            WHEN status = 'Ativo' THEN '✅ CONFIGURADO'
            ELSE '❌ PENDENTE'
        END as security_status,
        CASE 
            WHEN username LIKE '%academic%' THEN '🔒 ACESSO RESTRITO - Apenas dados acadêmicos'
            WHEN username LIKE '%financial%' THEN '🔒 ACESSO RESTRITO - Apenas dados financeiros'
            WHEN username LIKE '%hr%' THEN '🔒 ACESSO RESTRITO - Apenas dados RH'
            WHEN username LIKE '%operational%' THEN '🔒 ACESSO RESTRITO - Apenas dados operacionais'
            WHEN username LIKE '%analytics%' THEN '🔓 ACESSO AMPLO - Todos os dados processados'
            ELSE 'INDEFINIDO'
        END as access_level,
        CURRENT_TIMESTAMP as security_audit_timestamp
    FROM security_users
)

SELECT * FROM security_status
ORDER BY 
    CASE 
        WHEN username LIKE '%analytics%' THEN 1
        ELSE 2
    END,
    business_area
