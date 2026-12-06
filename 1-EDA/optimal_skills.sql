/*
Question: What are the most optimal skills for data engineers balancing both demand and salary?
- Create a ranking column that combines demand count and median salary to identify the most valuable skills.
- Focus only on remote Data Engineer positions with specified annual salaries.
- Why?
  - This approach highlights skills that balance market demand and financial reward. It weights core skills approp
*/

SELECT 
    sd.skills AS demanding_skills,
    COUNT(jpf.*) AS demanding_count,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) as median_salary ,
    ROUND(LN(COUNT(jpf.*)) , 1) AS ln_demand_count,
    ROUND((MEDIAN(jpf.salary_year_avg) * LN(COUNT(jpf.*)) ) / 1_000_000 , 2) AS optimal_score
FROM skills_job_dim AS sjd 
LEFT JOIN skills_dim AS sd 
    ON sjd.skill_id = sd.skill_id
LEFT JOIN job_postings_fact AS jpf 
    ON jpf.job_id=sjd.job_id 
WHERE   jpf.job_work_from_home = TRUE 
    AND jpf.job_title_short = 'Data Engineer'
    AND jpf.salary_year_avg IS NOT NULL
GROUP BY sd.skills
HAVING COUNT(jpf.*) > 100
ORDER BY optimal_score  DESC
LIMIT 20;

/*
🔍 Key Insights – Optimal Skills for Data Engineering
1. Terraform ranks first: Highest optimal score (0.97), with a $184,000 median salary.
2. Python and SQL lead in demand: Both appear in over 1,100 job postings, making them essential skills.
3. Cloud skills are valuable: AWS (0.91) and Azure (0.79) highlight the importance of cloud platforms.
4. Data pipeline tools matter: Airflow (0.89), Spark (0.87), and Kafka (0.82) rank highly.
5. Modern data platforms are growing: Snowflake (0.82) and Databricks (0.74) are valuable technologies.
6. Big Data skills remain relevant: Spark, Kafka, Hadoop, and PySpark support large-scale data processing.
7. High salary isn't everything: The optimal score balances salary and demand rather than ranking skills by salary alone.
💡 Takeaway: Terraform offers the highest optimal score, while Python, SQL, AWS, Airflow, and Spark form a strong foundation for a Data Engineering career.
*/

┌──────────────────┬─────────────────┬───────────────┬─────────────────┬───────────────┐
│ demanding_skills │ demanding_count │ median_salary │ ln_demand_count │ optimal_score │
│     varchar      │      int64      │    double     │     double      │    double     │
├──────────────────┼─────────────────┼───────────────┼─────────────────┼───────────────┤
│ terraform        │             193 │      184000.0 │             5.3 │          0.97 │
│ python           │            1133 │      135000.0 │             7.0 │          0.95 │
│ aws              │             783 │      137320.0 │             6.7 │          0.91 │
│ sql              │            1128 │      130000.0 │             7.0 │          0.91 │
│ airflow          │             386 │      150000.0 │             6.0 │          0.89 │
│ spark            │             503 │      140000.0 │             6.2 │          0.87 │
│ kafka            │             292 │      145000.0 │             5.7 │          0.82 │
│ snowflake        │             438 │      135500.0 │             6.1 │          0.82 │
│ azure            │             475 │      128000.0 │             6.2 │          0.79 │
│ java             │             303 │      135000.0 │             5.7 │          0.77 │
│ scala            │             247 │      137290.0 │             5.5 │          0.76 │
│ git              │             208 │      140000.0 │             5.3 │          0.75 │
│ kubernetes       │             147 │      150500.0 │             5.0 │          0.75 │
│ databricks       │             266 │      132750.0 │             5.6 │          0.74 │
│ redshift         │             274 │      130000.0 │             5.6 │          0.73 │
│ gcp              │             196 │      136000.0 │             5.3 │          0.72 │
│ nosql            │             193 │      134415.0 │             5.3 │          0.71 │
│ hadoop           │             198 │      135000.0 │             5.3 │          0.71 │
│ pyspark          │             152 │      140000.0 │             5.0 │           0.7 │
│ mongodb          │             136 │      135750.0 │             4.9 │          0.67 │
└──────────────────┴─────────────────┴───────────────┴─────────────────┴───────────────┘
  20 rows                                                                    5 columns


