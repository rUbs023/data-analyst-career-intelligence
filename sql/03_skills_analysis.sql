-- =============================================================
-- DATA ANALYST CAREER INTELLIGENCE | 03 SKILLS ANALYSIS
-- Historical 2023 data. Skills are linked to postings through
-- skills_job_dim (job_id, skill_id) and skills_dim (skill_id).
-- =============================================================

-- ANALYSIS 3.1 | Top 10 most frequently requested skills
SELECT
    sd.skills AS skill_name,
    COUNT(DISTINCT sjd.job_id) AS total_job_postings
FROM job_postings_fact AS jpf
JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE jpf.job_title_short = 'Data Analyst'
GROUP BY sd.skills
ORDER BY total_job_postings DESC
LIMIT 10;


-- ANALYSIS 3.2 | Highest observed average salary by skill
-- Keep one row per posting and skill, even when a skill has multiple IDs.
WITH unique_job_skills AS (
    SELECT DISTINCT
        jpf.job_id,
        sd.skills AS skill_name,
        jpf.salary_year_avg
    FROM job_postings_fact AS jpf
    JOIN skills_job_dim AS sjd
        ON jpf.job_id = sjd.job_id
    JOIN skills_dim AS sd
        ON sjd.skill_id = sd.skill_id
    WHERE jpf.job_title_short = 'Data Analyst'
      AND jpf.salary_year_avg IS NOT NULL
)
SELECT
    skill_name,
    COUNT(*) AS jobs_with_salary,
    ROUND(AVG(salary_year_avg), 0) AS avg_salary
FROM unique_job_skills
GROUP BY skill_name
HAVING COUNT(*) >= 100
ORDER BY AVG(salary_year_avg) DESC, skill_name
LIMIT 10;


-- ANALYSIS 3.3 | Skill demand versus average annual salary
-- Count all postings for demand and only reported salaries for pay.
WITH unique_job_skills AS (
    SELECT DISTINCT
        jpf.job_id,
        sd.skills AS skill_name,
        jpf.salary_year_avg
    FROM job_postings_fact AS jpf
    JOIN skills_job_dim AS sjd
        ON jpf.job_id = sjd.job_id
    JOIN skills_dim AS sd
        ON sjd.skill_id = sd.skill_id
    WHERE jpf.job_title_short = 'Data Analyst'
)
SELECT
    skill_name,
    COUNT(*) AS total_job_postings,
    COUNT(salary_year_avg) AS jobs_with_salary,
    ROUND(AVG(salary_year_avg), 0) AS avg_salary
FROM unique_job_skills
GROUP BY skill_name
HAVING COUNT(salary_year_avg) >= 100
ORDER BY total_job_postings DESC, AVG(salary_year_avg) DESC, skill_name
LIMIT 10;


-- ANALYSIS 3.4 | Positive salary difference from the overall mean
-- Include postings without listed skills in the overall average.
-- As in the original analysis, subtract the displayed whole-dollar averages.
WITH unique_job_skills AS (
    SELECT DISTINCT
        jpf.job_id,
        sd.skills AS skill_name,
        jpf.salary_year_avg
    FROM job_postings_fact AS jpf
    JOIN skills_job_dim AS sjd
        ON jpf.job_id = sjd.job_id
    JOIN skills_dim AS sd
        ON sjd.skill_id = sd.skill_id
    WHERE jpf.job_title_short = 'Data Analyst'
      AND jpf.salary_year_avg IS NOT NULL
),
overall_salary AS (
    SELECT AVG(salary_year_avg) AS avg_salary
    FROM job_postings_fact
    WHERE job_title_short = 'Data Analyst'
      AND salary_year_avg IS NOT NULL
),
skill_salary AS (
    SELECT
        skill_name,
        COUNT(*) AS jobs_with_salary,
        AVG(salary_year_avg) AS avg_salary
    FROM unique_job_skills
    GROUP BY skill_name
    HAVING COUNT(*) >= 100
)
SELECT
    ss.skill_name,
    ss.jobs_with_salary,
    ROUND(os.avg_salary, 0) AS overall_avg_salary,
    ROUND(ss.avg_salary, 0) AS skill_avg_salary,
    ROUND(ss.avg_salary, 0) - ROUND(os.avg_salary, 0) AS salary_difference
FROM skill_salary AS ss
CROSS JOIN overall_salary AS os
WHERE ROUND(ss.avg_salary, 0) > ROUND(os.avg_salary, 0)
ORDER BY salary_difference DESC, ss.skill_name
LIMIT 10;
