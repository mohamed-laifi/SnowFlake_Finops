{{ config(materialized='view') }}

select
    date(cpq.start_time) as day,
    qh.warehouse_name,
    sum(cpq.query_cost) as total_cost,
    sum(cpq.compute_cost) as compute_cost,
    sum(cpq.cloud_services_cost) as cloud_cost,
    sum(cpq.query_acceleration_cost) as query_acceleration_cost
from {{ ref('cost_per_query') }} cpq
join {{ ref('stg_query_history') }} qh
    on cpq.query_id = qh.query_id
group by 1,2