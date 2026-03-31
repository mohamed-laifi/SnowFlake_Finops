
  create or replace   view DBT_MONITORING.MONITORING_SCHEMA.remaining_balance_daily_without_contract_view
  
  
  
  
  as (
    select
    date,
    organization_name,
    currency,
    free_usage_balance,
    capacity_balance,
    on_demand_consumption_balance,
    rollover_balance
from DBT_MONITORING.MONITORING_SCHEMA.stg_remaining_balance_daily

qualify row_number() over (partition by date
order by contract_number desc nulls last) = 1
  );

