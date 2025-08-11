{{ 
  config(
    materialized='table',
    description='Lista de todos os buckets disponíveis no MinIO Data Lake',
    schema='minio_catalog'
  ) 
}}

-- Modelo para catalogar buckets do MinIO Data Lake
-- Documenta os buckets e suas finalidades no data lake
WITH bucket_catalog AS (
  SELECT 
    'raw-data' as bucket_name,
    'Dados brutos ingeridos via Airbyte de diversas fontes' as description,
    'Raw/Landing Zone' as data_zone,
    CURRENT_TIMESTAMP as documented_at
    
  UNION ALL
  
  SELECT 
    'processed-data' as bucket_name,
    'Dados processados e transformados prontos para análise' as description,
    'Processed/Curated Zone' as data_zone,
    CURRENT_TIMESTAMP as documented_at
    
  UNION ALL
  
  SELECT 
    'analytics-ready' as bucket_name,
    'Dados modelados para relatórios e dashboards' as description,
    'Analytics/Consumption Zone' as data_zone,
    CURRENT_TIMESTAMP as documented_at
)

SELECT * FROM bucket_catalog
