/* create tables from another tables
jan 2023 jobs
feb 2023 jobs
mar 2023 jobs
*/

--January
CREATE TABLE january_jobs as 
    SELECT *
    FROM job_postings_fact
    WHERE EXTRACT(MONTH from job_posted_date) = 1;

--February
CREATE TABLE february_jobs as 
    SELECT *
    FROM job_postings_fact
    WHERE EXTRACT(MONTH from job_posted_date) = 2;

 --March   
CREATE TABLE march_jobs as 
    SELECT *
    FROM job_postings_fact
    WHERE EXTRACT(MONTH from job_posted_date) = 3;


SELECT *
FROM march_jobs;