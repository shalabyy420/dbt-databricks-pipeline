with source as (
select * from {{ source('jobs', 'raw_job_skills') }}
)
,
cleaned as (
select
    job_id,
    Trim(skill_keyword) as skill_keyword,
    skill_id
from 
source
)

select * from cleaned