# INTRODUCTION
The queries in this repo focuses on data analyst roles, especially remote job roles. 
This project explores the top paying data analysis jobs, in-demand skills reqired for this role, and skills with high salary in this data.

Check them out here: [project_sql folder](/project_sql/)

# BACKGROUND
The dataset used for this project was gotten from Luke Barrousse's SQL beginners course on YouTube.
After following his tutorials, I made an attempt to write these queries in response to the project questions. In some of them I used multiple methods for the same question.

### The questions I answered using my SQL Queries are:
1. What are the top paying jobs for your role?
2. What are the skills required for your role?
3. What are the most in-demand skills for Data Analyst jobs?
4. Which skills are associated with higher salaries?
5. What are the most optimal skills to learn?

# TOOLS USED
The tools I used in this project are:
- **SQL**: This is the main tool I used to query the database I used in this project.

- **PostgreSQL**: This is the database management system I used for handling the data.

- **Visual Studio Code**: I used this code editor to execute my queries.

- **Git and Github**: For sharing my SQL queries and analysis

- **Microsoft Excel**: Used to visualize SQL query results through bar charts and scatter plots.

# Skills Demonstrated
- SQL
- PostgreSQL
- Data Cleaning
- Data Aggregation
- Joins
- Common Table Expressions (CTEs)
- Subqueries
- Data Visualization (Excel)
- Git & GitHub

# THE ANALYSIS
Each query written aims to identify specific aspects of the data analysis job market.
Here is how I approached each question

### 1. Top Paying Data Analyst Jobs
This query identifies the top paying remote data analyst jobs, and the companies that have these postings.
 
```sql  
SELECT 
    job_id,
    job_title,
    salary_year_avg,
    name as company_name,
    job_country
FROM job_postings_fact as jpf

INNER JOIN company_dim ON company_dim.company_id = jpf.company_id

WHERE job_title_short like 'Data_Analyst'
      AND salary_year_avg is NOT NULL AND
      job_location = 'Anywhere'

ORDER BY salary_year_avg DESC
LIMIT 10;
```
Here is the breakdown of the top data analyst jobs in the 2023 job postings:
- **Wide Salary Range**: The salaries of the top paying data analyst jobs ranges from around $184,000 to $650,000 annually, indicating a significant salary potential in the field.
- **Diverse Employers**: Companies like AT&T, SmartAsset and Meta are among those offering high salaries for data analyst roles.
- **Job Title Variety**: There is a high variety of the job title roles, ranging from Data Analyst, to Director of Analytics, showing the different roles and specialisations within the data analyst field.

![Top Paying Jobs](project_sql/assets/1_top_paying_jobs.png)

***The results for this query was exported as a csv file and visualised using Bar Chart on Microsoft Excel***

### 2. Skills Required for Data Analyst Roles
This query identifies the skills required for top paying remote data analyst roles.
```sql
WITH top_jobs AS (
SELECT
    job_id,
    job_title,
    salary_year_avg,
    name as company_name
    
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
LIMIT 10;
```
Here is the summary of the query;
- **SQL** is the leading skill required for data analyst roles, with a count of 8
- **Python** follows closely with a count of 7
- **Tableau** is also sought after with a count of 6. Other skills such as **R**, **Excel**, **Snowflake** and **Pandas** show varying degrees of demand.

![Skills Required](project_sql/assets/2_skills_required.png)
***Visualised using Excel Bar Chart***

### 3. Most in-demand Skills
This query finds most in-demand skills for remote data analyst roles.
I solved this query using two methods.

```sql
-- method 1 - No Sub query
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

LIMIT 5;

-- method 2 - subquery in the 'where' statement
SELECT   
    skills,
    count (skills_job_dim.skill_id) as skill_count
FROM skills_job_dim
INNER JOIN skills_dim on skills_dim.skill_id = skills_job_dim.skill_id
WHERE job_id IN (
    SELECT
        job_id
    FROM 
        job_postings_fact
    WHERE job_title_short =  'Data Analyst' AND job_location = 'Anywhere'
   ) -- jobs associated with a skill
GROUP BY skills
ORDER BY skill_count DESC
LIMIT 5;
```
Here is the result of the query:

- The top 5 skills for Data analyst roles are **SQL, Excel, Python, Tableau and Power BI**.
- **SQL** and **Excel** remain the top data analyst tools 

| Rank | Skill      | Skill Count |
| ---: | ---------- | ----------: |
|    1 | SQL        |       7,291 |
|    2 | Excel      |       4,611 |
|    3 | Python     |       4,330 |
|    4 | Tableau    |       3,745 |
|    5 | Power BI   |       2,609 |

***Table of the demand for the top 5 skills***

#### 4. Top Skills Based on Salary
This query explpores the top paid skills for data analyst roles.
```sql
SELECT 
    round(avg(salary_year_avg),0) as avg_sal, --rounds up the avg salaries to 0 decimal places
    skills

FROM job_postings_fact
INNER JOIN skills_job_dim ON skills_job_dim.job_id = job_postings_fact.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id

WHERE job_title_short like 'Data_Analyst' AND salary_year_avg is NOT NULL
GROUP BY skills
ORDER BY avg_sal DESC;
```
Here is the result of the query;

- These are the data analyst skills that have the highest salaries. 
- **SVN** is associated with the highest pay,
- The salaries range from $138,500 to $400,000 annually.

| Rank | Skill     | Average Yearly Salary (USD) |
| ---: | --------- | -------------------: |
|    1 | SVN       |             $400,000 |
|    2 | Solidity  |             $179,000 |
|    3 | Couchbase |             $160,515 |
|    4 | DataRobot |             $155,486 |
|    5 | Golang    |             $155,000 |
|    6 | MXNet     |             $149,000 |
|    7 | dplyr     |             $147,633 |
|    8 | VMware    |             $147,500 |
|    9 | Terraform |             $146,734 |
|   10 | Twilio    |             $138,500 |

***Table Showing the Top Paid Data Analyst Skills***
### 5. Optimal Skills
This query shows the skills that are in demand for data analyst jobs and are highly paying. 
I approached this using two methods - a simple query, and then a CTE.

```sql
-- first query
SELECT 
    skills, --from skills_dim table
    round (avg (salary_year_avg),0) as avg_sal, --from job_postings_fact
    count (skills_job_dim.job_id) skill_count
FROM skills_job_dim

INNER JOIN job_postings_fact ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id 

WHERE job_title_short = 'Data Analyst' AND 
salary_year_avg IS NOT NULL

GROUP BY skills
HAVING count (skills_job_dim.job_id) > 10 -- to remove skill counts that are low even if they have high salaries
ORDER BY skill_count DESC,  avg_sal DESC;

--using CTES

WITH filtered_jobs AS 
(
    SELECT 
        job_id,
        salary_year_avg
    FROM job_postings_fact
    WHERE job_title_short = 'Data Analyst'
      AND salary_year_avg IS NOT NULL
    
), -- CTE to filter for data analyst roles that have salaries


skill_demand AS 
(
    SELECT
        sjd.skill_id,
        COUNT(DISTINCT sjd.job_id) AS demand_count,
        AVG(fj.salary_year_avg) AS avg_salary -- from filtered_jobs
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
ORDER BY sdmd.demand_count DESC, avg_salary DESC
LIMIT 5;
```
Here are the insights from this query:
- **SQL** and Excel have the highest demand, but lesser salary associated with these skills when compared to **Python, R and Tableau**.

![Optimal Skills for Data Analyst jobs](project_sql/assets/5_optimal_skills.png)
***Scatter Plot Showing The Optimal Skills***

| Rank | Skill   | Average Salary (USD) | Demand Count |
| ---: | ------- | -------------------: | -----------: |
|    1 | SQL     |              $96,435 |        3,083 |
|    2 | Excel   |              $86,419 |        2,143 |
|    3 | Python  |             $101,512 |        1,840 |
|    4 | Tableau |              $97,978 |        1,659 |
|    5 | R       |              $98,708 |        1,073 |

***Table Showing the Optimal Data Analyst Skills***

# WHAT I LEARNED
Throughout this project, I strengthened both my SQL and data analysis skills by working with a real-world job postings dataset. Some of the key concepts I learned and applied include:

Writing complex SQL queries using JOINs, GROUP BY, ORDER BY, HAVING, and aggregate functions to answer business questions.
Using Common Table Expressions (CTEs) and subqueries to break complex problems into smaller, more readable queries.
Filtering and transforming data to focus on specific job roles, remote opportunities, and salary information.
Comparing different SQL approaches by solving the same problem using multiple methods, helping me better understand query optimization and readability.
Exporting SQL query results to Excel and creating visualizations such as bar charts and scatter plots to communicate insights effectively.
Presenting findings in a GitHub README, combining SQL code, visualizations, and written analysis to create a complete data analytics portfolio project.
# CONCLUSION

This project provided valuable insights into the data analyst job market and the skills that employers value most.

The analysis showed that SQL, Excel, Python, Tableau, and Power BI are among the most in-demand skills for data analysts, with SQL consistently appearing as the most requested skill. While some niche technologies such as SVN, Solidity, and Couchbase command the highest average salaries, they appear in relatively few job postings. 

In contrast, Python, SQL, R, and Tableau offer a strong balance between salary potential and market demand, making them some of the most valuable skills for aspiring data analysts.

Beyond the insights into the job market, this project reinforced the importance of using SQL to extract meaningful information from data and demonstrated how effective data visualization can communicate those findings clearly. It also strengthened my ability to approach business questions with data, transform raw datasets into actionable insights, and present the results in a professional portfolio suitable for GitHub
