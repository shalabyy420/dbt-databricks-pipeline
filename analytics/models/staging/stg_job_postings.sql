{%
    set extensions_list =
            [
            "No degree mentioned",
            "Dental insurance",
            "Paid time off",
            "Health insurance"
            ]
 %}

with source as (
select * from {{ source('jobs', 'raw_job_postings') }}
where error is not true
)
,
parsed as (
    select * ,
    from_json(job_extensions_raw, 'ARRAY<STRING>') as job_extensions
from source
)
,
cleaned as (
select    
    job_id,
    job_title,
    TRIM(company_name) as company_name,
    job_location,
    REGEXP_REPLACE(job_via,'^via ','') AS source_platform,
    job_posted_at,
    job_salary,
    job_schedule_type,
    job_work_from_home,
    search_time as searched_at,
    search_date,
    search_term,
    search_location,
    {% for extension in extensions_list -%}

    array_contains(
    job_extensions,
    '{{ extension }}'
    ) as has_{{ extension | replace(' ', '_') | lower }}
    {{- "," if not loop.last}}
    {% endfor %}
from parsed
)

select * from cleaned