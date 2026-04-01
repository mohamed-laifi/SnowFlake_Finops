{{ config(materialized='view') }}

select
    qh.warehouse_name,
    qh.database_name,
    sum(cpq.query_cost) as total_cost
from {{ ref('cost_per_query') }} cpq
join {{ ref('stg_query_history') }} qh
    on cpq.query_id = qh.query_id
group by 1,2