--Gets jobs and companies from January

SELECT 
    job_title_short
    ,company_id
    ,job_location
FROM january_jobs

UNION

--Gets jobs and companies from February

SELECT 
    job_title_short
    ,company_id
    ,job_location
FROM february_jobs

UNION
--Gets jobs and companies from March

SELECT 
    job_title_short
    ,company_id
    ,job_location
FROM march_jobs



SELECT 
    job_title_short
    ,company_id
    ,job_location
FROM january_jobs

UNION ALL

--Gets jobs and companies from February

SELECT 
    job_title_short
    ,company_id
    ,job_location
FROM february_jobs

UNION ALL
--Gets jobs and companies from March

SELECT 
    job_title_short
    ,company_id
    ,job_location
FROM march_jobs