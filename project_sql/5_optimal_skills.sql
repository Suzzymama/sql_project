/*
5. what are the optimal skills to learn? (i.e, the skills that are in demand and highly paying)
I'll be analysing for remote Data Analyst jobs
I used two methods. A simple query and then a CTE
*/ 

-- first query
SELECT 
    skills,
    round (avg (salary_year_avg),0) as avg_sal,
    count (skills_job_dim.job_id) skill_count
FROM skills_job_dim

INNER JOIN job_postings_fact ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id 

WHERE job_title_short = 'Data Analyst' AND 
salary_year_avg IS NOT NULL AND
job_location = 'Anywhere'
GROUP BY skills, skills_job_dim.skill_id
HAVING count (skills_job_dim.job_id) > 10 -- to remove skill counts that are low even if they have high salaries
ORDER BY skill_count DESC,  avg_sal DESC
LIMIT 20;

--using CTES

WITH filtered_jobs AS (
    SELECT 
        job_id,
        salary_year_avg
    FROM job_postings_fact
    WHERE job_title_short = 'Data Analyst'
      AND salary_year_avg IS NOT NULL
      AND job_location = 'Anywhere'
), -- CTE to filter for remote data analyst jobs that have salaries


skill_demand AS (
    SELECT
        sjd.skill_id,
        COUNT(DISTINCT sjd.job_id) AS demand_count,
        AVG(fj.salary_year_avg) AS avg_salary
    FROM skills_job_dim AS sjd
    INNER JOIN filtered_jobs AS fj
        ON sjd.job_id = fj.job_id
    GROUP BY sjd.skill_id
) -- CTE to get the skills demand

SELECT
    sd.skills,
    ROUND(sdmd.avg_salary, 0) AS avg_salary,
    sdmd.demand_count
FROM skill_demand AS sdmd
INNER JOIN skills_dim AS sd
    ON sdmd.skill_id = sd.skill_id
WHERE sdmd.demand_count >= 10 -- to remove skill counts that are low even if they have high salaries
ORDER BY sdmd.demand_count DESC, avg_salary DESC;

