-- =============================================================
-- DATA ANALYST CAREER INTELLIGENCE | 01 MARKET OVERVIEW
-- Historical 2023 job-postings dataset from Luke Barousse.
-- Database: PostgreSQL | Table: job_postings_fact
-- All analyses are for job_title_short = 'Data Analyst'.
-- =============================================================

-- ANALYSIS 1.1 | Top 10 countries by posting volume
-- One row per country; excludes missing country information.
SELECT
    job_country,
    COUNT(job_id) AS total_job_postings
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'
  AND job_country IS NOT NULL
GROUP BY job_country
ORDER BY total_job_postings DESC
LIMIT 10;


-- ANALYSIS 1.2 | Remote postings: count and proportion
-- job_work_from_home = TRUE means explicitly flagged remote.
WITH remote_analysis AS (
    SELECT
        COUNT(job_id) AS total_jobs,
        COUNT(CASE WHEN job_work_from_home = TRUE THEN job_id END) AS remote_jobs
    FROM job_postings_fact
    WHERE job_title_short = 'Data Analyst'
)
SELECT
    total_jobs,
    remote_jobs,
    ROUND(remote_jobs * 100.0 / NULLIF(total_jobs, 0), 2) AS remote_job_percentage
FROM remote_analysis;


-- ANALYSIS 1.3 | Countries with highest remote percentage
-- At least 100 Data Analyst postings per country.
SELECT
    job_country,
    COUNT(job_id) AS total_jobs,
    COUNT(CASE WHEN job_work_from_home = TRUE THEN job_id END) AS remote_jobs,
    ROUND(
        COUNT(CASE WHEN job_work_from_home = TRUE THEN job_id END)
        * 100.0 / NULLIF(COUNT(job_id), 0),
        2
    ) AS remote_job_percentage
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'
  AND job_country IS NOT NULL
GROUP BY job_country
HAVING COUNT(job_id) >= 100
ORDER BY remote_job_percentage DESC
LIMIT 10;


-- SUPPLEMENT | Compare US and Russia by relative AND absolute volume
-- This avoids mistaking a high percentage for more job openings.
SELECT
    job_country,
    COUNT(job_id) AS total_jobs,
    COUNT(CASE WHEN job_work_from_home = TRUE THEN job_id END) AS remote_jobs,
    ROUND(
        COUNT(CASE WHEN job_work_from_home = TRUE THEN job_id END)
        * 100.0 / NULLIF(COUNT(job_id), 0),
        2
    ) AS remote_job_percentage
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'
  AND job_country IN ('United States', 'Russia')
GROUP BY job_country
ORDER BY remote_jobs DESC;


-- OPTIONAL VALIDATION | Which countries have most remote postings?
-- Use this to validate a global ranking by absolute volume.
SELECT
    job_country,
    COUNT(CASE WHEN job_work_from_home = TRUE THEN job_id END) AS remote_jobs
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'
  AND job_country IS NOT NULL
GROUP BY job_country
ORDER BY remote_jobs DESC
LIMIT 10;
