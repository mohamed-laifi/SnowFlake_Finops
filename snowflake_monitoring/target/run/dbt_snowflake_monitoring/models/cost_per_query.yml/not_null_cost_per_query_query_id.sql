
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select query_id
from DBT_MONITORING.MONITORING_SCHEMA.cost_per_query
where query_id is null



  
  
      
    ) dbt_internal_test