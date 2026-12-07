# EDA w/ SQL: Job Market Analytics:

## Overview Data Warehouse

*DuckDB was used for this Project linked directly through the Git terminal on VSCode where you can access to it directly using* `duckdb md:data_jobs`  
 [DuckDB Link Repo](https://github.com/duckdb/duckdb)

![Project 1 Overview](../Images\1_1_Project1_EDA.png)

An analytical SQL project exploring the data engineer job market through real-world job postings. **Built to showcase clean, maintainable SQL, query optimization, and translating business questions into actionable insights.**

## Executive Summary

- ✅ **Project scope:** Designed **3 targeted SQL queries** to answer core questions about the data engineering job market
- ✅ **Data modeling:** Leveraged **multi-table joins** across fact and dimension tables to combine and structure job data
- ✅ **Analytics:** Applied **aggregations, filtering, and ranking** to identify top-paying and highest-demand skills
- ✅ **Key findings:** Uncovered **actionable insights** into SQL/Python dominance, cloud adoption trends, and compensation benchmarks

### EDA Project Structure: 

1. [`top_demanded_skills.sql`](./top_demanded_skills.sql) - demand analysis with
multi-table joins

2. [`top_paying_skills.sql`](./top_paying_skills.sql) - insights on the relevant skills

3. [`optimal_skills.sql`](./optimal_skills.sql) - combined demand and salary query

## Problem & Context

To evaluate the data engineering job market, this analysis addresses three core questions:

- 🎯 **Market demand:** *Which skills appear most frequently in data engineering job postings?*
- 💰 **Compensation:** *Which skills command the highest salaries?*
- ⚖️ **Optimal ROI:** *Which skills offer the best balance between market demand and compensation?*


![Data Warehouse](../Images/1_2_Data_Warehouse.jfif)
The database follows a **star-like schema** centered on job postings:

- **`job_postings_fact`**: Job details, location, work model, and salary metrics (`job_id`, `company_id`).
- **`company_dim`**: Employer metadata (`company_id`, `name`, `link`).
- **`skills_job_dim`**: Bridge table linking jobs to skills (`job_id`, `skill_id`).
- **`skills_dim`**: Skill catalog and categories (`skill_id`, `skills`, `type`).

## Tech Stack

- 🦆 **Query Engine:** DuckDB for fast, in-process OLAP analytical queries
- 🧮 **Language:** SQL utilizing multi-joins, aggregations and analytical functions
- 📊 **Data Model:** Star schema composed of fact, dimension, and bridge tables
- 🛠️ **Development Environment:** VS Code paired with the DuckDB CLI for query execution
- 📦 **Version Control:** Git & GitHub for tracking and managing SQL scripts

## Query Structure

1. [`top_demanded_skills.sql`](./top_demanded_skills.sql)– Identifies the 10 most frequently requested skills for remote data engineering roles.
2. [`top_paying_skills.sql`](./top_paying_skills.sql) – Evaluates the 25 highest-paying skills alongside their salary and demand metrics.
3. [`optimal_skills.sql`](./optimal_skills.sql)  – Computes an optimal score by combining the natural log of demand with median salary to pinpoint the highest-ROI skills to learn[cite: 8].

## SQL Skills Demonstrated

### Query Design & Optimization

- **Multi-Table Joins:** `INNER JOIN` operations linking `job_postings_fact`, `skills_job_dim`, and `skills_dim` across the star schema.
- **Statistical Aggregations:** Applied `COUNT()`, `MEDIAN()`, and `ROUND()` to summarize skill demand and compensation metrics.
- **Targeted Filtering:** Multi-condition `WHERE` clauses using Boolean logic (`job_title_short`, `job_work_from_home`, and `salary_year_avg IS NOT NULL`) to isolate relevant remote roles.
- **Ranking & Top-N Analysis:** Combined `ORDER BY ... DESC` with `LIMIT` to surface top-performing skills[cite: 9].

### Data Analysis Techniques

- **Categorical Grouping:** `GROUP BY` to aggregate metrics per skill.
- **Conditional Logic:** `CASE WHEN` statements for custom segmentation and derived indicators.
- **Log Transformation:** `LN()` natural logarithm applied to smooth skewed demand distributions.
- **Composite Scoring:** Custom optimality metric pairing log-transformed demand with median salary.
- **Post-Aggregation Filtering:** `HAVING` clause restricting results to statistically meaningful skills (`>= 100` job postings).
- **Null Filtering:** Excluded missing compensation records using `salary_year_avg IS NOT NULL`[cite: 10].



