# 🔍 Data Engineer Job Market Analysis with SQL

An exploratory data analysis (EDA) project that uses SQL and DuckDB to find out which skills matter most for **remote Data Engineer** roles: the most in-demand, the highest-paying, and the best balance of both.

---

## 🧾 Executive Summary

- **Scope:** 3 analytical SQL queries answering key questions about the remote Data Engineer job market.
- **Most in-demand:** SQL (29,221 postings) and Python (28,776 postings) lead by a wide margin, nearly double the next skill. AWS, Azure and Spark complete the top 5.
- **Highest-paying:** Rust has the top median salary ($210K) but only 232 postings. Terraform and Golang follow at $184K, and Terraform has 3,000+ postings, so it is both well paid and widely requested.
- **Best trade-off:** Using an optimal score (log of demand × median salary), Terraform ranks #1 (0.97), followed by Python (0.95), SQL and AWS (0.91), Airflow (0.89) and Spark (0.87).
- **Takeaway:** Build a base in SQL and Python, then add a cloud platform (AWS), pipeline tools (Airflow, Spark), and Terraform to stand out.

If you only have a minute, review these:

1. [`01_top_skill_demand.sql`](./01_top_skill_demand.sql) – demand analysis with multi-table joins
2. [`02_top_paying_skill.sql`](./02_top_paying_skill.sql) – salary analysis with aggregations
3. [`03_optimal_skills.sql`](./03_optimal_skills.sql) – combined demand and salary ranking

---

## 🧩 Problem & Context

Anyone planning a career in data engineering has to decide which skills to learn first. Three questions drive this project:

- 🎯 **Most in-demand:** Which skills appear most often in remote Data Engineer job postings?
- 💰 **Highest-paying:** Which skills come with the highest median salaries?
- ⚖️ **Best trade-off:** Which skills balance strong demand with strong pay?

The data is a job postings dataset organized as a **star schema** in a local DuckDB database (`data_jobs`):

| Table | Role | Description |
|---|---|---|
| `job_postings_fact` | Fact table | One row per job posting: title, location, remote flag, salary, etc. |
| `skills_dim` | Dimension | Skill names |
| `skills_job_dim` | Bridge table | Links job postings to skills (many-to-many) |
| `company_dim` | Dimension | Company information (not used in this project) |

Joins used throughout: `job_postings_fact.job_id = skills_job_dim.job_id` and `skills_job_dim.skill_id = skills_dim.skill_id`.

---

## 🧰 Tech Stack

- 🐤 **Query engine:** DuckDB (local database)
- 🧮 **Language:** SQL
- 📊 **Data model:** Star schema with fact, dimension and bridge tables
- 🛠️ **Development:** VS Code for writing SQL files, with the DuckDB CLI in the integrated terminal
- 📦 **Version control:** Git and GitHub

---

## 🎯 Project Scope

**In scope**

- Job title: `Data Engineer` only (`job_title_short = 'Data Engineer'`)
- Remote positions only (`job_work_from_home = True`)
- Skills with at least 100 postings for the salary and optimal-score analyses, to avoid distortion from rare skills
- For the optimal-skills analysis, only postings with a stated annual salary

**Out of scope**

- Other job titles (for example Data Analyst or Data Scientist)
- On-site and hybrid roles, and analysis by country or city
- Company-level analysis (`company_dim` is not used)

**Repository structure**

```text
1_EDA/
├── 01_top_skill_demand.sql       # Q1: top 10 in-demand skills
├── 02_top_paying_skill.sql       # Q2: top 25 highest-paying skills
├── 03_optimal_skills.sql         # Q3: top 25 skills by optimal score
└── README.md
```

---

## 🏗 Analytics Overview

### 1. Top Demanded Skills

Counts postings per skill and returns the top 10.

| Rank | Skill | Postings |
|---|---|---|
| 1 | sql | 29,221 |
| 2 | python | 28,776 |
| 3 | aws | 17,823 |
| 4 | azure | 14,143 |
| 5 | spark | 12,799 |

- SQL and Python are the foundation of the field, each with about 29K postings.
- Cloud platforms (AWS, Azure) are critical for data engineers.
- Big data and pipeline tools such as Spark, Airflow, Snowflake and Databricks also show strong demand.

### 2. Top Paying Skills

Calculates the median salary per skill (median instead of average to reduce the impact of outlier salaries) and keeps the top 25 skills with at least 100 postings.

| Skill | Median salary | Postings |
|---|---|---|
| rust | $210,000 | 232 |
| golang | $184,000 | 912 |
| terraform | $184,000 | 3,248 |
| spring | $175,500 | 364 |
| kubernetes | $150,500 | 4,202 |
| airflow | $150,000 | 9,996 |

- Rust pays the most, but demand is limited.
- Terraform and Golang pay $184K, and Terraform also has strong demand.
- Kubernetes and Airflow pay around $150K with a large number of postings.
- Note: `pay_count` in this query counts all matching postings, including those without a stated salary. `MEDIAN` ignores missing salaries.

### 3. Optimal Skills

Ranks skills with a combined score so that rare skills do not dominate the results and very common skills do not drown out salary:

```text
optimal_score = LN(demand_count) × median_salary / 1,000,000
```

| Rank | Skill | Demand | Median salary | Optimal score |
|---|---|---|---|---|
| 1 | terraform | 193 | $184,000 | 0.97 |
| 2 | python | 1,133 | $135,000 | 0.95 |
| 3 | sql | 1,128 | $130,000 | 0.91 |
| 4 | aws | 783 | $137,320 | 0.91 |
| 5 | airflow | 386 | $150,000 | 0.89 |
| 6 | spark | 503 | $140,000 | 0.87 |

- Terraform leads thanks to the highest median salary in the group.
- Python and SQL combine the highest demand with solid pay.
- Kubernetes pays $150.5K but has only 147 postings, while Airflow pays $150K with 386 postings, making Airflow the safer choice.
- Counts here are lower than in Q1 because only postings with a stated salary are included.

---

## 💻 SQL Skills Demonstrated

**Query design**

- **Multi-table joins:** `INNER JOIN` across the fact, bridge and dimension tables
- **Table aliases:** short aliases (`jpt`, `sjd`, `sd`) for readable queries
- **Filtering:** `WHERE` with multiple conditions, including boolean and `IS NOT NULL` checks
- **Sorting and limiting:** `ORDER BY ... DESC` with `LIMIT` for top-N analysis

**Analysis techniques**

- **Aggregations:** `COUNT()`, `MEDIAN()` and `ROUND()` grouped with `GROUP BY`
- **`HAVING`:** filtering aggregated results (skills with at least 100 postings)
- **Mathematical functions:** `LN()` to normalize demand counts
- **Calculated metrics:** a custom optimal score combining demand and salary
- **Order of execution:** applying `WHERE` before `GROUP BY` and `HAVING` after it

## 💡 Key Insights

The insights below come from comparing the three query results: **Q1** = demand, **Q2** = pay, **Q3** = optimal score.

### 1. SQL and Python are the entry ticket, not the differentiator

- **Q1:** SQL (29,221) and Python (28,776) appear about 1.6x as often as the next skill, AWS (17,823).
- **Q3:** Both score 0.91 or higher, but their median salaries ($130K and $135K) are mid-pack. Neither appears in the Q2 top 25 by pay.
- Every data engineer is expected to know them, so they open doors but do not raise pay by themselves.

### 2. The pay premium sits in infrastructure and software-engineering skills

- **Terraform** has a $184K median, about **$54K above SQL's $130K** (Q3). It also has 3,248 postings in Q2, roughly 14x more than top-paying Rust (232).
- Infrastructure and DevOps skills show up repeatedly in the Q2 top 25: Terraform, Kubernetes ($150.5K), Ansible and VMware.
- 12 of the 25 highest-paying skills are programming languages, frameworks or web technologies (Rust, Golang, Spring, GraphQL, FastAPI, Django, Crystal, C, TypeScript, Node, Ruby, CSS).
- Pattern: data engineers who also bring **software engineering and infrastructure skills** tend to be paid more than those who only know the core data stack.

### 3. Pay is tightly clustered, so demand decides most of the ranking

- In Q3, **24 of 25 skills** have a median salary between **$128K and $150.5K**. Terraform ($184K) is the only outlier.
- Across the same list, the log of demand ranges from 4.7 to 7.0 (about 1.5x), while salary ranges only about 1.2x.
- Which skills rank highest is therefore driven mostly by how often they are requested, not by how much they pay.

### 4. Airflow is the only skill that is strong in all three views

- **Q1:** #6 in demand (9,996 postings).
- **Q2:** in the top 25 by pay ($150K).
- **Q3:** #5 overall (0.89).
- No other top-10 demand skill appears in the Q2 top 25. Terraform and Kubernetes pay well but sit outside the Q1 top 10 (3,248 and 4,202 postings versus 6,446 for #10).

### 5. Among cloud platforms, AWS leads on both demand and pay

- **Q1:** AWS has 17,823 postings, about 1.3x Azure (14,143) and 2.8x GCP (6,446).
- **Q3:** Median salary is $137K for AWS, $136K for GCP and $128K for Azure.
- Azure is #4 in demand but has the **lowest median salary** in the Q3 top 25, about $9K below AWS.
- Snowflake (8,639) and Databricks (8,183) are close in demand (Q1), which suggests learning one warehouse or lakehouse platform is enough to start.

### 6. The big data stack tends to appear together

- Spark (12,799 postings, score 0.87), Kafka ($145K, 0.82), Scala (0.76), PySpark, Hadoop and Databricks all rank in the Q3 top 25.
- Learning Spark opens up a cluster of related, well-paid skills rather than a single tool.

### 7. Caution: the highest salaries rest on small samples

- Only about **4% of postings state a salary**. For example, Python has 28,776 postings in Q1 but only 1,133 in Q3. SQL, Airflow and Spark show the same ratio.
- In Q2, `pay_count` includes postings without salary (Airflow's 9,996 matches Q1), while the median uses only the salaried subset.
- Q3 requires at least 100 salaried postings. Any skill with 100 or more salaried postings and a median above $147.5K would score at least 0.68 and appear in the Q3 top 25 (cutoff 0.65).
- Of the 25 highest-paying skills in Q2, only **Terraform, Kubernetes and Airflow** reappear in Q3. The other 22, including Rust ($210K) and Golang ($184K), therefore have **fewer than 100 salaried postings** and should be treated as indicative only.
- Some entries (Zoom, GDPR, VMware, CSS) are unlikely to be the cause of high pay. They probably reflect the type of role or employer that mentions them. This is correlation, not causation.

### Suggested learning path

| Stage | Skills | Why |
|---|---|---|
| 1. Foundation | SQL, Python | Highest demand (Q1) and top optimal scores (Q3) |
| 2. Core stack | AWS, Airflow, Spark | High demand plus $137K–$150K medians |
| 3. Differentiators | Terraform, Kubernetes, Kafka | $145K–$184K medians, lower demand, but they set candidates apart |

### Limitations and next steps
- The analysis covers **remote Data Engineer** roles only and is a single snapshot, so no time trend is measured.
- Salary findings rest on about 4% of postings, so differences of a few thousand dollars should not be over-interpreted.
- Q2 could be made more rigorous by adding `AND jpt.salary_year_avg IS NOT NULL` so that the 100-posting threshold applies to salaried postings only.
- A natural extension is to compare Data Engineer with Data Analyst or Data Scientist, or to filter by country.