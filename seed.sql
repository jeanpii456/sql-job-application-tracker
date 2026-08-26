PRAGMA foreign_keys = ON;

INSERT INTO companies
    (company_id, name, city, province, industry, foreign_worker_path, is_sample)
VALUES
    (1, 'Sofina Foods Inc.', 'Saint-Anselme', 'QC', 'Food processing', 'approved_lmia', 0),
    (2, 'IMAFLEX INC.', 'Victoriaville', 'QC', 'Plastic film manufacturing', 'pending_lmia', 0),
    (3, 'Mauricie Automation Demo', 'Trois-Rivières', 'QC', 'Industrial automation', 'international_candidates', 1),
    (4, 'Centre-du-Québec Plastics Demo', 'Drummondville', 'QC', 'Plastic manufacturing', 'unknown', 1),
    (5, 'Québec Logistics Demo', 'Lévis', 'QC', 'Warehousing and logistics', 'pending_lmia', 1),
    (6, 'Agro Production Demo', 'Saint-Hyacinthe', 'QC', 'Food processing', 'approved_lmia', 1);

INSERT INTO jobs
    (job_id, company_id, job_bank_id, title, city, province, salary_min, salary_max,
     hours_per_week, work_mode, experience_months, posted_date, deadline, source_url, is_sample)
VALUES
    (1, 1, '49672209', 'Labourer - food and beverage processing', 'Saint-Anselme', 'QC',
     23.24, 23.24, 40, 'on_site', 0, '2026-06-08', '2026-09-02',
     'https://www.jobbank.gc.ca/jobsearch/jobposting/49672209', 0),
    (2, 2, '50109579', 'Plastic extruder operator', 'Victoriaville', 'QC',
     23.00, 33.00, 42, 'on_site', 12, '2026-08-19', '2026-09-09',
     'https://www.jobbank.gc.ca/jobsearch/jobposting/50109579', 0),
    (3, 3, NULL, 'Junior automation technician', 'Trois-Rivières', 'QC',
     25.00, 31.00, 40, 'on_site', 0, '2026-08-10', '2026-09-15', NULL, 1),
    (4, 4, NULL, 'Machine operator', 'Drummondville', 'QC',
     22.00, 27.00, 40, 'on_site', 6, '2026-08-12', '2026-09-12', NULL, 1),
    (5, 5, NULL, 'Warehouse shipping clerk', 'Lévis', 'QC',
     21.50, 25.00, 40, 'on_site', 0, '2026-08-15', '2026-09-05', NULL, 1),
    (6, 6, NULL, 'Production quality control worker', 'Saint-Hyacinthe', 'QC',
     22.50, 28.00, 40, 'on_site', 0, '2026-08-18', '2026-09-18', NULL, 1);

INSERT INTO applications
    (application_id, job_id, applied_date, stage, cv_file, cover_letter_file, follow_up_date, notes)
VALUES
    (1, 1, NULL, 'planned', 'cv-sofina-49672209.pdf',
     'cover-letter-sofina-49672209.pdf', NULL, 'Documents ready'),
    (2, 2, NULL, 'planned', 'cv-imaflex-50109579.pdf',
     'cover-letter-imaflex-50109579.pdf', NULL, 'Documents ready'),
    (3, 3, NULL, 'planned', NULL, NULL, NULL, 'Sample opportunity');

INSERT INTO skills (skill_id, name, category)
VALUES
    (1, 'Quality control', 'Production'),
    (2, 'Workplace safety', 'Production'),
    (3, 'Machine operation', 'Production'),
    (4, 'Food handling', 'Production'),
    (5, 'Equipment cleaning', 'Production'),
    (6, 'PLC', 'Automation'),
    (7, 'Troubleshooting', 'Technical'),
    (8, 'Teamwork', 'Soft skill'),
    (9, 'Physical endurance', 'Soft skill'),
    (10, 'Inventory', 'Logistics'),
    (11, 'SQL', 'Data'),
    (12, 'Python', 'Data');

INSERT INTO job_skills (job_id, skill_id, importance)
VALUES
    (1, 1, 'preferred'), (1, 2, 'required'), (1, 4, 'required'),
    (1, 5, 'required'), (1, 8, 'required'), (1, 9, 'required'),
    (2, 1, 'required'), (2, 2, 'required'), (2, 3, 'required'),
    (2, 7, 'preferred'), (2, 8, 'required'), (2, 9, 'required'),
    (3, 1, 'preferred'), (3, 2, 'required'), (3, 6, 'required'),
    (3, 7, 'required'), (3, 12, 'preferred'),
    (4, 1, 'required'), (4, 2, 'required'), (4, 3, 'required'),
    (4, 8, 'required'), (4, 9, 'required'),
    (5, 2, 'required'), (5, 8, 'required'), (5, 9, 'required'),
    (5, 10, 'required'),
    (6, 1, 'required'), (6, 2, 'required'), (6, 8, 'required');
