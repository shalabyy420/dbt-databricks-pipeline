{{ config(severity='warn') }}
select 
    job_id,
    search_term,
    job_title,
    salary_max,
    salary_min,
    salary_currency,
    salary_period

From {{ ref('stg_job_postings') }}
where coalesce(salary_max,salary_min) >= 1000000
    and salary_currency = 'USD'