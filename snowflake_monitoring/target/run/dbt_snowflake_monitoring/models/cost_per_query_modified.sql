
  
    

create or replace transient table DBT_MONITORING.MONITORING_SCHEMA.cost_per_query_modified
    
    
    
    as (

with filtered_queries as (
    select
        query_id,
        start_time,
        end_time,
        warehouse_id,
        credits_used_cloud_services,
        true as ran_on_warehouse
    from DBT_MONITORING.MONITORING_SCHEMA.stg_query_history  -- ta table factice query_history
),

credits_billed_hourly as (
    select
        start_time as hour,
        warehouse_name as warehouse_id,
        sum(credits_used_cloud_services) as credits_used_cloud_services,
        sum(credits_used_compute) as credits_used_compute,
        0 as credits_used_query_acceleration
    from DBT_MONITORING.MONITORING_SCHEMA.stg_warehouse_metering_history  -- ta table factice warehouse_usage
    group by 1,2
),

-- coût fictif pour test
cost_per_query as (
    select
        f.query_id,
        f.start_time,
        f.end_time,
        f.warehouse_id,
        c.credits_used_compute * 0.01 as compute_cost,
        c.credits_used_cloud_services * 0.01 as cloud_services_cost
    from filtered_queries f
    join credits_billed_hourly c
        on f.warehouse_id = c.warehouse_id
)

select
    query_id,
    start_time,
    end_time,
    warehouse_id,
    compute_cost,
    cloud_services_cost,
    compute_cost + cloud_services_cost as query_cost
from cost_per_query
order by start_time asc
    )
;


  