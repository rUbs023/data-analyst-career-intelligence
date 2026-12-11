# Data Analyst Career Intelligence

**Exploring the Data Analyst job market using SQL and real job posting data from 2023.**

**Tools:** PostgreSQL, SQL and VS Code. The charts were created with Python and Pillow, with AI assistance.

## Project Overview

I created this project to better understand the Data Analyst job market and identify which skills and opportunities are worth focusing on.

Using a dataset of job postings from 2023, I wanted to answer some important questions:

- Which countries have the most Data Analyst job opportunities?
- How common are remote jobs?
- Which countries offer the highest average salaries?
- What are the most requested skills?
- Are the most in-demand skills also associated with higher salaries?

I used SQL to explore the data, compare results and identify patterns that could help someone planning a career in Data Analytics.

The project is divided into three main areas: **job market, salaries and skills**.

## Key Findings

After completing the analyses, these were the main results:

- **SQL, Excel and Python** were the three most requested skills, appearing in 92,628, 67,031 and 57,326 job postings.
- Only **6.78% of Data Analyst job postings** were identified as remote (13,331 out of 196,593).
- The **United States had the highest number of Data Analyst job postings** in this dataset, with 67,956, followed by France (13,855) and the United Kingdom (10,509).
- Salary information was missing from most job postings. Only **6.42% of US postings** and **0.67% of German postings** included a known annual salary.
- Skills such as **Spark, Databricks and Snowflake** were associated with higher average salaries, even though they were not among the most frequently requested skills.

These results helped me understand why it is important to look at more than one metric before making conclusions.

## Data Analysis and Visualizations

### Most In-Demand Skills

![Most In-Demand Data Analyst Skills](assets/charts/01_skills_demand.png)

SQL was the most requested skill, followed by Excel and Python. The chart shows the five leading skills; Analysis 3.1 in the SQL file returns the full Top 10.

Tableau and Power BI were also among the most common skills, showing that data visualization is an important part of the Data Analyst role.

**My conclusion:**

For someone starting a career in Data Analytics, SQL, Excel and Python seem like strong skills to prioritize. Learning a visualization tool such as Power BI or Tableau would also be valuable.

One job posting can require several skills, so the numbers should not be added together to calculate the total number of jobs.

### Skill Demand vs. Average Salary

![Skill Demand vs Average Salary](assets/charts/02_demand_vs_salary.png)

I wanted to understand whether the most requested skills were also associated with the highest salaries.

Among the five common skills compared in this chart, Python had the highest average annual salary at **$101,512**, despite appearing in fewer job postings than SQL and Excel.

**My conclusion:**

A skill being more frequently requested does not automatically mean it is associated with a higher salary.

However, other factors such as experience, location and job responsibilities can influence salaries. These results do not prove that learning a particular skill will increase someone's salary.

### Salary Comparison — Germany vs. United States

![Salary Data Coverage](assets/charts/03_salary_coverage.png)

At first, Germany appeared to offer higher salaries than the United States.

However, after looking more closely at the data, I noticed an important limitation.

| Indicator | Germany | United States |
|---|---:|---:|
| Total job postings | 7,141 | 67,956 |
| Postings with salary information | 48 | 4,362 |
| Salary data available | 0.67% | 6.42% |
| Average annual salary | $101,563 | $94,504 |
| Median annual salary | $103,750 | $90,000 |

**My conclusion:**

Although Germany has a higher average and median salary in this dataset, only 48 German job postings included annual salary information.

This makes it difficult to say whether the results represent the German job market accurately.

There is also a possibility that jobs showing salary information are different from those that do not. For example, higher-paying positions might be more likely to display salaries, although the data does not prove this.

This analysis showed me how important it is to check the quality and completeness of the data before trusting the results.

### Remote Job Opportunities

![Remote Job Percentage](assets/charts/04_remote_share.png)

![Remote Job Volume](assets/charts/05_remote_volume.png)

Russia had the highest percentage of remote Data Analyst job postings among countries with at least 100 listings, at **25.98%**.

However, that percentage represented only **53 remote job postings**.

The United States had a lower percentage of remote postings, around **7.51%**, but a much higher number of remote opportunities, with **5,106 postings**.

**My conclusion:**

A higher percentage does not necessarily mean more job opportunities.

In this case, the United States had approximately 96 times more remote job postings than Russia, despite having a lower remote percentage.

It is important to compare both percentages and total numbers.

Also, a job being classified as remote does not necessarily mean that someone living in another country can apply.

## Additional Analysis

### Salary Distribution

To understand salaries better, I compared the median and the 25th and 75th percentiles for Germany and the United States.

| Indicator | Germany | United States |
|---|---:|---:|
| 25th percentile | $74,300.63 | $71,061.25 |
| Median | $103,750 | $90,000 |
| 75th percentile | $111,175 | $112,500 |
| Interquartile range | $36,874.38 | $41,438.75 |

The United States had a larger interquartile range, meaning that the middle 50% of observed salaries were more spread out.

Germany had a higher median, while the United States had a slightly higher 75th percentile.

These results only represent job postings with available salary information, so they should not be treated as a complete picture of either country's salaries.

### Skills Associated With Higher Salaries

Another part of the project focused on finding skills associated with the highest average salaries.

I only considered skills that appeared in at least 100 job postings with known annual salaries.

| Skill | Postings with salary | Average annual salary |
|---|---:|---:|
| Spark | 187 | $113,002 |
| Databricks | 102 | $112,881 |
| Snowflake | 241 | $111,578 |

The overall average annual salary for Data Analyst postings with salary information was **$93,876**. In the salary comparison, the difference is calculated using the two averages rounded to the nearest dollar, as in the original SQL exercise.

Compared with that average:

- Spark was associated with salaries around **$19,126 higher**.
- Databricks was associated with salaries around **$19,005 higher**.
- Snowflake was associated with salaries around **$17,702 higher**.

**My conclusion:**

Some less frequently requested technologies were associated with higher salaries.

However, this does not mean these skills directly cause higher pay. The differences could also be related to experience requirements, job responsibilities or other factors.

## SQL Files

All SQL queries used in this project are organized into three files.

| File | Description |
|---|---|
| [01_market_overview.sql](sql/01_market_overview.sql) | Job postings by country, remote work percentages and remote job volume |
| [02_salary_analysis.sql](sql/02_salary_analysis.sql) | Average salaries, salary data coverage, median and salary distribution |
| [03_skills_analysis.sql](sql/03_skills_analysis.sql) | Most requested skills, average salaries by skill and salary comparisons |

### SQL Skills Used

Throughout the project, I worked with:

- `SELECT`, `WHERE`, `ORDER BY` and `LIMIT`
- `GROUP BY` and `HAVING`
- `COUNT()`, `AVG()` and `ROUND()`
- `CASE WHEN`
- `INNER JOIN` and `CROSS JOIN`
- Common Table Expressions (`WITH`)
- `PERCENTILE_CONT()`
- Calculating percentages and comparing different metrics

## Dataset and Methodology

**Data source:** [Luke Barousse — SQL Project Data Job Analysis](https://github.com/lukebarousse/SQL_Project_Data_Job_Analysis)

The 2023 reference dataset includes 485 Data Analyst postings dated December 31, 2022. These postings are included in the analysis. Only 5,463 of the 196,593 Data Analyst postings (2.78%) have a known annual salary. I used the original dataset as the starting point to answer the project questions, write SQL queries and interpret the results.

The main PostgreSQL tables used were:

- `job_postings_fact` — job postings, locations and salaries
- `skills_job_dim` — connects job postings to skills
- `skills_dim` — names and information about skills

The original dataset also includes `company_dim`, although it was not needed for the analyses presented here.

### Reproducing the Analysis

The SQL files require the original data to be imported into PostgreSQL first.

The raw dataset and import scripts are available through the original project linked above. They are not included in this repository.

Once the database is ready, the queries can be executed in PostgreSQL using VS Code or another SQL editor.

### Data Quality and Duplicate Skills

During the final checks, I found that some skill names were linked more than once to the same job posting. For example, SAS appeared in 28,068 records but only 14,034 distinct job postings.

| Skill | Records before correction | Unique job postings |
|---|---:|---:|
| SAS | 28,068 | 14,034 |
| MongoDB | 2,110 | 1,055 |
| Firebase | 826 | 413 |
| Ruby | 608 | 304 |

I corrected the queries to count each job posting only once per skill and removed repeated job-skill combinations before calculating average salaries. The original source tables were not changed.

For the salary rankings, I considered countries with at least 30 postings with known annual salaries and skills with at least 100 such postings. The remote percentage ranking includes countries with at least 100 Data Analyst postings.

### Important Data Limitations

There are a few limitations worth mentioning:

- **Historical data:** the dataset represents 2023 job postings, not today's job market.
- **Missing salaries:** most postings do not include annual salary information, which limits salary comparisons.
- **Remote work:** a remote job posting does not necessarily allow applicants from every country.
- **Skill comparisons:** the same job posting may require multiple skills.
- **Salary differences:** higher average salaries associated with certain skills do not prove that those skills directly increase pay.
- **Dataset coverage:** the number of postings collected may not represent the entire labour market of each country.
- **Currency:** salaries are shown in USD, following the source project. No currency or cost-of-living adjustments were made.

I considered these limitations when interpreting the results.

## Final Conclusions

This project helped me develop both my SQL skills and my ability to interpret data.

My main takeaways were:

1. **SQL, Excel and Python are strong skills to prioritize** because they appear frequently in Data Analyst job postings.
2. **The United States stands out in this dataset** for its high number of job postings, including remote opportunities.
3. **Salary averages should not be analyzed on their own**, especially when much of the salary information is missing.
4. **The most requested skills are not always associated with the highest salaries.**
5. **Understanding the limitations of data is just as important as calculating the results.**

The biggest lesson I took from this project is that a good analysis is not just about finding numbers. It is about understanding what those numbers mean and knowing what conclusions we can reasonably draw from them.

## Validation

The main market, salary coverage and skill-demand results were checked in the original PostgreSQL database during the project. The duplicate skill counts above were also checked directly.

All 13 final queries ran successfully on synthetic data in PostgreSQL 18. The final check against the original sql_course database required authentication and could not be completed.

Further checks and source-data licensing details are recorded in [VALIDATION_NOTES.txt](VALIDATION_NOTES.txt).
