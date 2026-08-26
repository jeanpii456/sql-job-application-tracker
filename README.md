# SQL Job Application Tracker

A practical SQL and Python portfolio project for organizing job opportunities, employer information, required skills, and application progress.

The project uses **SQLite**, so the complete relational database runs from a single file without requiring a database server. It includes beginner and intermediate SQL exercises, reusable reports, and a Python command-line interface.

## Project highlights

- Relational database with primary keys, foreign keys, constraints, and indexes.
- One-to-many and many-to-many relationships.
- Queries using filtering, sorting, joins, aggregations, subqueries, CTEs, and window functions.
- Transaction-safe examples for updating application stages.
- Python integration using the standard `sqlite3` library.
- CSV export of real opportunities for further analysis.
- Clear separation between public job-posting examples and fictional practice data.

## Technologies

- SQL
- SQLite
- Python 3
- Git and GitHub
- DB Browser for SQLite

## Data model

```mermaid
erDiagram
    COMPANIES ||--o{ JOBS : publishes
    JOBS ||--o| APPLICATIONS : tracks
    JOBS ||--o{ JOB_SKILLS : requires
    SKILLS ||--o{ JOB_SKILLS : describes
```

## Repository structure

| File | Purpose |
|---|---|
| `schema.sql` | Creates tables, constraints, relationships, and indexes. |
| `seed.sql` | Loads public examples and clearly marked fictional practice records. |
| `exercises.sql` | Contains 15 introductory SQL exercises. |
| `solutions.sql` | Provides commented solutions for the introductory exercises. |
| `phase2_exercises.sql` | Contains 10 intermediate exercises. |
| `phase2_solutions.sql` | Provides solutions and safe transaction examples for Phase 2. |
| `app.py` | Rebuilds the database and displays command-line reports. |
| `phase2_report.py` | Generates a multi-table opportunity report and exports it to CSV. |
| `job_tracker.db` | Ready-to-explore SQLite database. |
| `PHASE2_README.md` | Spanish learning guide for Phase 2. |

## Quick start

Clone the repository and enter its directory:

```bash
git clone https://github.com/jeanpii456/sql-job-application-tracker.git
cd sql-job-application-tracker
```

Recreate the database from the schema and seed data:

```bash
python app.py --reset
```

Display the available reports:

```bash
python app.py --view summary
python app.py --view opportunities
python app.py --view applications
python app.py --view skills
```

Generate the Phase 2 report:

```bash
python phase2_report.py
```

Export that report to CSV:

```bash
python phase2_report.py --export
```

The exported file is created at `reports/real_opportunities.csv`.

## Example report

| Job | Company | City | Maximum hourly salary | Application stage | Required skills |
|---|---|---|---:|---|---:|
| Plastic extruder operator | IMAFLEX INC. | Victoriaville | 33.00 | planned | 5 |
| Labourer – food and beverage processing | Sofina Foods Inc. | Saint-Anselme | 23.24 | planned | 5 |

## SQL learning path

### Phase 1

- `SELECT`, `WHERE`, and `ORDER BY`
- `COUNT`, `AVG`, and `GROUP BY`
- Multi-table `JOIN`
- Subqueries and CTEs
- Safe updates with transactions

### Phase 2

- Conditional analysis with `CASE`
- Group filtering with `HAVING`
- Date calculations with `JULIANDAY`
- Ranking with window functions
- Reusable SQL views
- Data-quality checks
- Python and CSV integration

## Data note

The database contains two historical examples based on public Job Bank postings. Records marked with `is_sample = 1` are fictional and exist only for SQL practice. Employer immigration-path labels are project data fields, not legal or immigration advice.

## Portfolio summary

This project demonstrates foundational data skills through a real-world workflow: modelling related information, writing analytical SQL queries, protecting updates with transactions, and integrating SQLite with Python.

