select
    search_term,
    count(*) as postings
from `dev`.`staging`.`stg_job_postings`
where search_term = 'Data Engineer'
group by search_term
union all
select
    search_term,
    count(*) as postings
from `dev`.`staging`.`stg_job_postings`
where search_term = 'Data Analyst'
group by search_term
union all
select
    search_term,
    count(*) as postings
from `dev`.`staging`.`stg_job_postings`
where search_term = 'Data Scientist'
group by search_term


