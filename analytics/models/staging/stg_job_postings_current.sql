{{ config(materialized='ephemeral') }}
select
    *
From 
{{ ref('stg_job_postings') }}
where search_date <= cast('{{var('as_of',run_started_at)}}' as date)
QUALIFY ROW_NUMBER() OVER (PARTITION BY job_id ORDER BY searched_at DESC) = 1
