-- Run each query in DB Browser for SQLite or another SQLite-compatible client.

-- 1
SELECT *
FROM companies;

-- 2
SELECT title, city, salary_min
FROM jobs;

-- 3
SELECT title, city, salary_min
FROM jobs
WHERE salary_min >= 23.00;

-- 4
SELECT title, salary_min, salary_max
FROM jobs
ORDER BY salary_max DESC;

-- 5
SELECT job_bank_id, title, city
FROM jobs
WHERE is_sample = 0;

-- 6
SELECT j.title, c.name AS company, j.city
FROM jobs AS j
JOIN companies AS c ON c.company_id = j.company_id
ORDER BY c.name;

-- 7
SELECT ROUND(AVG(salary_min), 2) AS average_minimum_salary
FROM jobs;

-- 8
SELECT city, COUNT(*) AS number_of_jobs
FROM jobs
GROUP BY city
ORDER BY number_of_jobs DESC, city;

-- 9
SELECT j.title, c.name AS company, a.stage, a.follow_up_date
FROM applications AS a
JOIN jobs AS j ON j.job_id = a.job_id
JOIN companies AS c ON c.company_id = j.company_id
ORDER BY a.application_id;

-- 10
SELECT stage, COUNT(*) AS applications
FROM applications
GROUP BY stage
ORDER BY applications DESC;

-- 11
SELECT s.name, s.category, js.importance
FROM skills AS s
JOIN job_skills AS js ON js.skill_id = s.skill_id
JOIN jobs AS j ON j.job_id = js.job_id
WHERE j.job_bank_id = '50109579'
ORDER BY js.importance, s.name;

-- 12
SELECT DISTINCT j.title, c.name AS company, j.city
FROM jobs AS j
JOIN companies AS c ON c.company_id = j.company_id
JOIN job_skills AS js ON js.job_id = j.job_id
JOIN skills AS s ON s.skill_id = js.skill_id
WHERE s.name = 'Quality control';

-- 13
SELECT title, salary_max
FROM jobs
WHERE salary_max > (SELECT AVG(salary_max) FROM jobs)
ORDER BY salary_max DESC;

-- 14
WITH scored_jobs AS (
    SELECT
        j.job_id,
        j.title,
        c.name AS company,
        c.foreign_worker_path,
        (
            CASE WHEN c.foreign_worker_path = 'approved_lmia' THEN 2
                 WHEN c.foreign_worker_path = 'pending_lmia' THEN 1
                 ELSE 0 END
            + CASE WHEN j.experience_months = 0 THEN 1 ELSE 0 END
            + CASE WHEN j.salary_min >= 23.00 THEN 1 ELSE 0 END
        ) AS opportunity_score
    FROM jobs AS j
    JOIN companies AS c ON c.company_id = j.company_id
)
SELECT title, company, foreign_worker_path, opportunity_score
FROM scored_jobs
ORDER BY opportunity_score DESC, title;

-- 15
BEGIN;

UPDATE applications
SET stage = 'submitted',
    applied_date = DATE('now'),
    follow_up_date = DATE('now', '+7 days')
WHERE job_id = (
    SELECT job_id FROM jobs WHERE job_bank_id = '49672209'
);

SELECT * FROM applications WHERE job_id = 1;

ROLLBACK;
