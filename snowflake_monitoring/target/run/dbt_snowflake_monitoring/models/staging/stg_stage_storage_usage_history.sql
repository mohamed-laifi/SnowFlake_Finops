
  create or replace   view DBT_MONITORING.MONITORING_SCHEMA.stg_stage_storage_usage_history
  
  
  
  
  as (
    

select
    usage_date as date,
    average_stage_bytes
from snowflake.account_usage.stage_storage_usage_history
  );

