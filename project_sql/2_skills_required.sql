/*
what are the skills required for the top paying jobs?

*/

WITH top_jobs AS 
(
SELECT
    job_id,
    job_title_short,
    salary_year_avg,
    name as company_name,
    job_posted_date,
    job_country
FROM job_postings_fact as jpf

LEFT JOIN company_dim ON company_dim.company_id = jpf.company_id

WHERE job_title_short like 'Data_Analyst'
      AND salary_year_avg is NOT NULL AND
      job_location = 'Anywhere'

ORDER BY salary_year_avg DESC
LIMIT 10
)

SELECT
    top_jobs.*,
    skills
FROM
    top_jobs
inner JOIN skills_job_dim as sjd on sjd.job_id = top_jobs.job_id 
inner JOIN skills_dim on skills_dim.skill_id = sjd.skill_id

ORDER BY salary_year_avg DESC
--LIMIT 10
