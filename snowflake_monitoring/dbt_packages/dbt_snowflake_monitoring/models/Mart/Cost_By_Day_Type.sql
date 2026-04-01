{{ config(materialized='view') }}

select
    date(start_time) as day,
    'compute' as cost_type,
    sum(compute_cost) as total_cost
from {{ ref('cost_per_query') }}
group by 1

union all

select
    date(start_time),
    'cloud_services',
    sum(cloud_services_cost)
from {{ ref('cost_per_query') }}
group by 1

union all

select
    date(start_time),
    'query_acceleration',
    sum(query_acceleration_cost)
from {{ ref('cost_per_query') }}
group by 1