with filtered_jobs as (

    select job_id
    from {{ ref('fct_job_postings') }}
    {% if var("job_title",none) %}
    where search_term = '{{ var("job_title") }}'
    {% endif %}
),

total_jobs as (

    select count(distinct job_id) as total
    from filtered_jobs

)

select
    display_name,
    category,
    count(distinct job_id) as postings,
    round(
        count(distinct job_id) * 100.0 /
        nullif((select total from total_jobs), 0),
        1
    ) as demand_percentage

from {{ ref('bridge_job_skills') }}
inner join {{ ref('dim_skill') }} using (skill_id)
inner join filtered_jobs using (job_id)

group by display_name, category
order by postings desc