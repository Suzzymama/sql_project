/* 
What are the most in-demand skill for my (remote data analyst) role?
I solved this query with two methods
*/

--method 1. No Sub query
SELECT 
    skills,-- from skills_dim table
    count (skills_job_dim.job_id) as skill_count
FROM skills_job_dim

INNER JOIN job_postings_fact ON skills_job_dim.job_id = job_postings_fact.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id

WHERE job_location = 'Anywhere' AND
    job_title_short = 'Data Analyst'

GROUP BY skills
ORDER BY skill_count  DESC

LIMIT 10;

-- method 2. subquery in the 'where' statement
SELECT   
    skills,
    count (skills_job_dim.skill_id) as skill_count
FROM skills_job_dim
INNER JOIN skills_dim on skills_dim.skill_id = skills_job_dim.skill_id
WHERE job_id IN 
(
    SELECT
        job_id
    FROM 
        job_postings_fact
    WHERE job_title_short =  'Data Analyst' AND job_location = 'Anywhere'
   ) -- jobs associated with a skill
GROUP BY skills
ORDER BY skill_count DESC
limit 10;