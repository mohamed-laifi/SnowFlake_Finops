{{ config(materialized='view') }}

select
    date(start_time) as day,
    count(*) as nb_queries
from {{ ref('cost_per_query') }}
group by 1