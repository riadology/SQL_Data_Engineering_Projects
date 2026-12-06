/*
Question: What are the highest-paying skills for data engineers?
- Calculate the median salary for each skill required in data engineer positions
- Focus on remote positions with specified salaries
- Include skill frequency to identify both salary and demand
- Why? Helps identify which skills command the highest compensation while also showing
  how common those skills are, providing a more complete picture for skill development priorities
*/

SELECT 
    sd.skills AS demanding_skills,
    COUNT(sd.skills) AS demanding_count,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) as median_salary 
FROM skills_job_dim AS sjd 
LEFT JOIN skills_dim AS sd 
    ON sjd.skill_id = sd.skill_id
LEFT JOIN job_postings_fact AS jpf 
    ON jpf.job_id=sjd.job_id 
WHERE   jpf.job_work_from_home = TRUE 
    AND jpf.job_title_short = 'Data Engineer'
GROUP BY sd.skills
HAVING COUNT(sd.skills) > 100
ORDER BY median_salary  DESC
LIMIT 20;

/*
🔍 Key Insights – Top 10 Highest-Paying Skills
1. Rust leads in salary: Highest median salary at $210,000, with 232 job postings.
2. Terraform stands out: $184,000 median salary and 3,248 postings, combining high pay and strong demand.
3. Golang is competitive: $184,000 median salary, with 912 postings.
4. Specialized skills pay well: Neo4j and GraphQL rank among the highest-paying skills.
5. Python remains valuable: FastAPI reaches a $157,500 median salary.
6. Salary ≠ demand: Higher salaries don't necessarily mean more job opportunities.
7. Data Engineering requires diverse skills: Cloud infrastructure, programming, databases, and APIs are valuable.
8. Context matters: Salaries vary by experience, location, and job seniority.
*/

┌──────────────────┬─────────────────┬───────────────┐
│ demanding_skills │ demanding_count │ median_salary │
│     varchar      │      int64      │    double     │
├──────────────────┼─────────────────┼───────────────┤
│ rust             │             232 │      210000.0 │
│ golang           │             912 │      184000.0 │
│ terraform        │            3248 │      184000.0 │
│ spring           │             364 │      175500.0 │
│ neo4j            │             277 │      170000.0 │
│ gdpr             │             582 │      169616.0 │
│ zoom             │             127 │      168438.0 │
│ graphql          │             445 │      167500.0 │
│ mongo            │             265 │      162250.0 │
│ fastapi          │             204 │      157500.0 │
│ bitbucket        │             478 │      155000.0 │
│ django           │             265 │      155000.0 │
│ crystal          │             129 │      154224.0 │
│ atlassian        │             249 │      151500.0 │
│ c                │             444 │      151500.0 │
│ typescript       │             388 │      151000.0 │
│ kubernetes       │            4202 │      150500.0 │
│ ruby             │             736 │      150000.0 │
│ css              │             262 │      150000.0 │
│ airflow          │            9996 │      150000.0 │
└──────────────────┴─────────────────┴───────────────┘
  20 rows                                  3 columns