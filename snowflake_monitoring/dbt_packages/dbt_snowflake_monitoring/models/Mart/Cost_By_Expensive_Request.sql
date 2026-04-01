{{ config(materialized='view') }}

select
    query_id,
    query_cost,
    compute_cost,
    cloud_services_cost
from {{ ref('cost_per_query') }}
order by query_cost desc
limit 100