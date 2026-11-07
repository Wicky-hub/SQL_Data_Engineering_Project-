SELECT 
COUNT(jpt.*) AS demand_count,
sd.skills,
ROUND(MEDIAN(jpt.salary_year_avg), 0) AS median_salary,
ROUND(LN(COUNT(jpt.job_id)), 1) AS ln_demand_count,
ROUND((LN(COUNT(jpt.job_id)) * MEDIAN(jpt.salary_year_avg)) / 1_000_000, 2) AS optimal_score
FROM job_postings_fact AS jpt
JOIN skills_job_dim AS sjd
ON jpt.job_id = sjd.job_id
JOIN skills_dim AS sd 
ON sjd.skill_id = sd.skill_id 
WHERE job_title_short = 'Data Engineer'
AND job_work_from_home = 'True'
AND jpt.salary_year_avg IS NOT NULL 
GROUP BY sd.skills
HAVING demand_count >= 100 
ORDER BY optimal_score DESC  
LIMIT 25 ; 

/*
demand_count │   skills   │ median_salary │ ln_demand_count │ optimal_score │
├──────────────┼────────────┼───────────────┼─────────────────┼───────────────┤
│ 193          │ terraform  │ 184000.0      │ 5.3             │ 0.97          │
│ 1133         │ python     │ 135000.0      │ 7.0             │ 0.95          │
│ 1128         │ sql        │ 130000.0      │ 7.0             │ 0.91          │
│ 783          │ aws        │ 137320.0      │ 6.7             │ 0.91          │
│ 386          │ airflow    │ 150000.0      │ 6.0             │ 0.89          │
│ 503          │ spark      │ 140000.0      │ 6.2             │ 0.87          │
│ 438          │ snowflake  │ 135500.0      │ 6.1             │ 0.82          │
│ 292          │ kafka      │ 145000.0      │ 5.7             │ 0.82          │
│ 475          │ azure      │ 128000.0      │ 6.2             │ 0.79          │
│ 303          │ java       │ 135000.0      │ 5.7             │ 0.77          │
│ 247          │ scala      │ 137290.0      │ 5.5             │ 0.76          │
│ 208          │ git        │ 140000.0      │ 5.3             │ 0.75          │
│ 147          │ kubernetes │ 150500.0      │ 5.0             │ 0.75          │
│ 266          │ databricks │ 132750.0      │ 5.6             │ 0.74          │
│ 274          │ redshift   │ 130000.0      │ 5.6             │ 0.73          │
│ 196          │ gcp        │ 136000.0      │ 5.3             │ 0.72          │
│ 198          │ hadoop     │ 135000.0      │ 5.3             │ 0.71          │
│ 193          │ nosql      │ 134415.0      │ 5.3             │ 0.71          │
│ 152          │ pyspark    │ 140000.0      │ 5.0             │ 0.7           │
│ 136          │ mongodb    │ 135750.0      │ 4.9             │ 0.67          │
│ 144          │ docker     │ 135000.0      │ 5.0             │ 0.67          │
│ 133          │ r          │ 134775.0      │ 4.9             │ 0.66          │
│ 113          │ go         │ 140000.0      │ 4.7             │ 0.66          │
│ 127          │ github     │ 135000.0      │ 4.8             │ 0.65          │
│ 123          │ bigquery   │ 135000.0      │ 4.8             │ 0.65      
*/

/*
Key Insights / ข้อค้นพบสำคัญ

1. Terraform ranks #1 (score 0.97)
   - Highest median salary among the top skills ($184K) with 193 postings.
   - Terraform อันดับ 1 ด้วยเงินเดือนมัธยฐานสูงสุดในกลุ่ม ($184K) จากประกาศ 193 ตำแหน่ง

2. Python and SQL are the core foundation (0.95 and 0.91)
   - Both have the highest demand (~1,130 postings each) with solid medians of $135K and $130K.
   - Python และ SQL เป็นสกิลพื้นฐานหลัก มีความต้องการสูงสุด (~1,130 ประกาศ) พร้อมเงินเดือน $135K และ $130K

3. Cloud and big data tools dominate the top 10
   - AWS (783 postings, $137K), Airflow ($150K), Spark ($140K), Snowflake, Kafka and Azure all score 0.79-0.91.
   - Cloud และ Big Data ครองอันดับต้นๆ: AWS, Airflow, Spark, Snowflake, Kafka และ Azure ได้คะแนน 0.79-0.91

4. Some skills pay more but are in lower demand
   - Kubernetes pays $150.5K but has only 147 postings, while Airflow pays $150K with 386 postings, making Airflow the safer choice.
   - บางสกิลจ่ายสูงแต่ความต้องการน้อยกว่า เช่น Kubernetes ($150.5K, 147 ประกาศ) ส่วน Airflow ($150K, 386 ประกาศ) เป็นตัวเลือกที่มั่นคงกว่า

5. Languages and DevOps tools also have value
   - Java, Scala, Git, Docker and Go all earn ~$135K-$140K median.
   - ภาษาโปรแกรมและเครื่องมือ DevOps อย่าง Java, Scala, Git, Docker และ Go ก็ให้เงินเดือนมัธยฐานราว $135K-$140K

Takeaway: Learn SQL and Python first, then add a cloud platform (AWS) plus pipeline tools (Airflow, Spark), and Terraform to stand out.
สรุป: เริ่มจาก SQL และ Python ก่อน แล้วเพิ่ม Cloud (AWS) เครื่องมือ pipeline (Airflow, Spark) และ Terraform เพื่อสร้างจุดเด่น
*/