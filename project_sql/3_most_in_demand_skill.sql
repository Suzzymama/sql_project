/* 
3.  What are the most in-demand skill for my (data analyst) role?
I solved this query with two methods
*/

--method 1. No Sub query
SELECT 
    skills,
    count (job_postings_fact.job_id) as count_skill
FROM job_postings_fact

INNER JOIN skills_job_dim ON skills_job_dim.job_id = job_postings_fact.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id

WHERE job_location = 'Anywhere' AND
    job_title_short = 'Data Analyst'
GROUP BY skills
ORDER BY count_skill  DESC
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
   )
GROUP BY skills
ORDER BY skill_count DESC
limit 10;