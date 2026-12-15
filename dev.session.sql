select column_name , comment
from dev.information_schema.columns
where table_name = 'stg_job_postings'
union 
select column_name , comment
from dev.information_schema.columns
where table_name = 'stg_job_skills'
