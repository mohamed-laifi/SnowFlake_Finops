{{ config(materialized='view') }}

select
    query_id,
    datediff('second', execution_start_time, end_time) as duration_sec,
    query_cost
from {{ ref('cost_per_query') }}