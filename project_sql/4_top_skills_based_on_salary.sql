/*
4. what are the top skills based on the salary of a job role?
In attempt to answer this, I did the following;
- I found the average salary for the job role of choice (data analyst role)
- Then did inner joins to get the link between the table and extract the info I need
- grouped by the skills and ordere it based on the average salary
 */
 
SELECT 
    round(avg(salary_year_avg),0) as avg_sal,
    skills

FROM job_postings_fact
INNER JOIN skills_job_dim ON skills_job_dim.job_id = job_postings_fact.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE job_title_short like 'Data_Analyst' AND salary_year_avg is NOT NULL
GROUP BY skills
ORDER BY avg_sal DESC;