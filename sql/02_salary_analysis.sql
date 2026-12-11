-- =============================================================
-- DATA ANALYST CAREER INTELLIGENCE | 02 SALARY ANALYSIS
-- Historical 2023 dataset. Salary averages are for postings
-- with non-NULL annual salary only, not for all job postings.
-- =============================================================

-- ANALYSIS 2.1 | Countries ranked by observed average annual salary
-- Require >= 30 Data Analyst postings with known annual salary.
SELECT
    j.job_country,
    COUNT(j.job_id) AS jobs_with_salary,
    ROUND(AVG(j.salary_year_avg), 2) AS avg_yearly_salary
FROM job_postings_fact AS j
WHERE j.job_title_short = 'Data Analyst'
  AND j.salary_year_avg IS NOT NULL
  AND j.job_country IS NOT NULL
GROUP BY j.job_country
HAVING COUNT(j.job_id) >= 30
ORDER BY avg_yearly_salary DESC
LIMIT 10;


-- ANALYSIS 2.2 | Salary data coverage in US vs Germany
-- The denominator includes postings without salary data.
WITH salary_coverage AS (
    SELECT
        job_country,
        COUNT(job_id) AS total_job_postings,
        COUNT(CASE WHEN salary_year_avg IS NOT NULL THEN job_id END)
            AS salary_data_available,
        COUNT(CASE WHEN salary_year_avg IS NULL THEN job_id END)
            AS salary_data_missing
    FROM job_postings_fact
    WHERE job_title_short = 'Data Analyst'
      AND job_country IN ('United States', 'Germany')
    GROUP BY job_country
)
SELECT
    sc.job_country,
    sc.total_job_postings,
    sc.salary_data_available,
    sc.salary_data_missing,
    ROUND(
        sc.salary_data_available * 100.0 /
        NULLIF(sc.total_job_postings, 0),
        2
    ) AS salary_data_coverage_percentage
FROM salary_coverage AS sc
ORDER BY sc.total_job_postings DESC;


-- ANALYSIS 2.3 | Mean versus median annual salary
SELECT
    job_country,
    COUNT(job_id) AS jobs_with_salary,
    ROUND(AVG(salary_year_avg), 0) AS avg_salary,
    ROUND(
        (PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY salary_year_avg))::numeric,
        0
    ) AS median_salary
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'
  AND job_country IN ('United States', 'Germany')
  AND salary_year_avg IS NOT NULL
GROUP BY job_country
ORDER BY avg_salary DESC;


-- ANALYSIS 2.4 | Quartiles and interquartile range (IQR)
-- P25, P50, P75 summarize the observed salary distribution.
WITH salary_quartiles AS (
    SELECT
        job_country,
        COUNT(job_id) AS jobs_with_salary,
        ROUND(AVG(salary_year_avg), 0) AS avg_salary,
        PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY salary_year_avg) AS q1_salary,
        PERCENTILE_CONT(0.50) WITHIN GROUP (ORDER BY salary_year_avg) AS median_salary,
        PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY salary_year_avg) AS q3_salary
    FROM job_postings_fact
    WHERE job_title_short = 'Data Analyst'
      AND job_country IN ('United States', 'Germany')
      AND salary_year_avg IS NOT NULL
    GROUP BY job_country
)
SELECT
    job_country,
    jobs_with_salary,
    avg_salary,
    ROUND(q1_salary::numeric, 2) AS q1_salary,
    ROUND(median_salary::numeric, 2) AS median_salary,
    ROUND(q3_salary::numeric, 2) AS q3_salary,
    ROUND((q3_salary - q1_salary)::numeric, 2) AS iqr_salary
FROM salary_quartiles
ORDER BY avg_salary DESC;
