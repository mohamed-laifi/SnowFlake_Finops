
  
    

create or replace transient table DBT_MONITORING.MONITORING_SCHEMA.stg_remaining_balance_daily
    
    
    
    as (-- <1000 rows, will be more expensive to materialize incrementally with multiple SQL statements


select
    date,
    organization_name,
    contract_number,
    currency,
    free_usage_balance,
    capacity_balance,
    on_demand_consumption_balance,
    rollover_balance
from snowflake.organization_usage.remaining_balance_daily
order by date
    )
;


  