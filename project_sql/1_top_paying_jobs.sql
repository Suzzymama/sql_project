 /* 
 what are the top paying data analyst jobs?
 identify the top 10 paying data analyst jobs that are available remotely
 focus on hobs with specified salaries
 which companies pay data analyst the most?
 */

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
LIMIT 10;