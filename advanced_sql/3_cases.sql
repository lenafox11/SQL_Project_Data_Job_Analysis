SELECT
    job_title_short 
    ,job_location 
FROM job_postings_fact;


/* 
Label new column as follows based on job_location:
- 'Anywhere' jobs as 'Remote'
- 'New York, NY' jobs as  'Local'
- Otherwise 'Onsite'
*/


SELECT
    job_title_short 
    ,job_location 
    , CASE 
        WHEN job_location = 'Anywhere' THEN 'Remote'
        WHEN job_location = 'New York, NY' THEN 'Local'
        ELSE 'Onsite'
    END as location_category
FROM job_postings_fact;


-- aggregation
SELECT
    COUNT(job_id) as number_of_jobs
    ,CASE 
        WHEN job_location = 'Anywhere' THEN 'Remote'
        WHEN job_location = 'New York, NY' THEN 'Local'
        ELSE 'Onsite'
    END as location_category
FROM job_postings_fact
GROUP BY location_category;
