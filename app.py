import argparse
import sqlite3
from pathlib import Path


ROOT = Path(__file__).resolve().parent
DB_PATH = ROOT / "job_tracker.db"
SCHEMA_PATH = ROOT / "schema.sql"
SEED_PATH = ROOT / "seed.sql"


def connect():
    connection = sqlite3.connect(DB_PATH)
    connection.row_factory = sqlite3.Row
    connection.execute("PRAGMA foreign_keys = ON")
    return connection


def reset_database():
    with connect() as connection:
        connection.executescript(SCHEMA_PATH.read_text(encoding="utf-8"))
        connection.executescript(SEED_PATH.read_text(encoding="utf-8"))
    print(f"Database created: {DB_PATH.name}")


def ensure_database():
    if not DB_PATH.exists():
        reset_database()


def print_rows(title, rows):
    rows = list(rows)
    print(f"\n{title}")
    print("=" * len(title))
    if not rows:
        print("No results")
        return

    columns = rows[0].keys()
    widths = {
        column: max(len(column), *(len(str(row[column] if row[column] is not None else "")) for row in rows))
        for column in columns
    }
    header = " | ".join(column.ljust(widths[column]) for column in columns)
    print(header)
    print("-" * len(header))
    for row in rows:
        print(" | ".join(str(row[column] if row[column] is not None else "").ljust(widths[column]) for column in columns))


def show_summary(connection):
    rows = connection.execute(
        """
        SELECT
            COUNT(*) AS jobs,
            ROUND(AVG(salary_min), 2) AS avg_min_salary,
            MIN(salary_min) AS lowest_salary,
            MAX(salary_max) AS highest_salary
        FROM jobs
        """
    )
    print_rows("Job market summary", rows)


def show_opportunities(connection):
    rows = connection.execute(
        """
        WITH scored_jobs AS (
            SELECT
                j.job_bank_id,
                j.title,
                c.name AS company,
                j.city,
                j.salary_min,
                j.salary_max,
                c.foreign_worker_path,
                (
                    CASE WHEN c.foreign_worker_path = 'approved_lmia' THEN 2
                         WHEN c.foreign_worker_path = 'pending_lmia' THEN 1
                         ELSE 0 END
                    + CASE WHEN j.experience_months = 0 THEN 1 ELSE 0 END
                    + CASE WHEN j.salary_min >= 23.00 THEN 1 ELSE 0 END
                ) AS score
            FROM jobs AS j
            JOIN companies AS c ON c.company_id = j.company_id
        )
        SELECT *
        FROM scored_jobs
        ORDER BY score DESC, salary_max DESC
        """
    )
    print_rows("Ranked opportunities", rows)


def show_applications(connection):
    rows = connection.execute(
        """
        SELECT
            j.job_bank_id,
            j.title,
            c.name AS company,
            a.stage,
            a.applied_date,
            a.follow_up_date
        FROM applications AS a
        JOIN jobs AS j ON j.job_id = a.job_id
        JOIN companies AS c ON c.company_id = j.company_id
        ORDER BY a.application_id
        """
    )
    print_rows("Application tracker", rows)


def show_skills(connection):
    rows = connection.execute(
        """
        SELECT s.name AS skill, s.category, COUNT(*) AS job_count
        FROM skills AS s
        JOIN job_skills AS js ON js.skill_id = s.skill_id
        GROUP BY s.skill_id, s.name, s.category
        ORDER BY job_count DESC, skill
        """
    )
    print_rows("Most requested skills", rows)


def main():
    parser = argparse.ArgumentParser(description="SQL job application tracker")
    parser.add_argument("--reset", action="store_true", help="Recreate the SQLite database")
    parser.add_argument(
        "--view",
        choices=("summary", "opportunities", "applications", "skills"),
        default="summary",
        help="Choose the report to display",
    )
    args = parser.parse_args()

    if args.reset:
        reset_database()
    else:
        ensure_database()

    with connect() as connection:
        views = {
            "summary": show_summary,
            "opportunities": show_opportunities,
            "applications": show_applications,
            "skills": show_skills,
        }
        views[args.view](connection)


if __name__ == "__main__":
    main()

