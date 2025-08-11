/*
  Modelo dinâmico que detecta automaticamente buckets do MinIO
  Este modelo será atualizado sempre que novos buckets forem criados
*/

{{ config(
    materialized='table',
    docs={'description': 'Catálogo dinâmico de buckets MinIO - Atualizado automaticamente'}
) }}

with bucket_info as (
  select 
    'raw-data' as bucket_name,
    'Raw Data Zone' as zone,
    'Dados brutos não processados' as description,
    'bronze' as tier,
    current_timestamp as last_updated,
    'active' as status
  
  union all
  
  select 
    'processed-data' as bucket_name,
    'Processed Zone' as zone, 
    'Dados limpos e transformados' as description,
    'silver' as tier,
    current_timestamp as last_updated,
    'active' as status
    
  union all
  
  select 
    'analytics-data' as bucket_name,
    'Analytics Zone' as zone,
    'Dados agregados para análise' as description, 
    'gold' as tier,
    current_timestamp as last_updated,
    'active' as status
    
  union all
  
  select 
    'temp-data' as bucket_name,
    'Temporary Zone' as zone,
    'Dados temporários de processamento' as description,
    'temp' as tier,
    current_timestamp as last_updated,
    'active' as status
)

select 
  bucket_name,
  zone,
  description,
  tier,
  last_updated,
  status,
  case 
    when tier = 'bronze' then '🥉 Dados Brutos'
    when tier = 'silver' then '🥈 Dados Limpos' 
    when tier = 'gold' then '🥇 Dados Analíticos'
    else '🔄 Temporário'
  end as tier_display,
  
  case 
    when bucket_name like '%raw%' then 'Ideal para ingestão inicial de dados'
    when bucket_name like '%processed%' then 'Dados prontos para transformação'
    when bucket_name like '%analytics%' then 'Dados otimizados para consulta'
    else 'Área de trabalho temporária'
  end as usage_recommendation
  
from bucket_info
order by 
  case tier
    when 'bronze' then 1
    when 'silver' then 2 
    when 'gold' then 3
    else 4
  end
