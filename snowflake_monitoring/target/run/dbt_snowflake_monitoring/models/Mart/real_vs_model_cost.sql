
  
    

create or replace transient table DBT_MONITORING.MONITORING_SCHEMA.real_vs_model_cost
    
    
    
    as (

-- ******************************************************
-- 1️⃣ Coût réel Snowflake (credits)
-- ******************************************************
with real as (
    select
        usage_date,
        sum(credits_used_compute + credits_used_cloud_services) as real_credits
    from snowflake.account_usage.metering_daily_history
    group by 1
),

-- ******************************************************
-- 2️⃣ Coût calculé par ton modèle DBT
-- ******************************************************
model as (
    select
        date(start_time) as usage_date,
        sum(query_cost) as model_cost,
        sum(query_credits) as model_credits
    from DBT_MONITORING.MONITORING_SCHEMA.cost_per_query
    group by 1
),

-- ******************************************************
-- 3️⃣ Jointure des deux sources
-- ******************************************************
comparison as (
    select
        r.usage_date,

        -- Réel
        r.real_credits,

        -- Modèle
        m.model_credits,
        m.model_cost,

        -- Écart crédits
        (m.model_credits - r.real_credits) as diff_credits,

        -- Écart %
        case 
            when r.real_credits = 0 then null
            else (m.model_credits - r.real_credits) / r.real_credits
        end as diff_pct

    from real r
    left join model m
        on r.usage_date = m.usage_date
)

-- ******************************************************
-- 4️⃣ Résultat final
-- ******************************************************
select
    *,
    
    -- Flag qualité
    case
        when abs(diff_pct) < 0.05 then 'OK'
        when abs(diff_pct) < 0.15 then 'WARNING'
        else 'ERROR'
    end as quality_flag

from comparison
order by usage_date
    )
;


  