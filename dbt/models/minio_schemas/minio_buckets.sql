{{ 
  config(
    materialized='table',
    description='Lista de todos os buckets disponíveis no MinIO',
    schema='documentation'
  ) 
}}

-- Modelo base para listar os buckets do MinIO
-- Este modelo será preenchido dinamicamente com os dados do MinIO

WITH bucket_list AS (
  SELECT 
    'bucket_name' as bucket_name,
    CURRENT_TIMESTAMP as last_modified
  WHERE 1=0  -- Retorna schema vazio para compilação
)

SELECT * FROM bucket_list
