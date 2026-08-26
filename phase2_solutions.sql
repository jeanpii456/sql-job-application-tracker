-- SQL JOB APPLICATION TRACKER — PHASE 2 — SOLUTIONS

-- 1
SELECT
    j.job_bank_id,
    j.title,
    c.name AS company,
    j.city,
    j.salary_max,
    COALESCE(a.stage, 'not_started') AS application_stage,
    COUNT(js.skill_id) AS required_skills
FROM jobs AS j
JOIN companies AS c ON c.company_id = j.company_id
LEFT JOIN applications AS a ON a.job_id = j.job_id
LEFT JOIN job_skills AS js
    ON js.job_id = j.job_id
   AND js.importance = 'required'
WHERE j.is_sample = 0
GROUP BY
    j.job_id, j.job_bank_id, j.title, c.name, j.city,
    j.salary_max, a.stage
ORDER BY j.salary_max DESC;

-- 2
SELECT
    title,
    salary_max,
    CASE
        WHEN salary_max >= 30 THEN 'High'
        WHEN salary_max >= 25 THEN 'Medium'
        ELSE 'Entry'
    END AS salary_level
FROM jobs
ORDER BY salary_max DESC;

-- 3
SELECT
    job_bank_id,
    title,
    deadline,
    CAST(JULIANDAY(deadline) - JULIANDAY('now') AS INTEGER) AS days_until_deadline
FROM jobs
WHERE is_sample = 0
  AND deadline IS NOT NULL
ORDER BY days_until_deadline;

-- 4
SELECT
    j.title,
    c.name AS company,
    COUNT(js.skill_id) AS required_skills
FROM jobs AS j
JOIN companies AS c ON c.company_id = j.company_id
JOIN job_skills AS js
    ON js.job_id = j.job_id
   AND js.importance = 'required'
GROUP BY j.job_id, j.title, c.name
HAVING COUNT(js.skill_id) >= 4
ORDER BY required_skills DESC, j.title;

-- 5
WITH scored_jobs AS (
    SELECT
        j.job_id,
        j.title,
        j.salary_max,
        j.is_sample,
        c.name AS company,
        c.foreign_worker_path,
        (
            CASE
                WHEN c.foreign_worker_path = 'approved_lmia' THEN 2
                WHEN c.foreign_worker_path = 'pending_lmia' THEN 1
                ELSE 0
            END
            + CASE WHEN j.experience_months = 0 THEN 1 ELSE 0 END
            + CASE WHEN j.salary_min >= 23 THEN 1 ELSE 0 END
        ) AS opportunity_score
    FROM jobs AS j
    JOIN companies AS c ON c.company_id = j.company_id
)
SELECT title, company, salary_max, foreign_worker_path, opportunity_score
FROM scored_jobs
WHERE is_sample = 0
ORDER BY opportunity_score DESC, salary_max DESC;

-- 6
SELECT
    DENSE_RANK() OVER (ORDER BY j.salary_max DESC) AS salary_rank,
    j.title,
    c.name AS company,
    j.salary_max
FROM jobs AS j
JOIN companies AS c ON c.company_id = j.company_id
ORDER BY salary_rank, j.title;

-- 7
BEGIN;

UPDATE applications
SET stage = 'submitted',
    applied_date = DATE('now'),
    follow_up_date = DATE('now', '+7 days')
WHERE job_id = (
    SELECT job_id
    FROM jobs
    WHERE job_bank_id = 'REPLACE_WITH_REAL_JOB_BANK_ID'
);

SELECT *
FROM applications
WHERE job_id = (
    SELECT job_id
    FROM jobs
    WHERE job_bank_id = 'REPLACE_WITH_REAL_JOB_BANK_ID'
);

ROLLBACK;

-- 8: plantilla; reemplaza todos los valores REPLACE_...
BEGIN;

INSERT OR IGNORE INTO companies
    (name, city, province, industry, foreign_worker_path, is_sample)
VALUES
    ('REPLACE_COMPANY', 'REPLACE_CITY', 'QC', 'REPLACE_INDUSTRY', 'unknown', 0);

INSERT INTO jobs
    (company_id, job_bank_id, title, city, province, salary_min, salary_max,
     hours_per_week, work_mode, experience_months, posted_date, deadline,
     source_url, is_sample)
VALUES
    (
        (SELECT company_id FROM companies WHERE name = 'REPLACE_COMPANY'),
        'REPLACE_JOB_BANK_ID',
        'REPLACE_TITLE',
        'REPLACE_CITY',
        'QC',
        0,
        0,
        40,
        'on_site',
        0,
        'YYYY-MM-DD',
        'YYYY-MM-DD',
        'REPLACE_SOURCE_URL',
        0
    );

INSERT INTO applications (job_id, stage, notes)
VALUES
    (
        (SELECT job_id FROM jobs WHERE job_bank_id = 'REPLACE_JOB_BANK_ID'),
        'planned',
        'Documents not prepared yet'
    );

SELECT * FROM companies WHERE name = 'REPLACE_COMPANY';
SELECT * FROM jobs WHERE job_bank_id = 'REPLACE_JOB_BANK_ID';
SELECT *
FROM applications
WHERE job_id = (SELECT job_id FROM jobs WHERE job_bank_id = 'REPLACE_JOB_BANK_ID');

ROLLBACK;

-- 9
SELECT job_bank_id, title, source_url, deadline, salary_min, salary_max
FROM jobs
WHERE is_sample = 0
  AND (
      job_bank_id IS NULL
      OR source_url IS NULL
      OR deadline IS NULL
      OR salary_min IS NULL
      OR salary_max IS NULL
  );

-- 10
DROP VIEW IF EXISTS real_opportunity_dashboard;

CREATE VIEW real_opportunity_dashboard AS
SELECT
    j.job_bank_id,
    j.title,
    c.name AS company,
    j.city,
    j.salary_min,
    j.salary_max,
    c.foreign_worker_path,
    j.experience_months,
    COALESCE(a.stage, 'not_started') AS stage
FROM jobs AS j
JOIN companies AS c ON c.company_id = j.company_id
LEFT JOIN applications AS a ON a.job_id = j.job_id
WHERE j.is_sample = 0;

SELECT *
FROM real_opportunity_dashboard
ORDER BY salary_max DESC;

