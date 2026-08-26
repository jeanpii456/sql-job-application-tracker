import argparse
import csv
import sqlite3
from pathlib import Path


ROOT = Path(__file__).resolve().parent
DEFAULT_DB_PATH = ROOT / "job_tracker.db"
DEFAULT_OUTPUT_PATH = ROOT / "reports" / "real_opportunities.csv"

REPORT_QUERY = """
SELECT
    j.job_bank_id,
    j.title,
    c.name AS company,
    j.city,
    j.salary_min,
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
    j.salary_min, j.salary_max, a.stage
ORDER BY j.salary_max DESC;
"""


def load_rows(database_path):
    if not database_path.exists():
        raise FileNotFoundError(
            f"Database not found: {database_path}\n"
            "Copy phase2_report.py into the original project folder or use --database."
        )

    with sqlite3.connect(database_path) as connection:
        connection.row_factory = sqlite3.Row
        return list(connection.execute(REPORT_QUERY))


def print_rows(rows):
    if not rows:
        print("No real opportunities found.")
        return

    columns = rows[0].keys()
    widths = {
        column: max(
            len(column),
            *(len(str(row[column] if row[column] is not None else "")) for row in rows),
        )
        for column in columns
    }

    header = " | ".join(column.ljust(widths[column]) for column in columns)
    print("\nREAL OPPORTUNITIES REPORT")
    print("=" * len(header))
    print(header)
    print("-" * len(header))
    for row in rows:
        print(
            " | ".join(
                str(row[column] if row[column] is not None else "").ljust(widths[column])
                for column in columns
            )
        )


def export_csv(rows, output_path):
    output_path.parent.mkdir(parents=True, exist_ok=True)
    columns = rows[0].keys() if rows else (
        "job_bank_id",
        "title",
        "company",
        "city",
        "salary_min",
        "salary_max",
        "application_stage",
        "required_skills",
    )

    with output_path.open("w", newline="", encoding="utf-8-sig") as csv_file:
        writer = csv.DictWriter(csv_file, fieldnames=columns)
        writer.writeheader()
        writer.writerows(dict(row) for row in rows)

    print(f"\nCSV created: {output_path}")


def main():
    parser = argparse.ArgumentParser(
        description="Generate a report of real job opportunities from SQLite."
    )
    parser.add_argument(
        "--database",
        type=Path,
        default=DEFAULT_DB_PATH,
        help="Path to job_tracker.db",
    )
    parser.add_argument(
        "--export",
        action="store_true",
        help="Export the report to CSV",
    )
    parser.add_argument(
        "--output",
        type=Path,
        default=DEFAULT_OUTPUT_PATH,
        help="CSV output path",
    )
    args = parser.parse_args()

    rows = load_rows(args.database.resolve())
    print_rows(rows)

    if args.export:
        export_csv(rows, args.output.resolve())


if __name__ == "__main__":
    main()

