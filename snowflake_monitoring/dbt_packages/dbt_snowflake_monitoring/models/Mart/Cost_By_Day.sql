{{ config(materialized='view') }}

select
    date(start_time) as day,
    sum(query_cost) as total_cost
from {{ ref('cost_per_query') }}
group by 1