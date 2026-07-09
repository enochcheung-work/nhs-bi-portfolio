# Data sources — A&E Attendances

## Primary source

**NHS England — A&E Attendances and Emergency Admissions**
https://www.england.nhs.uk/statistics/statistical-work-areas/ae-waiting-times-and-activity/

- Navigate to the current year page (e.g. "Monthly A&E Attendances and Emergency Admissions 2025-26") for monthly files.
- Files are published as **Excel (.xls/.xlsx)**, one row per provider per month: attendances, 4-hour breaches, emergency admissions, split by department type.
- Converting Excel → CSV → Postgres is part of this project (real NHS data is rarely a clean CSV). Open in Excel/Numbers/LibreOffice, delete header rows above the column names, export as CSV.

## Local layout (gitignored except samples)

```
data/
├── raw/       # downloaded .xls/.xlsx — never edited
├── csv/       # cleaned CSV exports ready for \copy
└── sample/    # first ~100 rows of each CSV, committed for reproducibility
```

## Scope

Start with **one month**. Expand to a 12-month window only after the first dashboard works end-to-end.
