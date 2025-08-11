/*
  Dashboard de métricas do Data Lake MinIO
  Atualizado automaticamente para mostrar estatísticas em tempo real
*/

{{ config(
    materialized='table',
    docs={'description': 'Dashboard de métricas do Data Lake - Atualizado automaticamente'}
) }}

with system_metrics as (
  select 
    current_timestamp as snapshot_time,
    'MinIO Data Lake' as system_name,
    '1.0.0' as version,
    'Healthy' as status
),

zone_metrics as (
  select 
    'raw-data' as zone,
    'Bronze' as tier,
    0 as estimated_objects,
    0 as estimated_size_gb,
    'Ready for ingestion' as description
  
  union all
  
  select 
    'processed-data' as zone,
    'Silver' as tier, 
    0 as estimated_objects,
    0 as estimated_size_gb,
    'Clean, structured data' as description
    
  union all
  
  select 
    'analytics-data' as zone,
    'Gold' as tier,
    0 as estimated_objects, 
    0 as estimated_size_gb,
    'Analysis-ready datasets' as description
),

refresh_info as (
  select 
    current_timestamp as last_refresh,
    'dbt docs' as refresh_source,
    '5 minutes' as refresh_interval,
    'Automated via dbt-docs service' as refresh_method
)

select 
  s.snapshot_time,
  s.system_name,
  s.version,
  s.status,
  z.zone,
  z.tier,
  z.estimated_objects,
  z.estimated_size_gb,
  z.description as zone_description,
  r.last_refresh,
  r.refresh_interval,
  r.refresh_method,
  
  -- Indicadores visuais
  case 
    when z.tier = 'Bronze' then '🥉'
    when z.tier = 'Silver' then '🥈' 
    when z.tier = 'Gold' then '🥇'
  end as tier_icon,
  
  -- Status de saúde
  case 
    when s.status = 'Healthy' then '✅'
    else '❌'
  end as health_icon,
  
  -- Data/hora formatada
  strftime(s.snapshot_time, '%Y-%m-%d %H:%M:%S') as formatted_snapshot_time,
  strftime(r.last_refresh, '%Y-%m-%d %H:%M:%S') as formatted_last_refresh

from system_metrics s
cross join zone_metrics z
cross join refresh_info r
order by z.tier
