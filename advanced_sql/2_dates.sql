SELECT job_posted_date
FROM job_postings_fact
LIMIT 10;

SELECT '2023-02-19'::DATE
       ,'123'::INTEGER
       ,'true'::BOOLEAN
       ,'3.14'::REAL
;

SELECT job_title_short as title 
        ,job_location as loction 
        ,job_posted_date as date 
FROM job_postings_fact
LIMIT 10;


SELECT job_title_short as title 
        ,job_location as loction 
        ,job_posted_date:: DATE as date 
FROM job_postings_fact
LIMIT 10;


SELECT job_title_short as title 
        ,job_location as loction 
        ,job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST' as time_zone 
FROM job_postings_fact
LIMIT 10;


SELECT job_title_short as title 
        ,job_location as loction 
        ,job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST' as time_zone 
        ,EXTRACT(MONTH FROM job_posted_date) as date_month
        ,EXTRACT(YEAR FROM job_posted_date) as date_year
FROM job_postings_fact
LIMIT 10;


SELECT job_id   
        ,EXTRACT(MONTH FROM job_posted_date) as month 
FROM job_postings_fact
LIMIT 5;


SELECT COUNT(job_id) as job_count
        ,EXTRACT(MONTH FROM job_posted_date) as month 
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'
GROUP BY month
ORDER BY job_count DESC;
