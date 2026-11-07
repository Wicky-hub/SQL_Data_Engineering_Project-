SELECT 
count(jpt.job_id) as demand_count, 
sd.skills 
FROM job_postings_fact AS jpt 
JOIN skills_job_dim AS sdm
ON jpt.job_id = sdm.job_id 
JOIN skills_dim AS sd
ON sdm.skill_id = sd.skill_id  
WHERE jpt.job_title_short = 'Data Engineer'
  AND jpt.job_work_from_home = True
GROUP BY sd.skills 
ORDER BY demand_count DESC
LIMIT 10 ;


/*
demand_count │   skills   │
├──────────────┼────────────┤
│ 29221        │ sql        │
│ 28776        │ python     │
│ 17823        │ aws        │
│ 14143        │ azure      │
│ 12799        │ spark      │
│ 9996         │ airflow    │
│ 8639         │ snowflake  │
│ 8183         │ databricks │
│ 7267         │ java       │
│ 6446         │ gcp        │
└──────────────┴────────────┘
*/