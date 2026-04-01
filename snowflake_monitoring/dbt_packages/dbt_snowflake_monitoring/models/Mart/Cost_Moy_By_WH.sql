select
    qh.warehouse_name,
    avg(cpq.query_cost) as avg_cost
from {{ ref('cost_per_query') }} cpq
join {{ ref('stg_query_history') }} qh
    on cpq.query_id = qh.query_id
group by 1