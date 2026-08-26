PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS job_skills;
DROP TABLE IF EXISTS applications;
DROP TABLE IF EXISTS skills;
DROP TABLE IF EXISTS jobs;
DROP TABLE IF EXISTS companies;

CREATE TABLE companies (
    company_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    city TEXT NOT NULL,
    province TEXT NOT NULL DEFAULT 'QC',
    industry TEXT NOT NULL,
    foreign_worker_path TEXT NOT NULL DEFAULT 'unknown'
        CHECK (foreign_worker_path IN ('approved_lmia', 'pending_lmia', 'international_candidates', 'unknown')),
    is_sample INTEGER NOT NULL DEFAULT 0 CHECK (is_sample IN (0, 1))
);

CREATE TABLE jobs (
    job_id INTEGER PRIMARY KEY,
    company_id INTEGER NOT NULL,
    job_bank_id TEXT UNIQUE,
    title TEXT NOT NULL,
    city TEXT NOT NULL,
    province TEXT NOT NULL DEFAULT 'QC',
    salary_min REAL,
    salary_max REAL,
    hours_per_week REAL,
    work_mode TEXT NOT NULL DEFAULT 'on_site'
        CHECK (work_mode IN ('on_site', 'hybrid', 'remote')),
    experience_months INTEGER NOT NULL DEFAULT 0 CHECK (experience_months >= 0),
    posted_date TEXT,
    deadline TEXT,
    source_url TEXT,
    is_sample INTEGER NOT NULL DEFAULT 0 CHECK (is_sample IN (0, 1)),
    FOREIGN KEY (company_id) REFERENCES companies(company_id)
);

CREATE TABLE applications (
    application_id INTEGER PRIMARY KEY,
    job_id INTEGER NOT NULL UNIQUE,
    applied_date TEXT,
    stage TEXT NOT NULL DEFAULT 'planned'
        CHECK (stage IN ('planned', 'submitted', 'interview', 'offer', 'rejected', 'withdrawn')),
    cv_file TEXT,
    cover_letter_file TEXT,
    follow_up_date TEXT,
    notes TEXT,
    FOREIGN KEY (job_id) REFERENCES jobs(job_id) ON DELETE CASCADE
);

CREATE TABLE skills (
    skill_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    category TEXT NOT NULL
);

CREATE TABLE job_skills (
    job_id INTEGER NOT NULL,
    skill_id INTEGER NOT NULL,
    importance TEXT NOT NULL DEFAULT 'preferred'
        CHECK (importance IN ('required', 'preferred')),
    PRIMARY KEY (job_id, skill_id),
    FOREIGN KEY (job_id) REFERENCES jobs(job_id) ON DELETE CASCADE,
    FOREIGN KEY (skill_id) REFERENCES skills(skill_id) ON DELETE CASCADE
);

CREATE INDEX idx_jobs_city ON jobs(city);
CREATE INDEX idx_jobs_salary_min ON jobs(salary_min);
CREATE INDEX idx_applications_stage ON applications(stage);
CREATE INDEX idx_job_skills_skill ON job_skills(skill_id);

