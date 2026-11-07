/*หา 25 สกิลที่ Data Engineer แบบ remote ได้เงินเดือนมัธยฐาน (median) สูงที่สุด 
โดยตัดสกิลที่มีประกาศน้อยกว่า 100 ประกาศออก เพื่อไม่ให้ผลถูกดึงขึ้นไปด้วยสกิลที่หายากมาก
*/
SELECT 
COUNT(jpt.job_id) AS pay_count,
sd.skills,
ROUND(MEDIAN(jpt.salary_year_avg), 0)   AS median_salary
FROM job_postings_fact AS jpt
JOIN skills_job_dim AS sjd
ON jpt.job_id = sjd.job_id
JOIN skills_dim AS sd 
ON sjd.skill_id = sd.skill_id 
WHERE job_title_short = 'Data Engineer'
AND job_work_from_home = 'True'
GROUP BY 2
HAVING pay_count >= 100 
ORDER BY median_salary DESC  
LIMIT 25 ; 

/*
pay_count │   skills   │ median_salary │
├───────────┼────────────┼───────────────┤
│ 232       │ rust       │ 210000.0      │
│ 912       │ golang     │ 184000.0      │
│ 3248      │ terraform  │ 184000.0      │
│ 364       │ spring     │ 175500.0      │
│ 277       │ neo4j      │ 170000.0      │
│ 582       │ gdpr       │ 169616.0      │
│ 127       │ zoom       │ 168438.0      │
│ 445       │ graphql    │ 167500.0      │
│ 265       │ mongo      │ 162250.0      │
│ 204       │ fastapi    │ 157500.0      │
│ 478       │ bitbucket  │ 155000.0      │
│ 265       │ django     │ 155000.0      │
│ 129       │ crystal    │ 154224.0      │
│ 444       │ c          │ 151500.0      │
│ 249       │ atlassian  │ 151500.0      │
│ 388       │ typescript │ 151000.0      │
│ 4202      │ kubernetes │ 150500.0      │
│ 179       │ node       │ 150000.0      │
│ 9996      │ airflow    │ 150000.0      │
│ 736       │ ruby       │ 150000.0      │
│ 262       │ css        │ 150000.0      │
│ 605       │ redis      │ 149000.0      │
│ 475       │ ansible    │ 148798.0      │
│ 136       │ vmware     │ 148798.0      │
│ 400       │ jupyter    │ 147500.0      
*/