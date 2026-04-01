{{ config(materialized='view') }}

select 'compute' as cost_type, sum(compute_cost) as total_cost
from {{ ref('cost_per_query') }}

union all

select 'cloud_services', sum(cloud_services_cost)
from {{ ref('cost_per_query') }}

union all

select 'query_acceleration', sum(query_acceleration_cost)
from {{ ref('cost_per_query') }}