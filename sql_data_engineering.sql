SELECT *
FROM skills_job_dim
LIMIT 5;

SELECT *
FROM skills_dim
LIMIT 5;
 
SELECT *
FROM information_schema.table_constraints
WHERE table_catalog='data_jobs';


DESCRIBE job_postings_fact;

SELECT 
    jpf.job_id,
    cd.company_id,
    jpf.job_title_short,
    jpf.job_location,
    cd.name

FROM job_postings_fact AS jpf 
RIGHT JOIN company_dim  AS cd 
    ON jpf.company_id=cd.company_id;

SHOW TABLES;
DESCRIBE job_postings_fact;
SELECT 
    cd.name ,
    COUNT(jpf.*) as posting_count
FROM job_postings_fact AS jpf 
LEFT JOIN company_dim AS cd 
    ON cd.company_id=jpf.company_id
GROUP BY cd.name
HAVING COUNT(jpf.company_id)>3000
ORDER BY COUNT(jpf.company_id) DESC
LIMIT 10;

SELECT DISTINCT job_title_short
FROM job_postings_fact;

SELECT DISTINCT job_location
FROM job_postings_fact;