{{ config(materialized='table') }}

-- 🔧 Configurações recomendadas para cada Connection do Airbyte
-- Cada extração deve ter estas configurações para manter organização

WITH airbyte_connections_config AS (
    SELECT 
        'academic-extraction' as connection_name,
        'academic-data' as destination_bucket,
        'raw_academic' as destination_namespace,
        'students,courses,enrollments' as tables_to_sync,
        '0 6 * * *' as cron_schedule,  -- Daily 6AM
        'Full Refresh' as sync_mode,
        'academic-data/raw/' as s3_destination_path,
        'Modelo Acadêmico - Extração completa' as connection_description
        
    UNION ALL
    
    SELECT 
        'financial-extraction',
        'financial-data',
        'raw_financial', 
        'transactions,accounts,payments',
        '0 */1 * * *',  -- Hourly
        'Incremental Append',
        'financial-data/raw/',
        'Modelo Financeiro - Sync incremental por hora'
        
    UNION ALL
    
    SELECT 
        'hr-extraction',
        'hr-data',
        'raw_hr',
        'employees,departments,positions',
        '0 7 * * *',  -- Daily 7AM  
        'Full Refresh',
        'hr-data/raw/',
        'Modelo RH - Extração diária completa'
        
    UNION ALL
    
    SELECT 
        'operational-extraction',
        'operational-data', 
        'raw_operational',
        'inventory,suppliers,orders',
        '*/15 * * * *',  -- Every 15 minutes
        'Incremental Deduped',
        'operational-data/raw/',
        'Modelo Operacional - Sync tempo real (15min)'
),

connection_details AS (
    SELECT 
        connection_name,
        destination_bucket,
        destination_namespace,
        tables_to_sync,
        cron_schedule,
        sync_mode,
        s3_destination_path,
        connection_description,
        CASE 
            WHEN connection_name LIKE '%academic%' THEN '🎓 Acadêmico'
            WHEN connection_name LIKE '%financial%' THEN '💰 Financeiro' 
            WHEN connection_name LIKE '%hr%' THEN '👥 RH'
            WHEN connection_name LIKE '%operational%' THEN '⚙️ Operacional'
            ELSE '📊 Geral'
        END as business_domain,
        CASE 
            WHEN cron_schedule LIKE '%*/15%' THEN 'Real-time (15min)'
            WHEN cron_schedule LIKE '%*/1%' THEN 'Hourly'
            WHEN cron_schedule LIKE '%6%' OR cron_schedule LIKE '%7%' THEN 'Daily'
            ELSE 'Custom'
        END as frequency_label,
        CURRENT_TIMESTAMP as config_generated_at
    FROM airbyte_connections_config
)

SELECT * FROM connection_details
ORDER BY 
    CASE 
        WHEN frequency_label = 'Real-time (15min)' THEN 1
        WHEN frequency_label = 'Hourly' THEN 2
        WHEN frequency_label = 'Daily' THEN 3 
        ELSE 4
    END,
    connection_name
