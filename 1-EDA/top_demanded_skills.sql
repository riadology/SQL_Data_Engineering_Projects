
/*
Question: What are the most in-demand skills for data engineers?
• Identify the top 10 in-demand skills for data engineers
• Focus on remote job postings
• Why?
• Retrieves the top 10 skills with the highest demand in the remote job market, 
  providing insights into the most valuable skills for data engineers seeking remote work
*/

SELECT 
    sd.skills AS demanding_skills,
    COUNT(sd.skills) AS demanding_count
FROM skills_job_dim AS sjd 
LEFT JOIN skills_dim AS sd 
    ON sjd.skill_id = sd.skill_id
LEFT JOIN job_postings_fact AS jpf 
    ON jpf.job_id=sjd.job_id 
WHERE   jpf.job_work_from_home = TRUE 
    AND jpf.job_title_short = 'Data Engineer'
GROUP BY sd.skills
ORDER BY COUNT(sd.skills) DESC    
LIMIT 10;

/*
┌──────────────────┬─────────────────┐
│ demanding_skills │ demanding_count │
│     varchar      │      int64      │
├──────────────────┼─────────────────┤
│ sql              │           29221 │
│ python           │           28776 │
│ aws              │           17823 │
│ azure            │           14143 │
│ spark            │           12799 │
│ airflow          │            9996 │
│ snowflake        │            8639 │
│ databricks       │            8183 │
│ java             │            7267 │
│ gcp              │            6446 │
└──────────────────┴─────────────────┘
  10 rows                  2 columns

*/  