{{ 
  config(
    materialized='table',
    description='Catálogo de tipos de objetos e dados armazenados no MinIO',
    schema='minio_catalog'
  ) 
}}

-- Modelo para catalogar tipos de dados no MinIO Data Lake
WITH data_catalog AS (
  SELECT 
    'raw-data' as bucket_name,
    'customer_data/' as object_path,
    'JSON' as file_format,
    'Dados de clientes extraídos do sistema CRM' as description,
    'Daily' as refresh_frequency,
    'Airbyte' as ingestion_tool,
    CURRENT_TIMESTAMP as documented_at
    
  UNION ALL
  
  SELECT 
    'raw-data' as bucket_name,
    'sales_data/' as object_path,
    'Parquet' as file_format,
    'Dados de vendas do sistema ERP' as description,
    'Hourly' as refresh_frequency,
    'Airbyte' as ingestion_tool,
    CURRENT_TIMESTAMP as documented_at
    
  UNION ALL
  
  SELECT 
    'processed-data' as bucket_name,
    'customer_360/' as object_path,
    'Parquet' as file_format,
    'Visão consolidada 360° dos clientes' as description,
    'Daily' as refresh_frequency,
    'dbt' as ingestion_tool,
    CURRENT_TIMESTAMP as documented_at
    
  UNION ALL
  
  SELECT 
    'processed-data' as bucket_name,
    'sales_metrics/' as object_path,
    'Parquet' as file_format,
    'Métricas e KPIs de vendas agregados' as description,
    'Daily' as refresh_frequency,
    'dbt' as ingestion_tool,
    CURRENT_TIMESTAMP as documented_at
    
  UNION ALL
  
  SELECT 
    'analytics-ready' as bucket_name,
    'dashboards/' as object_path,
    'Delta Lake' as file_format,
    'Dados otimizados para dashboards executivos' as description,
    'Real-time' as refresh_frequency,
    'Streaming Pipeline' as ingestion_tool,
    CURRENT_TIMESTAMP as documented_at
)

SELECT * FROM data_catalog
