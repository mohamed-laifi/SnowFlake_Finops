{{ config(materialized='view') }}

select
    avg(query_cost) as avg_cost,
    avg(compute_cost) as avg_compute_cost,
    avg(cloud_services_cost) as avg_cloud_cost
from {{ ref('cost_per_query') }}